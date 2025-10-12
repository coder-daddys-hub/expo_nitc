#!/bin/bash

## STAGE 14 Round Robin Scheduler

cd $HOME/myexpos/expl
./expl ./expl_progs/odd100.expl
./expl ./expl_progs/even100.expl
./expl ./expl_progs/idle.expl

cd $HOME/myexpos/spl
./spl ./spl_progs/interrupts/INT1_timer_v4.spl
./spl ./spl_progs/interrupts/INT10_haltprog_v2.spl
./spl ./spl_progs/modules/MOD7_boot_module_v2.spl
./spl ./spl_progs/modules/MOD5_scheduler_v1.spl
./spl ./spl_progs/operating_system/os_v8.spl

cd $HOME/myexpos/xfs-interface
./xfs-interface load --init $HOME/myexpos/expl/expl_progs/odd100.xsm
./xfs-interface rm even100.xsm
./xfs-interface load --exec $HOME/myexpos/expl/expl_progs/even100.xsm
./xfs-interface load --idle $HOME/myexpos/expl/expl_progs/idle.xsm
./xfs-interface load --int=timer $HOME/myexpos/spl/spl_progs/interrupts/INT1_timer_v4.xsm
./xfs-interface load --int=10 $HOME/myexpos/spl/spl_progs/interrupts/INT10_haltprog_v2.xsm
./xfs-interface load --module 7 $HOME/myexpos/spl/spl_progs/modules/MOD7_boot_module_v2.xsm
./xfs-interface load --module 5 $HOME/myexpos/spl/spl_progs/modules/MOD5_scheduler_v1.xsm
./xfs-interface load --os $HOME/myexpos/spl/spl_progs/operating_system/os_v8.xsm

cd $HOME/myexpos/xsm
echo "starting machine"
<<<<<<< HEAD
./xsm --timer 10 --debug
=======
./xsm --timer 10 --debug
>>>>>>> main
