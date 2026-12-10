.data 
mips3a_string8: .asciiz "Nhap mot ky tu (1. So, 2. Chu cai thuong, 3. Chu in hoa) " 
mips3a_string9: .asciiz "Ket qua thuc thi chuong trinh "  
mips3a_stringerror: .asciiz "invalid type" 
mips3a_kytutruoc: .asciiz "Ky tu truoc: " 
mips3a_kytusau: .asciiz "Ky tu sau: "  
mips3a_stringtb3: .asciiz "Chuong trinh Kiem tra ky tu \n"
mips3a_downline: .asciiz "\n" 

.text 
_startmips3a: 
li $v0, 4 
la $a0, mips3a_stringtb3
syscall 

li $v0, 4 
la $a0, mips3a_string8 
syscall 

li $v0, 12 
syscall  
move $s0, $v0 

li $v0, 4 
la $a0, mips3a_downline 
syscall 

mips3a_check_thuong: 
slti $t0, $s0, 123 
beq $t0, $zero, mips3a_error_tag 
slti $t0, $s0, 97 
bne $t0, $zero, mips3a_check_hoa 
j mips3a_good_tag 

mips3a_check_hoa: 
slti $t0, $s0, 91 
beq $t0, $zero, mips3a_check_so 
slti $t0, $s0, 65 
bne $t0, $zero, mips3a_check_so 
j mips3a_good_tag  

mips3a_check_so: 
slti $t0, $s0, 58 
beq $t0, $zero, mips3a_error_tag 
slti $t0, $s0, 48 
bne $t0, $zero, mips3a_error_tag 
j mips3a_good_tag 

mips3a_good_tag: 
li $v0, 4 
la $a0, mips3a_kytutruoc 
syscall 

addi $t0, $s0, -1 
li $v0, 11                      
move $a0, $t0                  
syscall 

li $v0, 4 
la $a0, mips3a_downline 
syscall 

li $v0, 4 
la $a0, mips3a_kytusau 
syscall 

addi $t1, $s0, 1 
li $v0, 11                      
move $a0, $t1                  
syscall 

li $v0, 4 
la $a0, mips3a_downline 
syscall 

j mips3a_exit_tagg 

mips3a_error_tag: 
li $v0, 4 
la $a0, mips3a_stringerror 
syscall 

j mips3a_exit_tagg 

mips3a_exit_tagg: 
jr $ra