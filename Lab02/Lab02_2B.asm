.data 
string1: .asciiz "Nhap N (N la so nguyen duong va lon hon 1) " 
string2: .asciiz "Ket qua Sum sau khi chay chuong trinh " 
.text 
_start: 
#----------------------------------------------------
#Nap du lieu 
#-------------------------- Nhap N ---------------------- 
LoopHead:
li $v0, 4 
la $a0, string1 
syscall 
li $v0, 5 
syscall  
move $s1, $v0 # n = $s1
#-------------------------Kiem tra dieu kien N --------------
beq $s1, 1, LoopHead
slti $t0, $s1, 1
bne $t0, $zero, LoopHead

#-------------------------Set up du lieu cho i va sum----------------
addi $s0, $zero, 1 # i =1 
add $s2, $zero, $zero # Sum =0 
# Lenh re nhanh if else 
# Dieu kien dung la N < i -> stop 
loop_tag: 
slt $t0, $s1, $s0 
bne $t0, $zero, exit_tag 

add $s2, $s2, $s0
addi $s0, $s0, 1 
 
j loop_tag 
# ----------------------- Ket thuc chuong trinh ----------
exit_tag: 
li $v0, 4 
la $a0, string2
syscall 
li $v0, 1                      
move $a0, $s2                  
syscall 
 
li $v0, 10 
syscall