crashbackups stop
drc off
load /foss/designs/sky130-cmos-inverter/inverter.mag
select top cell
flatten inverter_flat
load inverter_flat
cellname delete inverter
cellname rename inverter_flat inverter
select top cell
extract path /foss/designs/sky130-cmos-inverter/inverter.magic.lvs
extract no capacitance
extract no coupling
extract no resistance
extract no length
extract all
ext2spice lvs
ext2spice -p /foss/designs/sky130-cmos-inverter/inverter.magic.lvs -o /foss/designs/sky130-cmos-inverter/inverter.magic.lvs/inverter.ext.spc
quit -noprompt
