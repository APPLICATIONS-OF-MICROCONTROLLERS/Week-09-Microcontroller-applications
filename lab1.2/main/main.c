#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "driver/gpio.h"
#include "esp_log.h"

#define LED_GPIO GPIO_NUM_2   // ใช้ GPIO 2
static const char *TAG = "LED";

void app_main(void) {
    // ตั้งค่า GPIO 2 เป็น Output
    gpio_set_direction(LED_GPIO, GPIO_MODE_OUTPUT);

    // เปิด LED ก่อน
    gpio_set_level(LED_GPIO, 1);
    ESP_LOGI(TAG, "LED is ON for 3 seconds...");

    // รอ 3 วินาที (3000 ms)
    vTaskDelay(pdMS_TO_TICKS(3000));

    // ปิด LED
    gpio_set_level(LED_GPIO, 0);
    ESP_LOGI(TAG, "LED is OFF!");

    // รอค้างไว้ (กันโปรแกรมจบ)
    while (1) {
        vTaskDelay(pdMS_TO_TICKS(1000));
    }
}
