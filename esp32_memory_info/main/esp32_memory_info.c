
#include <stdio.h>
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "esp_heap_caps.h"

void app_main(void)
{
    while (1)
    {
        printf("\n========== ESP32 MEMORY INFORMATION ==========\n");

        printf("Free Heap       : %u bytes\n",
               (unsigned int)esp_get_free_heap_size());

        printf("Minimum Free Heap: %u bytes\n",
               (unsigned int)esp_get_minimum_free_heap_size());

        printf("Largest Free Block: %u bytes\n",
               (unsigned int)heap_caps_get_largest_free_block(MALLOC_CAP_8BIT));

        printf("Free Internal RAM: %u bytes\n",
               (unsigned int)heap_caps_get_free_size(MALLOC_CAP_INTERNAL));

        printf("Free DMA Memory : %u bytes\n",
               (unsigned int)heap_caps_get_free_size(MALLOC_CAP_DMA));

        printf("===============================================\n");

        vTaskDelay(pdMS_TO_TICKS(2000));
    }
}


/* Output:

========== ESP32 MEMORY INFORMATION ==========
Free Heap       : 303312 bytes
Minimum Free Heap: 303312 bytes
Largest Free Block: 172032 bytes
Free Internal RAM: 389240 bytes
Free DMA Memory : 303312 bytes
===============================================

*/

