# ===== top_shift：4 位移位寄存器演示约束 =====
# 时钟：BTNC 按键
set_property PACKAGE_PIN U18 [get_ports CLK]
set_property IOSTANDARD LVCMOS33 [get_ports CLK]

# 异步清零：BTNU（低电平有效）
set_property PACKAGE_PIN T18 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

# 同步置数使能：SW7（高电平有效）
set_property PACKAGE_PIN W13 [get_ports load]
set_property IOSTANDARD LVCMOS33 [get_ports load]

# 4 位置数数据：SW1~SW4
set_property PACKAGE_PIN V16 [get_ports {data_in[0]}]
set_property PACKAGE_PIN W16 [get_ports {data_in[1]}]
set_property PACKAGE_PIN W17 [get_ports {data_in[2]}]
set_property PACKAGE_PIN W15 [get_ports {data_in[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {data_in[*]}]

# 状态输出：LD0~LD3
set_property PACKAGE_PIN U16 [get_ports {Q[0]}]
set_property PACKAGE_PIN E19 [get_ports {Q[1]}]
set_property PACKAGE_PIN U19 [get_ports {Q[2]}]
set_property PACKAGE_PIN V19 [get_ports {Q[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Q[*]}]
