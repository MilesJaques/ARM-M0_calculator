//********************************************************************************************
//       Functionality for the calculator and keypad.
//  
//
//       Author: Miles Jaques
//       Note: Pressing enter with nothing will hardfault. Entering an operator with no operands will also hardfault.
//
//       Version 2.0      Feb. 1, 2024
//
//********************************************************************************************
    .include "STM32L4_constants_proj1.s"


    .syntax unified
	.cpu cortex-m4
	.fpu softvfp
	.thumb

         //PRESERVE8

//******************************************************************************************
//
//       Imported functions from C  "Print_Functions.c"
//
//*******************************************************************************************
       .global LPUART_Print_Char				// void LPUART_Print_Char(uint8_t char_in)
       .global LPUART_Print_Number			// void LPUART_Print_Number(int32_t number_in)
       .global LPUART_Print_Stack_ptr		// void LPUART_Print_Stack_ptr(int32_t *BOS, int32_t *TOS)
       .global LPUART_Print_Stack_index		// void LPUART_Print_Stack_index(int32_t *TOS, uint8_t num_values)



		//AREA Variables, DATA, READWRITE
		.section myvariables,"aw"
VALUE:	.byte 0								// An 8-bit variable initialized to 0
        //AREA Assembly_Constants, CODE, READONLY
        .section myconstants,"aS"
		.align

HELLO:   .asciz "Hello World!\n\r"

.data
calc_stack: .space 64

        //AREA IO_function, CODE, READONLY
        .section .text

        .align
		.global ASSEMBLY_LOOP

