.data 
mips2a_stringtb: .asciiz "Chuong trinh so sanh i va j \n"
mips2a_string1: .asciiz "Nhap i" 
mips2a_string2: .asciiz "Nhap j" 
mips2a_string3: .asciiz "Nhap f" 
mips2a_string4: .asciiz "Nhap g" 
mips2a_string5: .asciiz "Nhap h" 
mips2a_string11: .asciiz "Ket qua cua chuong trinh " 

.text 
_startmips2a: 
li $v0, 4 
la $a0, mips2a_stringtb 
syscall 

li $v0, 4 
la $a0, mips2a_string1 
syscall 

li $v0, 5 
syscall  
move $s0, $v0 

li $v0, 4 
la $a0, mips2a_string2 
syscall 

li $v0, 5 
syscall  
move $s1, $v0 

li $v0, 4 
la $a0, mips2a_string3 
syscall 

li $v0, 5 
syscall  
move $s2, $v0 

li $v0, 4 
la $a0, mips2a_string4 
syscall 

li $v0, 5 
syscall  
move $t0, $v0 

li $v0, 4 
la $a0, mips2a_string5 
syscall 

li $v0, 5 
syscall  
move $t1, $v0 

bne $s0, $s1, mips2a_else_tag 

add $s2, $t0, $t1 
j mips2a_exit 

mips2a_else_tag: 
sub $s2, $t0, $t1 

mips2a_exit: 
li $v0, 4 
la $a0, mips2a_string11
syscall 

li $v0, 1 
move $a0, $s2 
syscall 

jr $ra