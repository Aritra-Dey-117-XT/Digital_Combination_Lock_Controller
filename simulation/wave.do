onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix hexadecimal /DCLC_TB/CLK
add wave -noupdate -radix hexadecimal /DCLC_TB/RST
add wave -noupdate -radix hexadecimal /DCLC_TB/CLR
add wave -noupdate -radix hexadecimal /DCLC_TB/input_valid
add wave -noupdate -radix hexadecimal /DCLC_TB/digit
add wave -noupdate -radix hexadecimal /DCLC_TB/unlock
add wave -noupdate -radix hexadecimal /DCLC_TB/lockout
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {324581 ns}
