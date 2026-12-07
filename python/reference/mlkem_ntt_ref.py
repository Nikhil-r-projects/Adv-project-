#!/usr/bin/env python3
"""
File: python/reference/mlkem_ntt_ref.py
Author: Person 1 — NTT Architecture Engineer
Project: Configurable FPGA-Based NTT Accelerator for Post-Quantum ML-KEM

Description:
  Independent golden reference model for the 256-point Number Theoretic
  Transform (NTT) specified in NIST FIPS 203 Section 4.3 (Algorithm 9).

Mathematical Specification:
  - Modulus: Q = 3329
  - Transform Length: N = 256
  - Twiddle Factors: zetas[k] = 17^(BitRev_7(k)) mod 3329 for k in [0..127]
  - Loop Schedule:
      len = 128 down to 2 by factors of 2 (7 stages: len = 128, 64, 32, 16, 8, 4, 2)
      for start = 0 to 256 step 2*len:
        zeta = zetas[k++]
        for j = start to start + len - 1:
          t = (zeta * f[j + len]) mod Q
          f[j + len] = (f[j] - t) mod Q
          f[j]       = (f[j] + t) mod Q

This script:
  1. Computes the golden NTT.
  2. Generates test vectors (all-zero, impulse, deterministic, and 10 random vectors).
  3. Writes input and expected output vectors into vectors/ directory.
  4. Computes the golden inverse NTT (FIPS 203 Algorithm 10) and writes
     intt_* vectors, checking INTT(NTT(x)) == x for every vector.
"""

import os
import random

Q = 3329
N = 256

def bitrev7(n: int) -> int:
    """Computes 7-bit bit reversal of integer n."""
    r = 0
    for _ in range(7):
        r = (r << 1) | (n & 1)
        n >>= 1
    return r

def get_fips203_zetas():
    """Generates the 128 twiddle factors from FIPS 203 Section 4.3 Table 2."""
    return [pow(17, bitrev7(k), Q) for k in range(128)]

ZETAS = get_fips203_zetas()

def ntt_fips203(poly):
    """
    Computes in-place FIPS 203 Algorithm 9 forward NTT on a 256-element array.
    Returns a new list containing transformed coefficients in range [0, Q-1].
    """
    assert len(poly) == N, f"Polynomial must have {N} coefficients"
    f = [x % Q for x in poly]
    k = 1
    length = 128
    while length >= 2:
        for start in range(0, N, 2 * length):
            zeta = ZETAS[k]
            k += 1
            for j in range(start, start + length):
                t = (zeta * f[j + length]) % Q
                f[j + length] = (f[j] - t + Q) % Q
                f[j] = (f[j] + t) % Q
        length //= 2
    return f

# 128^-1 mod Q, applied at the end of the inverse NTT (FIPS 203 Algorithm 10)
N_INV = 3303


def intt_fips203(poly):
    """
    Computes the FIPS 203 Algorithm 10 inverse NTT (Gentleman-Sande) on a
    256-element array in the NTT domain. Returns coefficients in [0, Q-1].
    """
    assert len(poly) == N, f"Polynomial must have {N} coefficients"
    f = [x % Q for x in poly]
    k = 127
    length = 2
    while length <= 128:
        for start in range(0, N, 2 * length):
            zeta = ZETAS[k]
            k -= 1
            for j in range(start, start + length):
                t = f[j]
                f[j] = (t + f[j + length]) % Q
                f[j + length] = (zeta * (f[j + length] - t)) % Q
        length *= 2
    return [(x * N_INV) % Q for x in f]


def write_vector(filepath, poly):
    """Writes 256 coefficients as hexadecimal strings (one per line, LF endings)."""
    with open(filepath, 'w', newline='\n') as fh:
        for val in poly:
            fh.write(f"{val:03X}\n")

def generate_all_vectors(output_dir="vectors", num_random=10, seed=12345):
    """Generates all standard and random test vectors."""
    os.makedirs(output_dir, exist_ok=True)
    random.seed(seed)

    vectors = []

    # Vector 0: All zeros
    v0_in = [0] * N
    vectors.append(("vec_000_all_zeros", v0_in))

    # Vector 1: Single impulse at index 0
    v1_in = [0] * N
    v1_in[0] = 1
    vectors.append(("vec_001_impulse_0", v1_in))

    # Vector 2: Single impulse at index 128
    v2_in = [0] * N
    v2_in[128] = 1
    vectors.append(("vec_002_impulse_128", v2_in))

    # Vector 3: Deterministic linear ramp
    v3_in = [i % Q for i in range(N)]
    vectors.append(("vec_003_linear_ramp", v3_in))

    # Vector 4: Alternating maximum values (Q-1 = 3328)
    v4_in = [3328 if i % 2 == 0 else 0 for i in range(N)]
    vectors.append(("vec_004_alternating_max", v4_in))

    # Vectors 5..14: 10 Pseudorandom vectors (seed = 12345)
    for idx in range(num_random):
        v_rand = [random.randint(0, Q - 1) for _ in range(N)]
        vectors.append((f"vec_{idx+5:03d}_random", v_rand))

    # Manifest paths always use '/' so the same file works on Windows and Linux
    def rel(fname):
        return f"{output_dir}/{fname}"

    manifest_path = os.path.join(output_dir, "manifest.txt")
    with open(manifest_path, 'w', newline='\n') as mfh:
        for name, in_poly in vectors:
            # Self-check: INTT(NTT(x)) must give x back exactly
            out_poly = ntt_fips203(in_poly)
            assert intt_fips203(out_poly) == in_poly, f"Round-trip failed for {name}"

            in_file  = f"{name}_in.hex"
            out_file = f"{name}_exp.hex"
            write_vector(os.path.join(output_dir, in_file), in_poly)
            write_vector(os.path.join(output_dir, out_file), out_poly)
            mfh.write(f"{name},{rel(in_file)},{rel(out_file)}\n")
            print(f"Generated {name}: input -> {rel(in_file)}, expected -> {rel(out_file)}")

            # Inverse-NTT vector: the same polynomial is treated as an NTT-domain
            # input, and the expected output is its INTT.
            iname    = name.replace("vec_", "intt_", 1)
            iout     = intt_fips203(in_poly)
            iin_file  = f"{iname}_in.hex"
            iout_file = f"{iname}_exp.hex"
            write_vector(os.path.join(output_dir, iin_file), in_poly)
            write_vector(os.path.join(output_dir, iout_file), iout)
            mfh.write(f"{iname},{rel(iin_file)},{rel(iout_file)}\n")

    print(f"\nSuccessfully generated {len(vectors)} NTT and {len(vectors)} INTT "
          f"test vector pairs in '{output_dir}' (all round-trips verified).")

if __name__ == "__main__":
    # Always write vectors next to the repository root, wherever this is run from
    repo_root = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
    os.chdir(repo_root)
    generate_all_vectors()
