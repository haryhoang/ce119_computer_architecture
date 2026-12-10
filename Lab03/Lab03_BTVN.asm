.data 
a: .space 1000
sizea: .word 0
tab: .asciiz " "
tab1: .asciiz "\n"
result1: .asciiz "So lon nhat trong mang vua nhap la: "
result2: .asciiz "So nho nhat trong mang vua nhap la: "

even_noti: .asciiz "So chan"
odd_noti: .asciiz "So le"
.text
_main:
la $s2, a # base a = $s2
addi $s0, $zero, 0 # i =s0
# ------------------ Nhap n ----------------
nhapn:
li $v0, 5
syscall 
move $s1, $v0 # n = s1: so phan tu cua mang

beq $s1, $zero, nhapn
slt $t0, $s1, $zero
bne $t0, $zero, nhapn

loop: #nhap mang 
slt $t0, $s0, $s1
beq $t0, $zero, exit_loop

#nhap phan tu vao
li $v0, 5
syscall
move $t1, $v0 # t1 la phan tu em them vo

# moi phan tu em luu = 1 word
sll $t2, $s0, 2
add $t2, $t2, $s2
sw $t1, 0($t2) # a[i] = t1 (t1 = vo -> em nap truoc do)

#tang i
addi $s0, $s0, 1
j loop
exit_loop:
# =================================================================================#
#chuong trinh tim so lon nhat:
lw $s3, 0($s2) # setup max = $s3 = a[0]
# reset i = 0
addi $s0, $zero, 0 #i = 0
loop1:
slt $t0, $s0, $s1 #if i < n -> run
beq $t0, $zero, endloop1
# code c so sanh: if (a[i] > max) max = a[i]
sll $t1, $s0, 2
add $t1, $t1, $s2 
lw $t2, 0($t1) # load a[i]

slt $t3, $s3, $t2 #if max < a[i] -> t2 = 1 -> out -> t2 = 0
beq $t3, $zero, jump1
lw $s3, 0($t1) # cap nhat max:

jump1:
addi $s0, $s0, 1
j loop1

endloop1:
#in ra kq:
li $v0, 4
la $a0, tab1
syscall 

li $v0, 4
la $a0, result1
syscall 

li $v0, 1
move $a0, $s3
syscall

li $v0, 4
la $a0, tab
syscall 

jal check_even_odd


# ====================================================================
#chuong trinh tim so nho nhat
lw $s3, 0($s2) # setup min = $s3 = a[0]

# reset i = 0
addi $s0, $zero, 0 #i = 0
loop2:
slt $t0, $s0, $s1 #if i < n -> run
beq $t0, $zero, endloop2

# code c so sanh: if (a[i] < min) min = a[i]
sll $t1, $s0, 2
add $t1, $t1, $s2 
lw $t2, 0($t1) # load a[i]

slt $t3, $t2, $s3 #if a[i] < min -> t3 = 1 -> out when -> t3 = 0
beq $t3, $zero, jump2
lw $s3, 0($t1) # cap nhat min:

jump2:
addi $s0, $s0, 1
j loop2

endloop2:
#in ra kq:
li $v0, 4
la $a0, tab1
syscall 

li $v0, 4
la $a0, result2
syscall 

li $v0, 1
move $a0, $s3
syscall
li $v0, 4
la $a0, tab
syscall 

jal check_even_odd


exitprogam:
li $v0, 10
syscall
 
 
# ===================================================== 
#Chuong trinh kiem tra chan le

check_even_odd:
andi $t0, $s3, 1
beq $t0, $zero, eventag

oddtag:
li $v0, 4
la $a0, odd_noti
syscall
jr $ra

eventag:
li $v0, 4
la $a0, even_noti
syscall
jr $ra


