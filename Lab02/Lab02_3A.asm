.data 
string1: .asciiz "Nhap mot ky tu (1. So, 2. Chu cai thuong, 3. Chu in hoa) "
string2: .asciiz "Ket qua thuc thi chuong trinh "  
stringerror: .asciiz "invalid type" 
kytutruoc: .asciiz "Ky tu truoc: " 
kytusau: .asciiz "Ky tu sau: "  
 
downline: .asciiz "\n" 
.text 
_start: 
# ---------------------------- Nhap du lieu  ----------------------- 
# nhap N 
li $v0, 4 
la $a0, string1 

syscall 
li $v0, 12 # Nhap mot ky tu vao chuong trinh 
syscall  

move $s0, $v0 
li $v0, 4 
la $a0, downline 
syscall 
 
# ------------------------ Main Program ------------------------------ 
#Kiem tra co phai chu thuong hay khong (thong qua ASCII 97-122) 
check_thuong: 
slti $t0, $s0, 123 
beq $t0, $zero, error_tag 
slti $t0, $s0, 97 
bne $t0, $zero, check_hoa 
j good_tag 
 
check_hoa: # size 65 - 90
slti $t0, $s0, 91  
beq $t0, $zero, error_tag 
slti $t0, $s0, 65 
bne $t0, $zero, check_so 
j good_tag  
 
check_so: # size 48 - 57
slti $t0, $s0, 58 
beq $t0, $zero, error_tag 
slti $t0, $s0, 48 
bne $t0, $zero, error_tag 
j good_tag 
 
good_tag: 
li $v0, 4 # In ky tu lien truoc 
la $a0, kytutruoc 

addi $t0, $s0, -1 
li $v0, 11                      
move $a0, $t0                 
syscall 
li $v0, 4 
la $a0, downline 
syscall 
 
 
li $v0, 4 # In ky tu lien sau 
la $a0, kytusau 
syscall 
addi $t1, $s0, 1 
li $v0, 11                      
move $a0, $t1                 
syscall 
li $v0, 4 
la $a0, downline 
syscall 
j exit_tag 
 
error_tag: 
li $v0, 4 #in ra man hinh thong bao 
la $a0, stringerror 
syscall 
j exit_tag 
 
exit_tag: 
li $v0, 10 
syscall 
