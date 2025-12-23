/*
 * Print_Functions.c
 *
 *  Created on: Feb 13, 2025
 *      Author: youngerr
 */
/* Includes ------------------------------------------------------------------*/
#include "main.h"
#include <stdio.h>
#include <string.h>


/* ------------------------------------------------------------------------------
   Declares the Low Power UART handle as an extern to import from main.c
   This allows it to be used with the LPUART Print Functions in this source code
   ------------------------------------------------------------------------------*/
extern UART_HandleTypeDef hlpuart1;

/* Functions --------------------------------------------------------------------*/

/* ------------------------------------------------------------------------------
   void LPUART_Print_Char(uint8_t char_in)
   Input: An 8-bit ASCII character in R0
	 Returns: Nothing
	 Uses the manufacturer supplied blocking function HAL_UART_Transmit to print
	 a single character that was placed in the print buffer.
   ------------------------------------------------------------------------------*/

void LPUART_Print_Char(uint8_t char_in)
{
	uint8_t print_buffer[1];

	print_buffer[0]=char_in;
	HAL_UART_Transmit(&hlpuart1,print_buffer,1,10);
}

/* ------------------------------------------------------------------------------
   void LPUART_Print_Number(int32_t number_in)
   Input: A 32-bit signed value in R0
	 Returns: Nothing
   Uses the standard I/O function sprintf to place a signed 32-bit value into a
   print buffer.  The string length function (string.h) is used to determine the
   length of the string in the print buffer which is required for the manufacturer
   supplied blocking function HAL_UART_Transmit.  This function will loop until
   the entire string is printed or a timeout (100ms) occurs.
   ------------------------------------------------------------------------------*/

void LPUART_Print_Number(int32_t number_in)
{
	uint8_t print_buffer[15];

	sprintf((char *)print_buffer,"%d\n\r",(int)number_in);
	HAL_UART_Transmit(&hlpuart1,print_buffer,strlen((char *)print_buffer),100);
}

/* ------------------------------------------------------------------------------
   void LPUART_Print_Stack_ptr(int32_t *BOS, int32_t *TOS)
   Inputs: A pointer to 32-bit signed values in R0 (Bottom of Stack) and R1 (Top of Stack)
	 Returns: Nothing
   This function expects the TOS to be pointing at the top value in the stack and
   the BOS value to be pointing below the bottommost value on the stack (Full Stack).
   This comes from no modification of TOS to read the first value and stopping when
   TOS==BOS.  It also expects the stack to grow towards higher memory locations
   (Ascending Stack).  This comes from subtracting 1 each time a stack value is printed.
   This function can be modifed to handle an empty stack or a descending stack.

   The %10.10d formatting of the printed values forces all the values to have 10 digits
   to keep them aligned with leading 0's.  Use %10d for alignment without leading 0's.
   ------------------------------------------------------------------------------*/

void LPUART_Print_Stack_ptr(int32_t *BOS, int32_t *TOS)
{
	int32_t value;
	uint8_t print_buffer[15];

	while(BOS<TOS)
	{
		 value=*(TOS);
	   sprintf((char *)print_buffer,"%10.10d\n\r",(int)value);
	   HAL_UART_Transmit(&hlpuart1,print_buffer,strlen((char *)print_buffer),100);
		 TOS-=1;
	}
}

/* ------------------------------------------------------------------------------
   void LPUART_Print_Stack_index(int32_t *TOS, uint8_t num_values)
   Inputs: A pointer to 32-bit signed values in R0 (Top of Stack) and R1 (number of stack valuea)
	 Returns: Nothing
   This function prints the indicated number of values on the stack, therefore it would
   require the programmer to keep track of how many values are on the stack.  This
   function expects the TOS to be pointing at the top value in the stack (Full Stack).
   This comes from no modification of TOS to read the first value.  It also expects the
   stack to grow towards higher memory locations (Ascending Stack).  This comes from
   subtracting 1 each time a stack value is printed.  This function can be modifed to
   handle an empty stack or a descending stack.

   The %10.10d formatting of the printed values forces all the values to have 10 digits
   to keep them aligned with leading 0's.  Use %10d for alignment without leading 0's.
   ------------------------------------------------------------------------------*/

void LPUART_Print_Stack_index(int32_t *TOS, uint8_t num_values)
{
	int32_t value;
	uint8_t index;
	uint8_t print_buffer[15];

	for(index=0;index<num_values;index++)
	{
		 value=*(TOS);
	   sprintf((char *)print_buffer,"%10.10d\n\r",(int)value);
	   HAL_UART_Transmit(&hlpuart1,print_buffer,strlen((char *)print_buffer),100);
		 TOS-=1;
	}
}

