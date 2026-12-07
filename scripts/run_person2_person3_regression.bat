@echo off
REM ============================================================================
REM Complete System Regression & Verification Suite (Person 1 + Person 2 + Person 3)
REM ============================================================================

set VIVADO_BIN=C:\Xilinx\Vivado\2018.3\bin
set XVLOG=%VIVADO_BIN%\xvlog.bat
set XELAB=%VIVADO_BIN%\xelab.bat
set XSIM=%VIVADO_BIN%\xsim.bat

echo ============================================================================
echo   FULL PROJECT REGRESSION SUITE: ML-KEM NTT ACCELERATOR
echo   Includes: Person 1 (Architecture), Person 2 (Arithmetic), Person 3 (System)
echo ============================================================================

REM 1. Person 2 Arithmetic Verification
echo.
echo [TEST 1/8] Running Person 2: barrett_reduce_tb...
call %XVLOG% -sv rtl/arith/barrett_reduce.sv tb/arith/barrett_reduce_tb.sv > nul
if errorlevel 1 goto fail
call %XELAB% -debug typical barrett_reduce_tb -s barrett_sim > nul
if errorlevel 1 goto fail
call %XSIM% barrett_sim -R
if errorlevel 1 goto fail

echo.
echo [TEST 2/8] Running Person 2: mod_mul_tb (Barrett Multiplier)...
call %XVLOG% -sv rtl/arith/barrett_reduce.sv rtl/arith/mod_mul.sv tb/arith/mod_mul_tb.sv > nul
if errorlevel 1 goto fail
call %XELAB% -debug typical mod_mul_tb -s mul_sim > nul
if errorlevel 1 goto fail
call %XSIM% mul_sim -R
if errorlevel 1 goto fail

echo.
echo [TEST 3/8] Running Person 2: mod_add_tb and mod_sub_tb...
call %XVLOG% -sv rtl/arith/mod_add.sv rtl/arith/mod_sub.sv tb/arith/mod_add_tb.sv tb/arith/mod_sub_tb.sv > nul
if errorlevel 1 goto fail
call %XELAB% -debug typical mod_add_tb -s add_sim > nul
if errorlevel 1 goto fail
call %XSIM% add_sim -R
if errorlevel 1 goto fail
call %XELAB% -debug typical mod_sub_tb -s sub_sim > nul
if errorlevel 1 goto fail
call %XSIM% sub_sim -R
if errorlevel 1 goto fail

REM 2. Person 1 Architecture Verification
echo.
echo [TEST 4/8] Running Person 1: butterfly_tb with Production Arithmetic...
call %XVLOG% -sv rtl/arith/barrett_reduce.sv rtl/arith/mod_add.sv rtl/arith/mod_sub.sv rtl/arith/mod_mul.sv rtl/ntt/butterfly.sv tb/ntt/butterfly_tb.sv > nul
if errorlevel 1 goto fail
call %XELAB% -debug typical butterfly_tb -s butterfly_prod_sim > nul
if errorlevel 1 goto fail
call %XSIM% butterfly_prod_sim -R
if errorlevel 1 goto fail

echo.
echo [TEST 5/8] Running Person 1: ntt_core_tb with Production Arithmetic...
call %XVLOG% -sv rtl/arith/barrett_reduce.sv rtl/arith/mod_add.sv rtl/arith/mod_sub.sv rtl/arith/mod_mul.sv rtl/ntt/butterfly.sv rtl/ntt/ntt_memory.sv rtl/ntt/twiddle_rom.sv rtl/ntt/ntt_controller.sv rtl/ntt/ntt_core.sv tb/ntt/ntt_core_tb.sv > nul
if errorlevel 1 goto fail
call %XELAB% -debug typical ntt_core_tb -s core_prod_sim > nul
if errorlevel 1 goto fail
call %XSIM% core_prod_sim -R
if errorlevel 1 goto fail

REM 3. Person 3 System-Level Verification
echo.
echo [TEST 6/8] Running Person 1: ntt_controller_tb (NTT + INTT address schedules)...
call %XVLOG% -sv rtl/ntt/ntt_controller.sv tb/ntt/ntt_controller_tb.sv > nul
if errorlevel 1 goto fail
call %XELAB% -debug typical ntt_controller_tb -s controller_prod_sim > nul
if errorlevel 1 goto fail
call %XSIM% controller_prod_sim -R
if errorlevel 1 goto fail

echo.
echo [TEST 7/8] Running ntt_core_intt_tb (Inverse NTT + Round Trip) with Production Arithmetic...
call %XVLOG% -sv rtl/arith/barrett_reduce.sv rtl/arith/mod_add.sv rtl/arith/mod_sub.sv rtl/arith/mod_mul.sv rtl/ntt/butterfly.sv rtl/ntt/ntt_memory.sv rtl/ntt/twiddle_rom.sv rtl/ntt/ntt_controller.sv rtl/ntt/ntt_core.sv tb/ntt/ntt_core_intt_tb.sv > nul
if errorlevel 1 goto fail
call %XELAB% -debug typical ntt_core_intt_tb -s core_intt_prod_sim > nul
if errorlevel 1 goto fail
call %XSIM% core_intt_prod_sim -R
if errorlevel 1 goto fail

echo.
echo [TEST 8/8] Running Person 3: system_top_tb (System Stress and Reset Recovery)...
call %XVLOG% -sv rtl/arith/barrett_reduce.sv rtl/arith/mod_add.sv rtl/arith/mod_sub.sv rtl/arith/mod_mul.sv rtl/ntt/butterfly.sv rtl/ntt/ntt_memory.sv rtl/ntt/twiddle_rom.sv rtl/ntt/ntt_controller.sv rtl/ntt/ntt_core.sv tb/system/system_top_tb.sv > nul
if errorlevel 1 goto fail
call %XELAB% -debug typical system_top_tb -s system_sim > nul
if errorlevel 1 goto fail
call %XSIM% system_sim -R
if errorlevel 1 goto fail

echo.
echo ============================================================================
echo   ALL 8 VERIFICATION TESTBENCHES COMPLETED AND PASSED (100%%)!
echo   Production Hardware Ready for Demonstration and Submission.
echo ============================================================================
exit /b 0

:fail
echo.
echo [FATAL ERROR] Regression suite encountered failure!
exit /b 1
