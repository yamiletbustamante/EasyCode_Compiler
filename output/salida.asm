; ----------------------
; Programa generado por EasyCode
; ----------------------
.model small
.386
.stack 64
.data

resultado DW 0
opcion   DW 0
contador DW 0
promedio DW 0
x        DW 0
y        DW 0
i        DW 0
esValido DW 0
t1       DW 0
t2       DW 0
t3       DW 0
t4       DW 0
t5       DW 0
t6       DW 0
t7       DW 0
t8       DW 0
t9       DW 0

.code
main PROC NEAR
    mov ax, @data
    mov ds, ax

    MOV AX, 10
    MOV [contador], AX

    MOV AX, 0
    MOV [resultado], AX

    MOV AX, 5
    MOV [x], AX

    MOV AX, 7
    MOV [y], AX

    MOV AX, 0
    MOV [promedio], AX

    MOV AX, 1
    MOV [esValido], AX

    MOV AX, [x]
    ADD AX, [y]
    MOV [t1], AX

    MOV AX, [t1]
    MOV [resultado], AX

    MOV AX, [y]
    ADD AX, 2
    MOV [t2], AX

    MOV AX, [t2]
    MOV [resultado], AX

L19:

    MOV AX, [t3]
    CMP AX, 0
    JE L20

    MOV AX, [resultado]
    ADD AX, [contador]
    MOV [t4], AX

    MOV AX, [t4]
    MOV [resultado], AX

    MOV AX, [contador]
    MOV [contador], AX

    JMP L19

L20:

    MOV AX, [t5]
    CMP AX, 0
    JE L30

    JMP L31

L30:

L31:

    MOV AX, 1
    MOV [i], AX

L39:

    MOV AX, [t6]
    CMP AX, 0
    JE L41

    JMP L40

L40:

    JMP L39

L41:

    MOV AX, 2
    MOV [opcion], AX

    MOV AX, [t7]
    CMP AX, 0
    JE L56

    JMP L55

L56:

    MOV AX, [t8]
    CMP AX, 0
    JE L62

    JMP L55

L62:

L55:

    MOV AX, [x]
    ADD AX, [y]
    MOV [t9], AX

    MOV AX, [t9]
    MOV [resultado], AX

    mov ax, 4C00h
    int 21h
main ENDP
END main
