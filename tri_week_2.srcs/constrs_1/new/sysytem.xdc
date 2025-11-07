#####################################################################
## 配置电压设置
#####################################################################
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

#####################################################################
## 输入信号管脚分配 - 使用Zynq开发板常用IO管脚
#####################################################################

# 输入信号 A - 连接到按钮或开关
set_property PACKAGE_PIN U16 [get_ports A]
set_property IOSTANDARD LVCMOS33 [get_ports A]
set_property PULLUP true [get_ports A]

# 输入信号 B - 连接到按钮或开关
set_property PACKAGE_PIN Y17 [get_ports B]
set_property IOSTANDARD LVCMOS33 [get_ports B]
set_property PULLUP true [get_ports B]

# 输入进位 Ci - 连接到按钮或开关
set_property PACKAGE_PIN W17 [get_ports Ci]
set_property IOSTANDARD LVCMOS33 [get_ports Ci]
set_property PULLUP true [get_ports Ci]

#####################################################################
## 输出信号管脚分配 - 连接到LED用于观察结果
#####################################################################

# 和输出 S - 连接到LED0
set_property PACKAGE_PIN W16 [get_ports S]
set_property IOSTANDARD LVCMOS33 [get_ports S]

# 进位输出 Co - 连接到LED1
set_property PACKAGE_PIN V16 [get_ports Co]
set_property IOSTANDARD LVCMOS33 [get_ports Co]

#####################################################################
## 时序约束
#####################################################################

# 创建虚拟时钟用于时序约束
create_clock -name virtual_clk -period 10.000

# 输入延迟约束
set_input_delay -clock virtual_clk -max 2 [get_ports {A B Ci}]

# 输出延迟约束
set_output_delay -clock virtual_clk -max 2 [get_ports {S Co}]

#####################################################################
## 其他约束
#####################################################################

# 禁止优化关键信号
set_property KEEP true [get_nets {S Co}]

# 设置驱动强度
set_property DRIVE 12 [get_ports {S Co}]

# 设置摆率
set_property SLEW SLOW [get_ports {S Co}]