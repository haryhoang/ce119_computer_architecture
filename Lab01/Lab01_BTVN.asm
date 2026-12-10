#Bai 3.d:
.data


.text
_start:
li $v0, 5
syscall 
move $t1, $v0

li $v0, 5
syscall 
move $t2, $v0

#tinh tong $t2 += $t1
add $t2, $t1, $t2

li $v0, 1
move $a0, $t2
syscall

li $v0, 10
syscall
