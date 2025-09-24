start:
    mov ax, 07C0h
    mov ds, ax  ; set data segment memory address

    mov si, title_string
    call print_string

    mov si, message_string
    call print_string

    call load_kernel_from_disk
    jmp 0900h:0000  ; change `cs` from 07C0h to 0900h and set `ip` to 0

load_kernel_from_disk:
    mov ax, [curr_sector_to_load]
    sub ax, 2
    mov bx, 512d
    mul bx
    mov bx, ax  ; memory address

    mov ax, 0900h
    mov es, ax  ; set a new data segment memory address

    mov ah, 02h ; service number to load sectors
    mov al, 01h ; num of sectors
    mov ch, 0h  ; track number
    mov cl, [curr_sector_to_load]; sector number
    mov dh, 0h  ; head number
    mov dl, 80h ; disk type
    int 13h ; 13h:02h loads data from disk to memory `es:bx`

    jc kernel_load_error

    sub byte [number_of_sectors_to_load], 1
    add byte [curr_sector_to_load], 1
    cmp byte [number_of_sectors_to_load], 0

    jne load_kernel_from_disk

    ret

kernel_load_error:
    mov si, load_error_string
    call print_string

    jmp $

print_string:
    mov ah, 0Eh

print_char:
    lodsb   ; transfer 1 byte from `si` to `al and increment `si` by 1 byte

    cmp al, 0
    je printing_finished

    int 10h

    jmp print_char

printing_finished:
    mov al, 10d ; print new line
    int 10h

    ; read current cursor position
    mov ah, 03h
    mov bh, 0
    int 10h

    ; move the cursor to the beginning
    mov ah, 02h
    mov dl, 0
    int 10h

    ret

title_string db 'The Bootloader of 539kernel.', 0
message_string db 'The kernel is loading...', 0
load_error_string db 'The kernel cannot be loaded', 0
number_of_sectors_to_load db 15d
curr_sector_to_load db 2d

times 510-($-$$) db 0
dw 0xAA55
