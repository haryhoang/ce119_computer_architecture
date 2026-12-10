.data 
a: .space 1000
sizea: .word 0
tab: .asciiz " "

.text
_main:
la $s2, a # base a = $s2
la $t2, a # base a = $s2
addi $s0, $zero, 0 # index i = $s0
# -------------------- Nhap n ----------------------------
nhapn:
li $v0, 5
syscall 
move $s1, $v0 # n = s1

beq $s1, $zero, nhapn
slt $t0, $s1, $zero
bne $t0, $zero, nhapn
# ------------------ Ch??ng trình chính -----------------------
loop:
slt $t0, $s0, $s1
beq $t0, $zero, exit_loop

# Nhap phan tu vao
li $v0, 5
syscall
move $t1, $v0 # t1 la phan tu em them vo

# moi phan tu em luu = 1 word
sw $t1, 0($t2) # a[i] = t1 (t1 = vo -> em nap truoc do)

#tang truc tiep dia chi con tro mang (da co dia chi khac thay the)
addi $t2, $t2, 4
addi $s0, $s0, 1
j loop
exit_loop:
# --------------------------- In Mang ---------------------

#set min = a[0]
# use size = t2
lw $s3, 0($s2) #t0 = a[0]
addi $s0, $zero, 0 # s0 = i= 0


while_loop:
slt $t0, $s0, $s1
beq $t0, $zero, break_while


sll $t1, $s0, 2 
add $t1, $t1, $s2
lw $t2, 0($t1)

# compare a[i] and a[0]
slt $t4, $t2, $s3 
beq $t4, $zero, if

move $s3, $t2 # min = a[i]
#orr lw $s3, 0($t1)

if:
addi $s0, $s0, 1
j while_loop


break_while:
    # In gia tri nho nhat (min dang luu o $s3)
    li $v0, 1
    move $a0, $s3
    syscall

exit_loop1:
li $v0, 10
syscall
