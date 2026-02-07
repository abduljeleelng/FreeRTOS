.section .vectors
vector_table:
    .word 0xabcd
    .word reset_handler          /* Reset Handler */
    .zero  400                   /* Reserved */

    .section .text
    .align 1
    .type reset_handler, %function
reset_handler:
    /* Initialize stack pointer */
    mov r1, #1
    mov r2, #2
    /* Add your initialization code here */
    add r3, r1, r2
    b . 

    @ .word  nmi_handler            /* NMI Handler */
    @ .word  hardfault_handler      /* Hard Fault Handler */
    @ .word _start                /* Reset Handler */
    @ .word NMI_Handler           /* NMI Handler */
    @ .word HardFault_Handler     /* Hard Fault Handler */
    @ .word MemManage_Handler     /* MPU Fault Handler */
    @ .word BusFault_Handler      /* Bus Fault Handler */
    @ .word UsageFault_Handler    /* Usage Fault Handler */
    @ .word 0                     /* Reserved */