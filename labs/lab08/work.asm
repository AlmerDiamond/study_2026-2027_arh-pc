%include 'in_out.asm'

SECTION .data
msg db 'Функция: f(x)=15x+2',0
res db 'Результат: ',0

SECTION .text
global _start

_start:
    mov eax, msg
    call sprintLF
    pop ecx
    pop edx
    sub ecx,1
    mov esi,0
next:
    cmp ecx,0h
    jz _end
    pop eax
    call atoi
    mul eax,15
    add eax,2
    add esi,eax
    loop next
_end:
    mov eax, res
    call sprint
    mov eax, esi
    call iprintLF
    call quit