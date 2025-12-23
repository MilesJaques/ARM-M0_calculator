/*
 * STM32L4_constants_proj1.s
 *
 *  Created on: Feb 14, 2025
 *      Author: youngerr
 */

 // General Purpose I/O
      .equ GPIO_MODER,    0x00      // GPIO port mode register,               Address offset: 0x00
      .equ  GPIO_OTYPER,  0x04      // GPIO port output type register,        Address offset: 0x04
      .equ  GPIO_OSPEEDR, 0x08      // GPIO port output speed register,       Address offset: 0x08
      .equ GPIO_PUPDR,    0x0C      // GPIO port pull-up/pull-down register,  Address offset: 0x0C
      .equ GPIO_IDR,      0x10      // GPIO port input data register,         Address offset: 0x10
      .equ GPIO_ODR,      0x14      // GPIO port output data register,        Address offset: 0x14
      .equ GPIO_BSRR,     0x18      // GPIO port bit set/reset  register,     Address offset: 0x18
      .equ GPIO_LCKR,     0x1C      // GPIO port configuration lock register, Address offset: 0x1C
      .equ GPIO_AFRL,     0x20      // GPIO alternate function registers,     Address offset: 0x20-0x24
      .equ GPIO_AFRH,     0x24      // GPIO alternate function registers,     Address offset: 0x20-0x24
      .equ GPIO_BRR,      0x28      // GPIO Bit Reset register,               Address offset: 0x28
      .equ GPIO_ASCR,     0x2C      // GPIO analog switch control register,   Address offset: 0x2C


