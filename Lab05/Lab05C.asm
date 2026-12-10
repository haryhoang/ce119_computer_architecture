.data

msg1: .asciiz "Nhap i: "
msg2: .asciiz "Nhap j: "
msg4: .asciiz "Nhap g: "
msg5: .asciiz "Nhap h: "

rst1: .asciiz "Ket qua f = g + h: "
rst2: .asciiz "Ket qua f = g - h: "
tab: .asciiz "\n"

.text
# nap gia tri:
jal nhapgiatri
j if

exit_tag:
li $v0, 10
syscall



#-------------------------------function: nhapgiatri-----------------------
nhapgiatri:
li $v0, 4
la $a0, msg1
syscall
li $v0, 5
syscall
move $s3, $v0

li $v0, 4
la $a0, msg2
syscall
li $v0, 5
syscall
move $s4, $v0


li $v0, 4
la $a0, msg4
syscall
li $v0, 5
syscall
move $s1, $v0

li $v0, 4
la $a0, msg5
syscall
li $v0, 5
syscall
move $s2, $v0
jr $ra
#-----------------------------function: if -----------------------------------

if:
bne $s3, $s4, else_tag

add $s0, $s1, $s2

li $v0, 4
la $a0, rst1
syscall
li $v0, 1
move $a0, $s0
syscall
j exit_tag

else_tag:
sub $s0, $s1, $s2

li $v0, 4
la $a0, rst2
syscall
li $v0, 1
move $a0, $s0
syscall
j exit_tag

