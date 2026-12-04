/* USER CODE BEGIN Header */
/**
  ******************************************************************************
  * @file           : main.c
  * @brief          : Main program body
  ******************************************************************************
  * @attention
  *
  * Copyright (c) 2026 STMicroelectronics.
  * All rights reserved.
  *
  * This software is licensed under terms that can be found in the LICENSE file
  * in the root directory of this software component.
  * If no LICENSE file comes with this software, it is provided AS-IS.
  *
  ******************************************************************************
  */
/* USER CODE END Header */
/* Includes ------------------------------------------------------------------*/
#include "main.h"
#include "adc.h"
#include "dma.h"
#include "tim.h"
#include "usart.h"
#include "gpio.h"

/* Private includes ----------------------------------------------------------*/
/* USER CODE BEGIN Includes */
#include <stdio.h>
#include <string.h>
/* USER CODE END Includes */

/* Private typedef -----------------------------------------------------------*/
/* USER CODE BEGIN PTD */

/* USER CODE END PTD */

/* Private define ------------------------------------------------------------*/
/* USER CODE BEGIN PD */
/* USER CODE END PD */

/* Private macro -------------------------------------------------------------*/
/* USER CODE BEGIN PM */

/* USER CODE END PM */

/* Private variables ---------------------------------------------------------*/

/* USER CODE BEGIN PV */
volatile uint8_t selected_valve = 0; 
volatile uint32_t last_interrupt_time = 0; 

// ???????? ???? ???? ????? Real-Time
volatile uint16_t adc_value = 0;
volatile uint8_t adc_ready = 0;   // ???? ????? ?????? ADC
volatile uint8_t uart_ready = 1;  // ???? ???? ???? UART ???? ????? ????

char uart_buf[30];
volatile float lcv_manual_pct = 50.0f;
volatile float pcv_manual_pct = 50.0f;
uint32_t last_task_time = 0;      // ???? ????????? 50 ??????????

// ???????? ?????? ???? ?? ???
typedef enum { MODE_MANUAL, MODE_AUTO } ControlMode;
volatile ControlMode lcv_mode = MODE_MANUAL;
volatile ControlMode pcv_mode = MODE_MANUAL;

// ???????? ?????? ??? (LCV)
volatile float L_setpoint = 1.7; // ????? ???????
volatile float L_process_var = 1.7; // ????? ???????
volatile float lcv_output_mv = 50.0; // ????? ?????? (0-100)

// ???????? ?????? ???? (PCV)
volatile float P_setpoint = 4.0; // ????? ???????
volatile float P_process_var = 4.0; // ????? ???????
volatile float pcv_output_mv = 50.0; // ????? ?????? (0-100)

// ???? ?????? ???? ?? ?????
#define RX_BUFFER_SIZE 64
char uart_rx_buffer[RX_BUFFER_SIZE];
uint8_t uart_rx_byte = 0;
volatile uint8_t uart_rx_index = 0;
volatile uint8_t command_received_flag = 0;

// ?????? ???? ???? ?????? PI
typedef struct {
    float Kp;
    float Ki;
    float out_min;
    float out_max;
    float integral;
    float prev_output;
    float dt; // ???? ????????????
} PIController;

PIController lcv_controller;
PIController pcv_controller;
/* USER CODE END PV */

/* Private function prototypes -----------------------------------------------*/
void SystemClock_Config(void);
/* USER CODE BEGIN PFP */

/* USER CODE END PFP */

/* Private user code ---------------------------------------------------------*/
/* USER CODE BEGIN 0 */
void PI_Init(PIController* controller, float Kp, float Ki, float out_min, float out_max, float dt) {
    controller->Kp = Kp;
    controller->Ki = Ki;
    controller->out_min = out_min;
    controller->out_max = out_max;
    controller->integral = 50.0f / Ki; 
    controller->prev_output = (out_min + out_max) / 2.0f; // ???? ?? ???
    controller->dt = dt;
}

float PI_Compute(PIController* controller, float setpoint, float pv) {
    float error = setpoint - pv;
    
    // ?????? ??? ??????? ?? anti-windup
    controller->integral += error * controller->dt;
    
    // ?????? ?????
    float output_unclamped = (controller->Kp * error) + (controller->Ki * controller->integral);
    
    // ????? ???? ????? (Clamping)
    float output = output_unclamped;
    if (output > controller->out_max) {
        output = controller->out_max;
    } else if (output < controller->out_min) {
        output = controller->out_min;
    }
    
    // Anti-windup: ??? ????? ????? ???? ??????? ?? ????? ??
    if (output != output_unclamped) {
        controller->integral -= error * controller->dt; 
    }
    
    controller->prev_output = output;
    return output;
}

