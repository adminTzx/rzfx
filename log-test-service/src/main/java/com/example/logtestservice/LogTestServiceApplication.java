package com.example.logtestservice;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;

/**
 * 日志测试服务启动类
 */
@SpringBootApplication
@EnableDiscoveryClient
public class LogTestServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(LogTestServiceApplication.class, args);
    }

}

