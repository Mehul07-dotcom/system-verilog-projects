#makefile

testname='BTW_RESET_TEST'
TOP_MODULE=tb_top
comp:
	vlog ../RTL/APB_SLAVE.svp ../TEST/apb_test_pkg.sv ../TOP/apb_testbench.sv +incdir+../ENV +incdir+../TEST

comp1:
	vlog -coveropt 3 +acc +cover ../RTL/APB_SLAVE.svp ../TEST/apb_test_pkg.sv ../TOP/apb_testbench.sv +incdir+../ENV +incdir+../TEST

sim:
	vsim -voptargs=+acc $(TOP_MODULE) +$(testname)

sim1:
	vsim -voptargs=+acc $(TOP_MODULE) -c -do "run -all; exit" +$(testname)

sim2:
	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save -onexit -directive -cvg -codeall ram_cg.ucdb; run -all; exit" +$(testname)

report:
	vcover report -details -html -output ram_cg ram_cg.ucdb

all: comp sim1

runsim: comp1 sim2 report
	
TEST1=B2B_TEST
TEST2=WRITE_TEST
TEST3=WRITE_READ_TEST8
TEST4=INVALID_ADDR_TEST
TEST5=RANDOM_TEST
TEST6=BTW_RESET_TEST
#TEST7=RANDOM_TEST
#TEST8=RD_TEST
#TEST9=WR_TEST
#TEST10=DIRECTED_CASE
#TEST11=
#TEST12=
#TEST13=
merge_cov_name = ram_cg
merge_cov_dir = ram_cg

regress:
	vlog -coveropt 3 +acc +cover ../RTL/APB_SLAVE.svp ../TEST/apb_test_pkg.sv ../TOP/apb_testbench.sv +incdir+../ENV +incdir+../TEST
	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST1).ucdb; run -all; exit" +$(TEST1) -l $(TEST1).log
	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST2).ucdb; run -all; exit" +$(TEST2) -l $(TEST2).log
	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST3).ucdb; run -all; exit" +$(TEST3) -l $(TEST3).log
	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST4).ucdb; run -all; exit" +$(TEST4) -l $(TEST4).log
	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST5).ucdb; run -all; exit" +$(TEST5) -l $(TEST5).log
	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST6).ucdb; run -all; exit" +$(TEST6) -l $(TEST6).log
#	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST7).ucdb; run -all; exit" +$(TEST7) -l $(TEST7).log
#	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST8).ucdb; run -all; exit" +$(TEST8) -l $(TEST8).log
#	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST9).ucdb; run -all; exit" +$(TEST9) -l $(TEST79).log
#	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST10).ucdb; run -all; exit" +$(TEST10) -l $(TEST10).log
#	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST11).ucdb; run -all; exit" +$(TEST11) -l $(TEST11).log
#	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST12).ucdb; run -all; exit" +$(TEST12) -l $(TEST12).log
#	vsim -coverage -voptargs=+acc $(TOP_MODULE) -c -do "coverage save  -onexit -directive -cvg -codeall $(TEST13).ucdb; run -all; exit" +$(TEST13) -l $(TEST13).log
	vcover	merge $(merge_cov_name).ucdb  $(TEST1).ucdb  $(TEST2).ucdb  $(TEST3).ucdb  $(TEST4).ucdb $(TEST5).ucdb $(TEST6).ucdb
	vcover report -html -details -output $(merge_cov_dir) $(merge_cov_name).ucdb
	rm $(TEST1).ucdb  $(TEST2).ucdb  $(TEST3).ucdb  $(TEST4).ucdb $(TEST5).ucdb $(TEST6).ucdb

