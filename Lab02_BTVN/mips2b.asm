.data 
mips2b_string7: .asciiz "Nhap N (N la so nguyen duong va lon hon 1)" 
mips2b_string6: .asciiz "Ket qua Sum sau khi chay chuong trinh " 
mips2b_stringtb2: .asciiz "Chuong trinh tang Sum" 

.text 
_startmips2b: 
li $v0, 4 
la $a0, mips2b_stringtb2
syscall 

li $v0, 4 
la $a0, mips2b_string7 
syscall 

li $v0, 5 
syscall  
move $s1, $v0 

addi $s0, $zero, 1 
add $s2, $zero, $zero 

mips2b_loop_tag: 
slt $t0, $s1, $s0 
bne $t0, $zero, mips2b_exit_tag 
add $s2, $s2, $s0 
addi $s0, $s0, 1 
j mips2b_loop_tag 

mips2b_exit_tag: 
li $v0, 4 
la $a0, mips2b_string6 
syscall 

li $v0, 1 
move $a0, $s2 
syscall 

jr $ra