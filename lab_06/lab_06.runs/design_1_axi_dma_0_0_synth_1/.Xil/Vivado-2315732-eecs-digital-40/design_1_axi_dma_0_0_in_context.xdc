set_property -quiet CLOCK_PERIOD_OOC_TARGET 6.667 [get_ports -no_traverse -quiet m_axi_s2mm_aclk]
set_property -quiet CLOCK_PERIOD_OOC_TARGET 6.667 [get_ports -no_traverse -quiet s_axi_lite_aclk]
set_property -quiet IS_IP_OOC_CELL TRUE [get_cells -of [get_ports -no_traverse -quiet axi_dma_tstvec[0]]]
