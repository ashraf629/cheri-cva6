CVA6_ROOT=../..
export CVA6_REPO_DIR=${CVA6_ROOT}
export HPDCACHE_DIR=${CVA6_ROOT}/core/cache_subsystem/hpdcache
export TARGET_CFG=${CVA6_ROOT}/verif/formal/formal

.PHONY: build/filelist.txt
build/filelist.txt:
	mkdir -p build
	python3 tools/flist.py formal.flist --copy build/copy > build/filelist.txt

.PHONY: jg
jg: build/filelist.txt
	jg verify.tcl -allow_unsupported_OS -acquire_proj

# intended for regressions / unattended runs.
.PHONY: all
all: build/filelist.txt
	jg verify.tcl -allow_unsupported_OS -acquire_proj -no_gui

.PHONY: clean
clean:
	rm -rf build/
	rm -rf jgproject/
