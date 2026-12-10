.data 
mips3b_string12: .asciiz "Nhap so nguyen a: a= " 
mips3b_string22: .asciiz "Nhap so nguyen b: b= "  
mips3b_string33: .asciiz "So lon hon giua a va b la: "  
mips3b_string44: .asciiz "Tong cua hai so a va b la: "  
mips3b_string55: .asciiz "Hieu cua hai so a va b la: "  
mips3b_string66: .asciiz "Tich cua hai so a va b la: "  
mips3b_string77: .asciiz "Thuong cua hai so a va b la: "  
mips3b_stringtb4: .asciiz "Chuong trinh tinh tong hieu, tich, thuong \n"  
mips3b_down: .asciiz "\n" 

.text 
_startmips3b: 
li $v0, 4 
la $a0, mips3b_stringtb4
syscall 

li $v0, 4 
la $a0, mips3b_string12
syscall

li $v0, 5 
syscall
move $s0, $v0 

li $v0, 4
la $a0, mips3b_down
syscall

li $v0, 4
la $a0, mips3b_string22
syscall

li $v0, 5
syscall
move $s1, $v0

li $v0, 4
la $a0, mips3b_down
syscall 

slt $t0, $s0, $s1
bne $t0, $zero, mips3b_in_b
j mips3b_in_a

mips3b_in_b: 
li $v0, 4 
la $a0, mips3b_string33 
syscall 

li $v0, 1 
move $a0, $s1 
syscall 

li $v0, 4 
la $a0, mips3b_down
syscall 

j mips3b_exit_taggg 

mips3b_in_a: 
li $v0, 4 
la $a0, mips3b_string33
syscall 

li $v0, 1 
move $a0, $s0 
syscall 

li $v0, 4 
la $a0, mips3b_down
syscall 

j mips3b_exit_taggg 

mips3b_exit_taggg: 
add $t0, $s0, $s1 
li $v0, 4 
la $a0, mips3b_string44
syscall 

li $v0, 1 
move $a0, $t0 
syscall 

li $v0, 4 
la $a0, mips3b_down
syscall 

sub $t0, $s0, $s1 
li $v0, 4 
la $a0, mips3b_string55 
syscall 

li $v0, 1 
move $a0, $t0 
syscall 

li $v0, 4 
la $a0, mips3b_down
syscall 

mul $t0, $s0, $s1 
li $v0, 4 
la $a0, mips3b_string66 
syscall 

li $v0, 1 
move $a0, $t0 
syscall 

li $v0, 4 
la $a0, mips3b_down 
syscall 

div $t0, $s0, $s1 
li $v0, 4 
la $a0, mips3b_string77 
syscall

li $v0, 1 
move $a0, $t0 
syscall 

li $v0, 4 
la $a0, mips3b_down
syscall 

jr $ra