// Reset and Clock Control
      .equ RCC_CR,        0x00  // RCC clock control register,                                              Address offset: 0x00
      .equ RCC_ICSCR,     0x04  // RCC Internal Clock Sources Calibration Register,                         Address offset: 0x04
      .equ RCC_CFGR,      0x08  // RCC clock configuration register,                                        Address offset: 0x08
      .equ RCC_PLLCFGR,   0x0C  // RCC System PLL configuration register,                                   Address offset: 0x0C
      .equ RCC_PLLSAI1CFGR, 0x10  // RCC PLL SAI1 Configuration Register,                                     Address offset: 0x10
      .equ RCC_PLLSAI2CFGR, 0x14  // RCC PLL SAI2 Configuration Register,                                     Address offset: 0x14
      .equ RCC_CIER,      0x18  // RCC Clock Interrupt Enable Register,                                     Address offset: 0x18
      .equ RCC_CIFR,      0x1C  // RCC Clock Interrupt Flag Register,                                       Address offset: 0x1C
      .equ RCC_CICR,      0x20  // RCC Clock Interrupt Clear Register,                                      Address offset: 0x20
      .equ RCC_RESERVED0, 0x24  // Reserved,                                                                Address offset: 0x24
      .equ RCC_AHB1RSTR,  0x28  // RCC AHB1 peripheral reset register,                                      Address offset: 0x28
      .equ RCC_AHB2RSTR,  0x2C  // RCC AHB2 peripheral reset register,                                      Address offset: 0x2C
      .equ RCC_AHB3RSTR,  0x30  // RCC AHB3 peripheral reset register,                                      Address offset: 0x30
      .equ RCC_RESERVED1, 0x34  // Reserved,                                                                Address offset: 0x34
      .equ RCC_APB1RSTR1, 0x38  // RCC APB1 macrocells resets Low Word,                                     Address offset: 0x38
      .equ RCC_APB1RSTR2, 0x3C  // RCC APB1 macrocells resets High Word,                                    Address offset: 0x3C
      .equ RCC_APB2RSTR,  0x40  // RCC APB2 macrocells resets,                                              Address offset: 0x40
      .equ RCC_RESERVED2, 0x44  // Reserved,                                                                Address offset: 0x44
      .equ RCC_AHB1ENR,   0x48  // RCC AHB1 peripheral clock enable register,                               Address offset: 0x48
      .equ RCC_AHB2ENR,   0x4C  // RCC AHB2 peripheral clock enable register,                               Address offset: 0x4C
      .equ RCC_AHB3ENR,   0x50  // RCC AHB3 peripheral clock enable register,                               Address offset: 0x50
      .equ RCC_RESERVED3, 0x54  // Reserved,                                                                Address offset: 0x54
      .equ RCC_APB1ENR1,  0x58  // RCC APB1 macrocells clock enables Low Word,                              Address offset: 0x58
      .equ RCC_APB1ENR2,  0x5C  // RCC APB1 macrocells clock enables High Word,                             Address offset: 0x5C
      .equ RCC_APB2ENR,   0x60  // RCC APB2 macrocells clock enabled,                                       Address offset: 0x60
      .equ RCC_RESERVED4, 0x64  // Reserved,                                                                Address offset: 0x64
      .equ RCC_AHB1SMENR, 0x60  // RCC AHB1 macrocells clocks enables in sleep mode,                        Address offset: 0x60
      .equ RCC_AHB2SMENR, 0x64  // RCC AHB2 macrocells clock enables in sleep mode,                         Address offset: 0x64
      .equ RCC_AHB3SMENR, 0x70  // RCC AHB3 macrocells clock enables in sleep mode,                         Address offset: 0x70
      .equ RCC_RESERVED5, 0x74  // Reserved,                                                                Address offset: 0x74
      .equ RCC_APB1SMENR1, 0x78  // RCC APB1 macrocells clock enables in sleep mode Low Word,                Address offset: 0x78
      .equ RCC_APB1SMENR2, 0x7C  // RCC APB1 macrocells clock enables in sleep mode High Word,               Address offset: 0x7C
      .equ RCC_APB2SMENR, 0x80  // RCC APB2 macrocells clock enabled in sleep mode,                         Address offset: 0x80
      .equ RCC_RESERVED6, 0x84  // Reserved,                                                                Address offset: 0x84
      .equ RCC_CCIPR,     0x88  // RCC IPs Clocks Configuration Register,                                   Address offset: 0x88
      .equ RCC_RESERVED7, 0x8C  // Reserved,                                                                Address offset: 0x8C
      .equ RCC_BDCR,      0x90  // RCC Vswitch Backup Domain Control Register,                              Address offset: 0x90
      .equ RCC_CSR,       0x94  // RCC clock control & status register,                                     Address offset: 0x94
      .equ RCC_CRRCR,     0x98  // RCC clock control & status register,                                     Address offset: 0x94
      .equ RCC_CCIPR2,    0x9C  // RCC clock control & status register,                                     Address offset: 0x94

      .equ RCC_DLYCFGR,   0xA4  // RCC clock control & status register,                                     Address offset: 0x94

     // TIM
      .equ TIM_CR1,       0x00     // TIM control register 1,                   Address offset: 0x00
      .equ TIM_CR2,       0x04     // TIM control register 2,                   Address offset: 0x04
      .equ TIM_SMCR,      0x08     // TIM slave mode control register,          Address offset: 0x08
      .equ TIM_DIER,      0x0C     // TIM DMA/interrupt enable register,        Address offset: 0x0C
      .equ TIM_SR,        0x10     // TIM status register,                      Address offset: 0x10
      .equ TIM_EGR,       0x14     // TIM event generation register,            Address offset: 0x14
      .equ TIM_CCMR1,     0x18     // TIM capture/compare mode register 1,      Address offset: 0x18
      .equ TIM_CCMR2,     0x1C     // TIM capture/compare mode register 2,      Address offset: 0x1C
      .equ TIM_CCER,      0x20     // TIM capture/compare enable register,      Address offset: 0x20
      .equ TIM_CNT,       0x24     // TIM counter register,                     Address offset: 0x24
      .equ TIM_PSC,       0x28     // TIM prescaler,                            Address offset: 0x28
      .equ TIM_ARR,       0x2C     // TIM auto-reload register,                 Address offset: 0x2C
      .equ TIM_RCR,       0x30     // TIM repetition counter register,          Address offset: 0x30
      .equ TIM_CCR1,      0x34     // TIM capture/compare register 1,           Address offset: 0x34
      .equ TIM_CCR2,      0x38     // TIM capture/compare register 2,           Address offset: 0x38
      .equ TIM_CCR3,      0x3C     // TIM capture/compare register 3,           Address offset: 0x3C
      .equ TIM_CCR4,      0x40     // TIM capture/compare register 4,           Address offset: 0x40
      .equ TIM_BDTR,      0x44     // TIM break and dead-time register,         Address offset: 0x44
      .equ TIM_DCR,       0x48     // TIM DMA control register,                 Address offset: 0x48
      .equ TIM_DMAR,      0x4C     // TIM DMA address for full transfer,        Address offset: 0x4C
      .equ TIM_OR1,       0x50     // TIM option register 1,                    Address offset: 0x50
      .equ TIM_CCMR3,     0x54     // TIM capture/compare mode register 3,      Address offset: 0x54
      .equ TIM_CCR5,      0x58     // TIM capture/compare register5,            Address offset: 0x58
      .equ TIM_CCR6,      0x5C     // TIM capture/compare register6,            Address offset: 0x5C
      .equ TIM_OR2,       0x60     // TIM option register 2,                    Address offset: 0x60
      .equ TIM_OR3,       0x64     // TIM option register 3,                    Address offset: 0x64


