.data
one: .float 1.0
zero: .float 0.0
msg_n: .asciiz "Digite o valor de n: "
msg_elem: .asciiz "Digite o elemento (float): "
user_label: .asciiz "\nMatriz do usuário:\n"
id_label: .asciiz "\nMatriz identidade:\n"
space: .asciiz "    "
newline: .asciiz "\n"

.text
.globl main
main:
    # --- Lê n ---
    addi $v0, $zero, 4
    la $a0, msg_n
    syscall

    addi $v0, $zero, 5
    syscall
    move $t0, $v0        # $t0 = n

    # --- Aloca matriz do usuário ---
    mul $t1, $t0, $t0
    addi $t2, $zero, 4
    mul $t3, $t1, $t2
    addi $v0, $zero, 9
    move $a0, $t3
    syscall
    move $s0, $v0        # ponteiro matriz do usuário

    # --- Aloca matriz identidade ---
    addi $v0, $zero, 9
    move $a0, $t3
    syscall
    move $s1, $v0        # ponteiro matriz identidade

    # --- Lê elementos do usuário ---
    addi $t4, $zero, 0
input_rows:
    slt $t9, $t4, $t0
    beq $t9, $zero, fill_identity

    addi $t5, $zero, 0
input_cols:
    slt $t9, $t5, $t0
    beq $t9, $zero, next_input_row

    addi $v0, $zero, 4
    la $a0, msg_elem
    syscall

    addi $v0, $zero, 6   # read_float
    syscall

    mul $t6, $t4, $t0
    add $t6, $t6, $t5
    sll $t6, $t6, 2
    add $t7, $s0, $t6
    swc1 $f0, 0($t7)

    addi $t5, $t5, 1
    j input_cols

next_input_row:
    addi $t4, $t4, 1
    j input_rows

# --- Preenche matriz identidade ---
fill_identity:
    addi $t4, $zero, 0
identity_rows:
    slt $t9, $t4, $t0
    beq $t9, $zero, print_matrices

    addi $t5, $zero, 0
identity_cols:
    slt $t9, $t5, $t0
    beq $t9, $zero, next_identity_row

    mul $t6, $t4, $t0
    add $t6, $t6, $t5
    sll $t6, $t6, 2
    add $t7, $s1, $t6

    # se i == j -> 1.0, else 0.0
    beq $t4, $t5, diag_id
    la $a0, zero
    lwc1 $f0, 0($a0)        # 0.0
    j continue_id

diag_id:
    la $a0, one
    lwc1 $f0, 0($a0)        # 1.0

continue_id:
    swc1 $f0, 0($t7)


    addi $t5, $t5, 1
    j identity_cols

next_identity_row:
    addi $t4, $t4, 1
    j identity_rows

# --- Imprime matrizes com cabeçalho ---
print_matrices:
    # imprime label matriz do usuário
    addi $v0, $zero, 4
    la $a0, user_label
    syscall

    addi $t4, $zero, 0
print_user_rows:
    slt $t9, $t4, $t0
    beq $t9, $zero, print_id_label

    addi $t5, $zero, 0
print_user_cols:
    slt $t9, $t5, $t0
    beq $t9, $zero, next_user_row

    mul $t6, $t4, $t0
    add $t6, $t6, $t5
    sll $t6, $t6, 2
    add $t7, $s0, $t6

    lwc1 $f12, 0($t7)
    addi $v0, $zero, 2
    syscall

    addi $v0, $zero, 4
    la $a0, space
    syscall

    addi $t5, $t5, 1
    j print_user_cols

next_user_row:
    addi $v0, $zero, 4
    la $a0, newline
    syscall

    addi $t4, $t4, 1
    j print_user_rows

# imprime label matriz identidade
print_id_label:
    addi $v0, $zero, 4
    la $a0, id_label
    syscall

    addi $t4, $zero, 0
print_id_rows:
    slt $t9, $t4, $t0
    beq $t9, $zero, end_program

    addi $t5, $zero, 0
print_id_cols:
    slt $t9, $t5, $t0
    beq $t9, $zero, next_id_row

    mul $t6, $t4, $t0
    add $t6, $t6, $t5
    sll $t6, $t6, 2
    add $t7, $s1, $t6

    lwc1 $f12, 0($t7)
    addi $v0, $zero, 2
    syscall

    addi $v0, $zero, 4
    la $a0, space
    syscall

    addi $t5, $t5, 1
    j print_id_cols

next_id_row:
    addi $v0, $zero, 4
    la $a0, newline
    syscall

    addi $t4, $t4, 1
    j print_id_rows

end_program:
    addi $v0, $zero, 10
    syscall
