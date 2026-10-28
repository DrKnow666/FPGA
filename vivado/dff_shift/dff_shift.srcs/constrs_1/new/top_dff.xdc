# ===== top_dff：D 触发器演示约束 =====
# 时钟：BTNC 按键
set_property PACKAGE_PIN U18 [get_ports CLK]
set_property IOSTANDARD LVCMOS33 [get_ports CLK]

# 数据输入 D：SW1
set_property PACKAGE_PIN V16 [get_ports D]
set_property IOSTANDARD LVCMOS33 [get_ports D]

# 置位 S_n：BTND；复位 R_n：BTNU（均为低电平有效）
set_property PACKAGE_PIN U17 [get_ports S_n]
set_property IOSTANDARD LVCMOS33 [get_ports S_n]
set_property PACKAGE_PIN T18 [get_ports R_n]
set_property IOSTANDARD LVCMOS33 [get_ports R_n]

# 输出：Q → LD0，Qn → LD1
set_property PACKAGE_PIN U16 [get_ports Q]
set_property IOSTANDARD LVCMOS33 [get_ports Q]
set_property PACKAGE_PIN E19 [get_ports Qn]
set_property IOSTANDARD LVCMOS33 [get_ports Qn]