// Peripheral_memory_map
    .equ FLASH_BASE, (0x08000000) // FLASH(up to 1 MB) base address
     .equ FLASH_END, (0x081FFFFF)  // FLASH END address
 .equ FLASH_BANK1_END, (0x080FFFFF) //FLASH END address of bank1
 .equ FLASH_BANK2_END, (0x081FFFFF) //FLASH END address of bank2
    .equ SRAM1_BASE, (0x20000000) // SRAM1(96 KB) base address
    .equ SRAM2_BASE, (0x10000000) // SRAM2(64 KB) base address
    .equ SRAM3_BASE, (0x20040000) // SRAM3(384 KB) base address
   .equ PERIPH_BASE, (0x40000000) // Peripheral base address
      .equ FMC_BASE, (0x60000000) // FMC base address
    .equ FMC_R_BASE, (0xA0000000) // FMC  control registers base address
 .equ SRAM1_BB_BASE, (0x22000000) // SRAM1(96 KB) base address in the bit-band region
        .equ PERIPH_BB_BASE, (0x42000000) // Peripheral base address in the bit-band region
 .equ SRAM2_BB_BASE, (0x12000000) // SRAM2(32 KB) base address in the bit-band region

// Legacy defines
     .equ SRAM_BASE, SRAM1_BASE
  .equ SRAM_BB_BASE, SRAM1_BB_BASE

 .equ SRAM1_SIZE_MAX, (0x00030000) // maximum SRAM1 size (up to 192 KBytes)
     .equ SRAM2_SIZE, (0x00010000) // SRAM2 size (64 KBytes)
     .equ SRAM3_SIZE, (0x00060000) // SRAM3 size (384 KBytes)

// Peripheral memory map
       .equ APB1PERIPH_BASE, PERIPH_BASE
       .equ APB2PERIPH_BASE, (PERIPH_BASE + 0x00010000)
       .equ AHB1PERIPH_BASE, (PERIPH_BASE + 0x00020000)
       .equ AHB2PERIPH_BASE, (PERIPH_BASE + 0x08000000)

     .equ FMC_BANK1, FMC_BASE
   .equ FMC_BANK1_1, FMC_BANK1
   .equ FMC_BANK1_2, (FMC_BANK1 + 0x04000000)
   .equ FMC_BANK1_3, (FMC_BANK1 + 0x08000000)
   .equ FMC_BANK1_4, (FMC_BANK1 + 0x0C000000)
     .equ FMC_BANK3, (FMC_BASE  + 0x20000000)

