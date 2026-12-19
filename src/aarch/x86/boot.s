 ;|---------------------------------------|
 ;|   N.A.C. - 2026                       |
 ;| Author: battleboar                    |
 ;| File: boot.s (NASM)                   |
 ;| License: MIT                          |
 ;|---------------------------------------|

ORG 0x7C00
[BITS 16]

start:

  cli 
  mov ax, 0x07C0
  mov ds, ax
  mov es, ax
  mov ss, ax
  mov sp, 0x7C00

  mov ah, 0x0E
  mov al, 'B'
  int 0x10

  mov ax, 0x1000
  mov es, ax
  xor bx, bx

  mov ah, 0x02
  mov al, 2
  mov ch, 0x00
  mov cl, 0x02
  mov dh, 0x00
 
  int 0x13
  jc err

  mov ah, 0x0E
  mov al, 'L'
  int 0x10

  cli
  jmp 0x1000:0x0000

err:
  mov ah, 0x0E
  mov al, 'E'
  int 0x10
  cli
  hlt
  jmp $

times 510 - ($ - $$) db 0
dw 0xAA55