assembly_loop:  //PROC
      // Initialization Area
      ldr r11, =calc_stack
      mov r10, #0 // digit counter for calculator
      mov r0, 0
      mov r1, r0
      str r0, [r1, r0]
      push {lr}

      //Initialize GPIO Clocks
      ldr r0,=RCC_BASE
      ldr r1,[r0,#RCC_AHB2ENR]
      orr r1,r1,#(1<<0)	//GPIOA
      orr r1,r1,#(1<<1)	//GPIOB
      orr r1,r1,#(1<<2)	//GPIOC
      orr r1,r1,#(1<<3)	//GPIOD
      orr r1,r1,#(1<<4)	//GPIOE
      orr r1,r1,#(1<<5)	//GPIOF
      str r1,[r0,#RCC_AHB2ENR]

      //Functionality 1: initializing GPIO pins
	  ldr r0,=GPIOC_BASE
	  ldr r1,=(1<<7)
	  mov r2,#0
	  bl gpio_output_init
	  ldr r0,=GPIOB_BASE
	  ldr r1,=(1<<7)
	  mov r2,#0
	  bl gpio_output_init
	  ldr r0,=GPIOB_BASE
	  ldr r1,=(1<<14)
	  mov r2,#0
	  bl gpio_output_init

	  //Functionality 2: control outputs
	  ldr r0,=GPIOC_BASE
	  ldr r1,=(1<<7)
	  mov r2,#1
	  bl gpio_output
	  ldr r0,=GPIOB_BASE
	  ldr r1,=(1<<7)
	  mov r2,#1
	  bl gpio_output
	  ldr r0,=GPIOB_BASE
	  ldr r1,=(1<<14)
	  mov r2,#1
	  bl gpio_output

	  ldr r0,=GPIOC_BASE
	  ldr r1,=(1<<7)
	  mov r2,#0
	  bl gpio_output
	  ldr r0,=GPIOB_BASE
	  ldr r1,=(1<<7)
	  mov r2,#0
	  bl gpio_output
	  ldr r0,=GPIOB_BASE
	  ldr r1,=(1<<14)
	  mov r2,#0
	  bl gpio_output

	  //Functionality 4
	  ldr r0,=GPIOC_BASE
	  ldr r1,=(1<<13)
	  mov r2,#0	//no pull-ip resistor needed
	  bl gpio_input_init

      pop {pc}


        .align
		.global LED_COUNTER

LED_COUNTER:
	  mov r10,#7	//initialize counter
READ_SWITCH:
	  ldr r0,=GPIOC_BASE
	  ldr r1,=(1<<13)
	  mov r2,#1
	  mov r3,#100
	  bl check_switch
	  cmp r0,#1
	  bne READ_SWITCH
WAIT_SWITCH_RELEASE:
	  ldr r0,=GPIOC_BASE
	  bl check_switch
	  cmp r0,#0
	  bne WAIT_SWITCH_RELEASE

	  cmp r10,#7
	  ite eq
	  moveq r10,#0
	  addne r10,#1

	  and r8,r10,#1
	  cmp r8,#1
	  ite eq
	  moveq r2,#1
	  movne r2,#0
	  ldr r0,=GPIOC_BASE
	  ldr r1,=(1<<7)
	  bl gpio_output

	  and r8,r10,#2
	  cmp r8,#2
	  ite eq
	  moveq r2,#1
	  movne r2,#0
	  ldr r0,=GPIOB_BASE
	  ldr r1,=(1<<7)
	  bl gpio_output

	  and r8,r10,#4
	  cmp r8,#4
	  ite eq
	  moveq r2,#1
	  movne r2,#0
	  ldr r0,=GPIOB_BASE
	  ldr r1,=(1<<14)
	  bl gpio_output

	  b READ_SWITCH


gpio_output_init:
	  push {r4,r5,lr}
      ldr r4,[r0,#GPIO_MODER]
      mov r5,r1
      mul r5,r5,r1
      orr r5,r5,r5,lsl#1
      mvn r5,r5
	  and r4,r4,r5
      mov r5,r1
      mul r5,r5,r1
	  orr r4,r5
	  str r4,[r0,#GPIO_MODER]
	  ldr r4,[r0,#GPIO_OTYPER]
	  tst r2,#1
	  ite eq
	  biceq r4,r4,r1
	  orrne r4,r4,r1
	  str r4,[r0,#GPIO_OTYPER]
	  ldr r4,[r0,#GPIO_PUPDR]
      mov r5,r1
      mul r5,r5,r1
      orr r5,r5,r5,lsl#1
      mvn r5,r5
	  and r4,r4,r5
	  str r4,[r0,#GPIO_PUPDR]
	  pop {r4,r5,lr}
	  bx lr


gpio_output:
	  push {r4,lr}
	  ldr r4,[r0,#GPIO_ODR]
	  tst r2,#1
	  ite ne
	  orrne	r4,r4,r1
	  biceq r4,r4,r1
	  str r4,[r0,#GPIO_ODR]
	  pop {r4,lr}
	  bx lr


delay_1ms:
	  push {r4,r5,lr}
	  mov r5,r0
LOOP_DMS:
	  mov r4,#1307
REPEAT_DMS:
	  subs r4,r4,#1
	  bne REPEAT_DMS
	  subs r5,r5,#1
	  bne LOOP_DMS
	  pop {r4,r5,lr}
	  bx lr


gpio_input_init:
	  push {r4,r5,lr}
	  ldr r4,[r0,#GPIO_MODER]
	  mov r5,r1
	  mul r5,r5,r1
	  orr r5,r5,r5,lsl#1
	  mvn r5,r5
	  and r4,r4,r5
	  str r4,[r0,#GPIO_MODER]
	  ldr r4,[r0,#GPIO_PUPDR]
	  mov r5,r1
	  mul r5,r5,r1
	  orr r5,r5,r5,lsl#1
	  mvn r5,r5
	  and r4,r4,r5
	  mov r5,r1
	  mul r5,r5,r1
	  tst r2,#1
	  ite ne
	  orrne r4,r4,r5
	  nop
	  str r4,[r0,#GPIO_PUPDR]
	  pop {r4,r5,lr}
	  bx lr


check_switch:
	  push {r4,r5,lr}
	  mov r5,r0
	  ldr r4,[r5,#GPIO_IDR]
	  and r4,r4,r1
	  cmp r4,#0
	  beq NOT_PRESSED
	  mov r0,r3
	  bl delay_1ms
	  ldr r4,[r5,#GPIO_IDR]
	  and r4,r4,r1
	  cmp r4,#0
	  beq NOT_PRESSED
	  mov r0,#1
	  pop {r4,r5,lr}
	  bx lr
NOT_PRESSED:
	  mov r0,#0
	  pop {r4,r5,lr}
	  bx lr


      .global CALCULATOR

calculator: // PROC
      push {r4,r5,lr}
      cmp r0,#14
      beq process_number
      cmp r0,#10
      bge process_operator

      str r0,[r11],#4
      mov r6,#0
      add r10,r10,#1
      b exit_calculator

process_number:
      mov r7,r10
      sub r11,r11,r10,lsl#2
      mov r0,#0

_process_number:
      ldr r5,[r11]
      add r0,r0,r5
      subs r10,r10,#1
      mov r6,#10
      it ne
      mulne r0,r0,r6
      add r11,r11,#4
      bne _process_number

      str r0,[r11],#4
      bl LPUART_Print_Number
      b exit_calculator

process_operator:
      bl PRINT_VALUE
      ldr r1,[r11,#-4]
      add r7,r7,#2
      lsl r7,r7,#2
      rsb r7,r7,#0
	  ldr r2,[r11,r7]

	  cmp r0,#10
	  beq addition
	  cmp r0,#11
	  beq subtraction
	  cmp r0,#12
	  beq multiplication
	  cmp r0,#13
	  beq division

division:
	  sdiv r2,r2,r1
	  b process_operator_end
multiplication:
	  mul r2,r2,r1
	  b process_operator_end
subtraction:
	  sub r2,r2,r1
	  b process_operator_end
addition:
	  add r2,r1,r2

process_operator_end:
	  mov r0,r2
	  ldr r11,=calc_stack
	  str r0,[r11],#4
	  bl LPUART_Print_Number

exit_calculator:
      pop {r4,r5,pc}


ENDLESS:
      b ENDLESS

      .align
	  .end
