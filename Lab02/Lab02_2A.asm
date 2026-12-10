.data 
string1: .asciiz "Nhap so nguyen i" 
string2: .asciiz "Nhap so nguyen j" 
string3: .asciiz "Nhap so nguyen f" 
string4: .asciiz "Nhap so nguyen g" 
string5: .asciiz "Nhap so nguyen h" 
 
string6: .asciiz "Ket qua cua chuong trinh " 
.text 
_start: 
#Nap du lieu 
# nhap i 
li $v0, 4 
la $a0, string1 
syscall 
li $v0, 5 
syscall  
move $s0, $v0 
 
#nhap j 
li $v0, 4 
la $a0, string2 
syscall 
li $v0, 5 
syscall  
move $s1, $v0 
 
#nhap f 
li $v0, 4 
la $a0, string3 
syscall 
li $v0, 5 
syscall  
move $s2, $v0 
#nhap g 
li $v0, 4 
la $a0, string4 
syscall 
li $v0, 5 
syscall  

 
move $t0, $v0 
#nhap h 
li $v0, 4 
la $a0, string5 
syscall 
li $v0, 5 
syscall  
move $t1, $v0 
# lenh re nhanh if else 
bne $s0, $s1, else_tag 
 
add $s2, $t0, $t1 
j exit 
 
else_tag: 
sub $s2, $t0, $t1 
 
exit: 
# In cau lenh ra man hinh 
li $v0, 4 
la $a0, string6 
syscall 
li $v0, 1                      
move $a0, $s2                  
syscall 
 
li $v0, 10 
syscall 