void HAL_UART_RxCpltCallback(UART_HandleTypeDef *huart) {
    if (huart->Instance == USART1) {
        if (command_received_flag == 0U) {
            if (uart_rx_byte == '\n') {
                uart_rx_buffer[uart_rx_index] = '\0';
                command_received_flag = 1U;
                uart_rx_index = 0U;
            } else if (uart_rx_byte != '\r') {
                if (uart_rx_index < (RX_BUFFER_SIZE - 1U)) {
                    uart_rx_buffer[uart_rx_index++] = (char)uart_rx_byte;
                } else {
                    uart_rx_index = 0U;
                    memset(uart_rx_buffer, 0, RX_BUFFER_SIZE);
                }
            }
        }
        HAL_UART_Receive_IT(&huart1, &uart_rx_byte, 1U);
    }
}

void HAL_TIM_PeriodElapsedCallback(TIM_HandleTypeDef *htim) {
    if (htim->Instance == TIM2) { // ?????? ?? ?? CubeMX ????? ?????
        
        // ????? ?????? ??? ???
        if (lcv_mode == MODE_AUTO) {
            lcv_output_mv = PI_Compute(&lcv_controller, L_setpoint, L_process_var);
        }
        
        // ????? ?????? ??? ????
        if (pcv_mode == MODE_AUTO) {
            pcv_output_mv = PI_Compute(&pcv_controller, P_setpoint, P_process_var);
        }
    }
}

// 1. ?????? ????? ????? ADC (???? ???? ??? ??? ??????)
void HAL_ADC_ConvCpltCallback(ADC_HandleTypeDef* hadc)
{
    if (hadc->Instance == ADC1)
    {
        adc_value = HAL_ADC_GetValue(hadc);
        adc_ready = 1; // ?? ???? ???? ????? ??????? ?? ???? ????? ???
    }
}

// 2. ?????? ????? ????? UART (???? ???? ??? ??? ??????)
void HAL_UART_TxCpltCallback(UART_HandleTypeDef *huart)
{
    if (huart->Instance == USART1)
    {
        uart_ready = 1; // ???? ????? ???? ??
    }
}

/* USER CODE END 0 */

/**
  * @brief  The application entry point.
  * @retval int
  */
int main(void)
{
  /* USER CODE BEGIN 1 */

  /* USER CODE END 1 */

  /* MCU Configuration--------------------------------------------------------*/

  /* Reset of all peripherals, Initializes the Flash interface and the Systick. */
  HAL_Init();

  /* USER CODE BEGIN Init */

  /* USER CODE END Init */

  /* Configure the system clock */
  SystemClock_Config();

  /* USER CODE BEGIN SysInit */

  /* USER CODE END SysInit */

  /* Initialize all configured peripherals */
  MX_GPIO_Init();
  MX_ADC1_Init();
  MX_DMA_Init();
  MX_TIM2_Init();
  MX_USART1_UART_Init();
  /* USER CODE BEGIN 2 */
    // ???????? ????? ???????? (?????? Kp, Ki ? ... ?? ?? ?? ?????? ??? ???????)
    // dt ???? ?? ???? ????? ??? ??? ???? (???? 0.02 ???? 50Hz)
    PI_Init(&lcv_controller, 160.55664003244027, 0.4142093230508659, 20.0f, 80.0f, 0.02f); 
    PI_Init(&pcv_controller, 4.460437671360029, 0.5479391528440942, 20.0f, 80.0f, 0.02f);
    
		

    // ???? ?????? ???? ?? UART ?? ???? ???????
    HAL_UART_Receive_IT(&huart1, &uart_rx_byte, 1U);

    // ???? ????? ??????
    HAL_TIM_Base_Start_IT(&htim2); // ????? ??? ?? ??????? ????
  /* USER CODE END 2 */

  /* Infinite loop */
  /* USER CODE BEGIN WHILE */
   while (1) {
if (command_received_flag) {
    char command_copy[RX_BUFFER_SIZE];
    __disable_irq();
    memcpy(command_copy, uart_rx_buffer, RX_BUFFER_SIZE);
    command_received_flag = 0U;
    __enable_irq();

    char valve_char;
    int l_mode, p_mode;
    float l_sp, l_pv, p_sp, p_pv, l_manual, p_manual;

    if (sscanf(command_copy, "%c,%d,%f,%f,%d,%f,%f,%f,%f",
               &valve_char, &l_mode, &l_sp, &l_pv,
               &p_mode, &p_sp, &p_pv, &l_manual, &p_manual) == 9 && valve_char == 'B') {
        lcv_mode = (l_mode == 1) ? MODE_AUTO : MODE_MANUAL;
        L_setpoint = l_sp;
        L_process_var = l_pv;
        lcv_manual_pct = l_manual;
        if (lcv_manual_pct < 0.0f) lcv_manual_pct = 0.0f;
        if (lcv_manual_pct > 100.0f) lcv_manual_pct = 100.0f;

        pcv_mode = (p_mode == 1) ? MODE_AUTO : MODE_MANUAL;
        P_setpoint = p_sp;
        P_process_var = p_pv;
        pcv_manual_pct = p_manual;
        if (pcv_manual_pct < 0.0f) pcv_manual_pct = 0.0f;
        if (pcv_manual_pct > 100.0f) pcv_manual_pct = 100.0f;
    }
}

uint32_t current_time = HAL_GetTick();
if (current_time - last_task_time >= 50) { 
    last_task_time = current_time;

    if (uart_ready == 1) { 
        uart_ready = 0;
        
        if (selected_valve == 0) { // LCV
            if (lcv_mode == MODE_MANUAL) {
                // Return the manual percentage received from the desktop controller.
                sprintf(uart_buf, "L:%.2f\n", (float)lcv_manual_pct);
            } else { 
                sprintf(uart_buf, "L:%.2f\n", lcv_output_mv);
            }
            selected_valve = 1; // <--- ??? ?? ???? ????? ???
        } else { // PCV
            if (pcv_mode == MODE_MANUAL) {
                // ... ????? ADC ...
                sprintf(uart_buf, "P:%.2f\n", (float)pcv_manual_pct);
            } else { 
                sprintf(uart_buf, "P:%.2f\n", pcv_output_mv);
            }
            selected_valve = 0; // <--- ??? ?? ???? ????? ???
        }
        
        HAL_UART_Transmit_IT(&huart1, (uint8_t*)uart_buf, strlen(uart_buf));

    }
}
				/* USER CODE END WHILE */

    /* USER CODE BEGIN 3 */
  }
  /* USER CODE END 3 */
}

