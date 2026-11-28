%include 'in_out.asm'
section .data
msg1 db "Введите число X: ",0h
msg2 db "Введите число A: ",0h
msg3 db "Ответ: ",0h
section .bss
result resb 10
A resb 10
X resb 10
section .text
global _start
_start:
    mov eax,msg1
    call sprint
    mov ecx,X
    mov edx,10
    call sread
    mov eax,X
    call atoi
    mov [X],eax
    
    mov eax,msg2
    call sprint
    mov ecx,A
    mov edx,10
    call sread
    mov eax,A
    call atoi
    mov [A],eax
    
    mov ecx,[X]
    cmp ecx,0
    je cond1
    mov ecx,[A]
    mul ecx,4
    add ecx,[X]
    mov [result],ecx
    jmp fin
cond1:
    mov ecx,[A]
    mul ecx,4
    mov [result],ecx
    jmp fin
fin:
    mov eax, msg3
    call sprint
    mov eax,[result]
    call iprintLF
    call quit
