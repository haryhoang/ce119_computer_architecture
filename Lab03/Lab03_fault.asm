.data
array1: .word 5, 6, 7, 8, 1, 2, 3, 9, 10, 4
size1: .word 10
array2: .byte 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16
size2: .word 16
array3: .space 8
size3: .word 8 #luu tru 8 phan tu kieu byte

noti1: .asciiz "Mang array 1"
line: .asciiz "\n"
tab: .asciiz " "
noti2: .asciiz "Mang array 2"

noti3: .asciiz "Nhap mang (1, 2, 3) (Nhan 0 de thoat) vaf chi so phan tu."
noti4: .asciiz "Nhap chi so"
.text
__main:
li $v0, 4
la $a0, noti1
syscall 
li $v0, 4
la $a0, line
syscall 
#-----------------------------
addi $t1, $zero, 0 # int i =0
lw $s1, size1
la $s0, array1 # base array1 -> $s0
loop1:
slt $t2, $t1, $s1
beq $t2, $zero, break_loop1 #break condition

sll $t3, $t1, 2 
add $t3, $s0, $t3 
lw $t4, 0($t3) #t4 = array1[i]

li $v0, 1
move $a0, $t4 # In array[i]
syscall 

li $v0, 4
la $a0, tab
syscall 

addi $t1, $t1, 1
j loop1

break_loop1: #Dieu kien thoat
# Nhay tiep xuong in mang array2

li $v0, 4
la $a0, line
syscall

# --------------- In ra mang array2-----------------------------------
li $v0, 4
la $a0, noti2
syscall 
li $v0, 4
la $a0, line
syscall 
#-----------------------------
la $s0, array2 #s0 -> array2
lw $s2, size2 # s2 -> size 2
addi $t0, $zero, 0 # i->t0
loop2:
slt $t1, $t0, $s2 
beq $t1, $zero, break_loop2

#In ra phan tu array2[i]
add $t2, $t0, $s0 # t2 -> array2 + i
lb $t3, 0($t2) #Load value from Mem[array2 + i]

li $v0, 1
move $a0, $t3 #In ra array2[i]
syscall 

li $v0, 4
la $a0, tab
syscall

addi $t0, $t0, 1 # i+=1
j loop2

break_loop2: #Dieu kien thoat
# ------------------- Chuong trinh 2----------------------:---------------


#load gia tri
la $s0, array3 #base array3 = s0
la $s1, array2
lw $s3, size3
lw $s4, size2

addi $s2, $zero, 0 #s1 -> i = 0
_loop3: #loop
slt $t8, $s2, $s3 
beq $t8, $zero, break_loop3

#load gia tri array2
add $t0, $s2, $s1
lb $t1, 0($t0) #t1 = array2[i]

addi $t2, $s4, -1
sub $t2, $t2, $s2 
add $t2, $t2, $s1
lb $t3, 0($t2) #t3 = array2[size2 -1 - i]

add $t1, $t1, $t3
#load array3[i]
add $t4, $s0, $s2
sb $t1, 0($t4)

#tang i
addi $s2, $s2, 1
j _loop3

break_loop3:


#---------------------------Chuong trinh 03 --------------------------------
# Nhap mang muon in
la $s0, array3 #base array3 = s0
la $s1, array2
la $s2, array1

lw $s3, size3
lw $s4, size2
lw $s5, size1

loop4:
li $v0, 4
la $a0, noti3
syscall 
 
li $v0, 5
syscall
move $s4, $a0

li $v0, 4
la $a0, line
syscall 

li $v0, 4
la $a0, noti4
syscall 
 
li $v0, 5
syscall
move $s6, $a0 # i- > s6

beq $t0, 1, in_mang1
beq $t0, 2, in_mang2
beq $t0, 3, in_mang3
beq = $t0, 4, exitmang


j loop4

in_mang1:
sll $t0, $s6, 2
add $t0, $t0, $s2
lw $t1, 0($t0)

li $v0, 1
move $a0, $t1
syscall

j loop4

in_mang2:
add $t0, $s6, $s1
lb $t1, 0($t0)

li $v0, 1
move $a0, $t1
syscall

j loop4

in_mang3:
add $t0, $s6, $s1
lb $t1, 0($t0) #t1 = array2[i]

addi $t2, $s4, -1
sub $t2, $t2, $s6 
add $t2, $t2, $s1
lb $t3, 0($t2) #t3 = array2[size2 -1 - i]

add $t1, $t1, $t3

li $v0, 1
move $a0, $t1
syscall

j loop4

exitmang:
li $v0, 10
syscall


  




 