/**
  * @brief System Clock Configuration
  * @retval None
  */
void SystemClock_Config(void)
{
  RCC_OscInitTypeDef RCC_OscInitStruct = {0};
  RCC_ClkInitTypeDef RCC_ClkInitStruct = {0};
  RCC_PeriphCLKInitTypeDef PeriphClkInit = {0};

  /** Initializes the RCC Oscillators according to the specified parameters
  * in the RCC_OscInitTypeDef structure.
  */
  RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSE;
  RCC_OscInitStruct.HSEState = RCC_HSE_ON;
  RCC_OscInitStruct.HSEPredivValue = RCC_HSE_PREDIV_DIV1;
  RCC_OscInitStruct.HSIState = RCC_HSI_ON;
  RCC_OscInitStruct.PLL.PLLState = RCC_PLL_ON;
  RCC_OscInitStruct.PLL.PLLSource = RCC_PLLSOURCE_HSE;
  RCC_OscInitStruct.PLL.PLLMUL = RCC_PLL_MUL9;
  if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
  {
    Error_Handler();
  }
  /** Initializes the CPU, AHB and APB buses clocks
  */
  RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
                              |RCC_CLOCKTYPE_PCLK1|RCC_CLOCKTYPE_PCLK2;
  RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
  RCC_ClkInitStruct.AHBCLKDivider = RCC_SYSCLK_DIV1;
  RCC_ClkInitStruct.APB1CLKDivider = RCC_HCLK_DIV2;
  RCC_ClkInitStruct.APB2CLKDivider = RCC_HCLK_DIV1;

  if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_2) != HAL_OK)
  {
    Error_Handler();
  }
  PeriphClkInit.PeriphClockSelection = RCC_PERIPHCLK_ADC;
  PeriphClkInit.AdcClockSelection = RCC_ADCPCLK2_DIV6;
  if (HAL_RCCEx_PeriphCLKConfig(&PeriphClkInit) != HAL_OK)
  {
    Error_Handler();
  }
}

/* USER CODE BEGIN 4 */
void HAL_GPIO_EXTI_Callback(uint16_t GPIO_Pin)
{
  if(GPIO_Pin == GPIO_PIN_3) // Push Button on PA3
  {
      uint32_t interrupt_time = HAL_GetTick();
      // Debounce: 200ms delay between valid presses
      if (interrupt_time - last_interrupt_time > 200) 
      {
          selected_valve = !selected_valve; // Toggle between 0 and 1
          HAL_GPIO_TogglePin(GPIOA, GPIO_PIN_1); // Toggle LED on PA1
          last_interrupt_time = interrupt_time;
      }
  }
}
/* USER CODE END 4 */

/**
  * @brief  This function is executed in case of error occurrence.
  * @retval None
  */
void Error_Handler(void)
{
  /* USER CODE BEGIN Error_Handler_Debug */
  /* User can add his own implementation to report the HAL error return state */
  __disable_irq();
  while (1)
  {
  }
  /* USER CODE END Error_Handler_Debug */
}

#ifdef  USE_FULL_ASSERT
/**
  * @brief  Reports the name of the source file and the source line number
  *         where the assert_param error has occurred.
  * @param  file: pointer to the source file name
  * @param  line: assert_param error line source number
  * @retval None
  */
void assert_failed(uint8_t *file, uint32_t line)
{
  /* USER CODE BEGIN 6 */
  /* User can add his own implementation to report the file name and line number,
     ex: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */
  /* USER CODE END 6 */
}
#endif /* USE_FULL_ASSERT */