// APB1 peripherals
     .equ TIM2_BASE, (APB1PERIPH_BASE + 0x0000)
     .equ TIM3_BASE, (APB1PERIPH_BASE + 0x0400)
     .equ TIM4_BASE, (APB1PERIPH_BASE + 0x0800)
     .equ TIM5_BASE, (APB1PERIPH_BASE + 0x0C00)
     .equ TIM6_BASE, (APB1PERIPH_BASE + 0x1000)
     .equ TIM7_BASE, (APB1PERIPH_BASE + 0x1400)
      .equ RTC_BASE, (APB1PERIPH_BASE + 0x2800)
     .equ WWDG_BASE, (APB1PERIPH_BASE + 0x2C00)
     .equ IWDG_BASE, (APB1PERIPH_BASE + 0x3000)
     .equ SPI2_BASE, (APB1PERIPH_BASE + 0x3800)
     .equ SPI3_BASE, (APB1PERIPH_BASE + 0x3C00)
   .equ USART2_BASE, (APB1PERIPH_BASE + 0x4400)
   .equ USART3_BASE, (APB1PERIPH_BASE + 0x4800)
    .equ UART4_BASE, (APB1PERIPH_BASE + 0x4C00)
    .equ UART5_BASE, (APB1PERIPH_BASE + 0x5000)
     .equ I2C1_BASE, (APB1PERIPH_BASE + 0x5400)
     .equ I2C2_BASE, (APB1PERIPH_BASE + 0x5800)
     .equ I2C3_BASE, (APB1PERIPH_BASE + 0x5C00)
      .equ CRS_BASE, (APB1PERIPH_BASE + 0x6000)
     .equ CAN1_BASE, (APB1PERIPH_BASE + 0x6400)
      .equ PWR_BASE, (APB1PERIPH_BASE + 0x7000)
      .equ DAC_BASE, (APB1PERIPH_BASE + 0x7400)
     .equ DAC1_BASE, (APB1PERIPH_BASE + 0x7400)
    .equ OPAMP_BASE, (APB1PERIPH_BASE + 0x7800)
   .equ OPAMP1_BASE, (APB1PERIPH_BASE + 0x7800)
   .equ OPAMP2_BASE, (APB1PERIPH_BASE + 0x7810)
   .equ LPTIM1_BASE, (APB1PERIPH_BASE + 0x7C00)
  .equ LPUART1_BASE, (APB1PERIPH_BASE + 0x8000)
     .equ I2C4_BASE, (APB1PERIPH_BASE + 0x8400)
//   .equ SWPMI1_BASE, (APB1PERIPH_BASE + 0x8800)
   .equ LPTIM2_BASE, (APB1PERIPH_BASE + 0x9400)

// AHB1 peripherals
     .equ DMA1_BASE, (AHB1PERIPH_BASE)
     .equ DMA2_BASE, (AHB1PERIPH_BASE + 0x0400)
  .equ DMAMUX1_BASE, (AHB1PERIPH_BASE + 0x0800)
      .equ RCC_BASE, (AHB1PERIPH_BASE + 0x1000)
  .equ FLASH_R_BASE, (AHB1PERIPH_BASE + 0x2000)
      .equ CRC_BASE, (AHB1PERIPH_BASE + 0x3000)
      .equ TSC_BASE, (AHB1PERIPH_BASE + 0x4000)

// AHB2 peripherals
    .equ GPIOA_BASE, (AHB2PERIPH_BASE + 0x0000)
    .equ GPIOB_BASE, (AHB2PERIPH_BASE + 0x0400)
    .equ GPIOC_BASE, (AHB2PERIPH_BASE + 0x0800)
    .equ GPIOD_BASE, (AHB2PERIPH_BASE + 0x0C00)
    .equ GPIOE_BASE, (AHB2PERIPH_BASE + 0x1000)
    .equ GPIOF_BASE, (AHB2PERIPH_BASE + 0x1400)
    .equ GPIOG_BASE, (AHB2PERIPH_BASE + 0x1800)
    .equ GPIOH_BASE, (AHB2PERIPH_BASE + 0x1C00)
    .equ GPIOI_BASE, (AHB2PERIPH_BASE + 0x2000)

   .equ USBOTG_BASE, (AHB2PERIPH_BASE + 0x08000000)

      .equ ADC_BASE, (AHB2PERIPH_BASE + 0x08040000)
     .equ ADC1_BASE, (AHB2PERIPH_BASE + 0x08040000)
//    .equ ADC123_COMMON_BASE, (AHB2PERIPH_BASE + 0x08040300)
     .equ  DCMI_BASE, (AHB2PERIPH_BASE + 0x08050000)
// Missing: AES_BASE and registers and HASH_BASE and registers
      .equ RNG_BASE, (AHB2PERIPH_BASE + 0x08060800)
   .equ OCTOSPIM_BASE, (AHB2PERIPH_BASE + 0x08061C00)
// Missing: SDMMC1_BASE and registers
// Missing: FSMC_BASE and registers
   .equ OCTOSPI1_BASE, (AHB2PERIPH_BASE + 0x58001000)
   .equ OCTOSPI2_BASE, (AHB2PERIPH_BASE + 0x58001400)





