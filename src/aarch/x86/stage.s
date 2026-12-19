 ;|---------------------------------------|
 ;|   N.A.C. - 2026                       |
 ;| Author: battleboar                    |
 ;| File: stage.s (NASM)                  |
 ;| License: MIT                          |
 ;|---------------------------------------|

[BITS 16]

start:
  cli
  mov ax, 0x1000
  mov ds, ax
  mov es, ax
  mov ss, ax
  mov sp, 0x100

a20_start:
  mov ax, 0x2403
  int 0x15
  jc a20_ns
  test  ah, ah
  jnz a20_ns

  mov ax, 0x2402
  int 0x15
  jc a20_failed
  test ah, ah
  jnz a20_failed
  test al, al
  jnz a20_activated

  mov ax, 0x2401
  int 0x15
  jc a20_failed

a20_activated:

  mov ah, 0x0E
  mov al, 'A' ; d: a20
  int 0x10

  mov ax, 0x1000
  mov ds, ax    
  lgdt [gdtr]   

  mov ah, 0x0E
  mov al, 'T' ; d: gdt
  int 0x10

  mov eax, cr0  ; 1
  or al, 1      ; 1
  mov cr0, eax  ; 1

  db 0x66
  db 0xEA
  dd 0x10000 + protected_entry
  dw 0x08

a20_ns:
  cli
  hlt
  jmp $

a20_failed:
  cli
  hlt
  jmp $

[BITS 32]

protected_entry:

  mov ax, 0x10
  mov ds, ax
  mov es, ax
  mov fs, ax
  mov gs, ax
  mov ss, ax
; mov esp, 0x7C00 dont worry


  cld

  mov edi, 0xB8000
  mov ecx, 80 * 20
  mov ax, 0x4020
  rep stosw

  mov edi, 0xB8000 + (2 * 80 + 0) * 2
  mov esi, msg1 + 0x10000
  mov ah, 0x4F
  call print_str

  mov edi, 0xB8000 + (3 * 80 + 0) * 2
  mov esi, msg2 + 0x10000
  mov ah, 0x4F
  call print_str

  mov edi, 0xB8000 + (4 * 80 + 0) * 2
  mov esi, msg3 + 0x10000
  mov ah, 0x4F
  call print_str

  mov edi, 0xB8000 + (5 * 80 + 0) * 2
  mov esi, msg4 + 0x10000
  mov ah, 0x4F
  call print_str

  mov edi, 0xB8000 + (6 * 80 + 0) * 2
  mov esi, msg5 + 0x10000
  mov ah, 0x4F
  call print_str

  mov edi, 0xB8000 + (7 * 80 + 0) * 2
  mov esi, msg6 + 0x10000
  mov ah, 0x4F
  call print_str

.done:
  cli
  hlt
  jmp $

print_str:
  lodsb
  test al, al
  jz .end
  stosw
  jmp print_str

.end:
    ret

eyos: db "====================================EYOS===================================="
msg1: db "I'm coming back to the project. Already done: A20, GDT, Protected Mode.", 0
msg2: db "Right now I'm working on the kernel skeleton. The philosophy of the", 0
msg3: db "project was tossed from side to side for a long time, and only recently", 0
msg4: db "found peace. The project was rewritten from scratch - it took a while,", 0
msg5: db "but honestly. While things are calm, I'm starting to remember programming", 0
msg6: db "and moving this project forward. ISO builds will come out more often.", 0

end:
  cli
  hlt
  jmp $

section .data
align 16

gdt_start:
gdt_null:
	dd 0x00000000
	dd 0x00000000

gdt_code:
	dw 0xFFFF
	dw 0x0000
	db 0x00
	db 0x9A
	db 0xCF
	db 0x00

gdt_data:
	dw 0xFFFF
	dw 0x0000
	db 0x00
	db 0x92
	db 0xCF
	db 0x00

gdt_end:

gdtr:
	dw gdt_end - gdt_start - 1
	dd 0x10000 + gdt_start

protected_entry_offset equ protected_entry - $$ ; Hmm
