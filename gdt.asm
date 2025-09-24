gdt:
    null_descriptor           : dw 0, 0, 0, 0
    kernel_code_descriptor    : dw 0xffff, 0x0000, 0x9a00, 0x00cf   ; +8d
    kernel_data_descriptor    : dw 0xffff, 0x0000, 0x9200, 0x00cf   ; +16d
    userspace_code_descriptor : dw 0xffff, 0x0000, 0xfa00, 0x00cf   ; +24d
    userspace_data_descriptor : dw 0xffff, 0x0000, 0xf200, 0x00cf   ; +32d

gdtr:
    gdt_size_in_bytes : dw ( 5 * 8 )
    gdt_base_address  : dd gdt
