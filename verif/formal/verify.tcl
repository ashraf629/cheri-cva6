clear -all ;# Make this file reloadable

# It is unclear if this actually helps with elaboration
set_incremental_compilation_mode on

# Enable broad caching of proof results.
set_prove_cache on
set_prove_cache_path jgproofs
set_prove_cache_mode coi
set_prove_cache_traces true

# Use option +define+SYNTHESIS to turn off simulation assertions, etc
analyze -sv12 -f build/filelist.txt

# We won't blackbox the cache logic (apart from sram_cache), instead we
# will just require that it is always disabled, for now (see below)
elaborate -top formal_top -disable_auto_bbox -bbox_m sram_cache

clock clk_i
reset ~rst_ni

# Disable caching for both data and instructions by stopping at the CSR regfile output.
# I wonder if it's better to just have a zero size cache or something instead?
stopat { cva6_i.csr_regfile_i.dcache_en_o cva6_i.csr_regfile_i.icache_en_o }
assume -name cache_not_enabled { !cva6_i.csr_regfile_i.icache_en_o && !cva6_i.csr_regfile_i.dcache_en_o }

