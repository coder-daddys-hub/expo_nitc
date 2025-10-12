#!/bin/bash

version_timer=3
version_write=1
version_os=6
##remove programs spl
cd spl/spl_progs/operating_system
rm os_v$version_os.xsm
echo "os.xsm deleted"
cd ../interrupts
rm INT7_write_v$version_write.xsm
echo "int7_write.xsm deleted"
rm INT1_timer_v$version_timer.xsm
echo "int1_timer.xsm deleted"
##remove programs expl
cd ../../../expl/expl_progs
rm numbers50.xsm
echo "init.xsm deleted"
rm idle.xsm
echo "idle.xsm deleted"
echo "----------------------------"
#recompile all programs spl
cd ../../spl
./spl ./spl_progs/operating_system/os_v$version_os.spl
echo "os compiled"
./spl ./spl_progs/interrupts/INT1_timer_v$version_timer.spl
echo "timer compiled"
./spl ./spl_progs/interrupts/INT7_write_v$version_write.spl
echo "write interrupt compiled"
./spl ./spl_progs/interrupts/INT10_haltprog.spl
echo "halt interrupt compiled"
#recompile all programs expl
cd ../expl
./expl ./expl_progs/numbers50.expl
echo "user program compiled (init)"
./expl ./expl_progs/idle.expl
echo "idle program compiled"
echo "----------------------------"
#load all programs to disk
cd ../xfs-interface
./xfs-interface load --os $HOME/myexpos/spl/spl_progs/operating_system/os_v$version_os.xsm
echo "os loaded on disk"
./xfs-interface load --int=timer $HOME/myexpos/spl/spl_progs/interrupts/INT1_timer_v$version_timer.xsm
echo "timer loaded on disk"
./xfs-interface load --exhandler $HOME/myexpos/spl/spl_progs/exceptions/exceptprog.xsm
echo "exception handler loaded on disk"
./xfs-interface load --int=7 $HOME/myexpos/spl/spl_progs/interrupts/INT7_write_v1.xsm
echo "write interrupt 7 loaded on disk"
./xfs-interface load --int=10 $HOME/myexpos/spl/spl_progs/interrupts/INT10_haltprog.xsm
echo "halt interrupt loaded on disk"
./xfs-interface load --init $HOME/myexpos/expl/expl_progs/numbers50.xsm
echo "user program loaded on disk"
./xfs-interface load --idle $HOME/myexpos/expl/expl_progs/idle.xsm
echo "idle program loaded on disk"
echo "----------------------------"
cd ../xsm
./xsm --timer 100
