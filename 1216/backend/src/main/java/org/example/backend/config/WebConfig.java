package org.example.backend.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * Web配置 - 静态资源访问
 */
@Configuration
public class WebConfig implements WebMvcConfigurer {
    
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // 配置uploads目录的静态资源访问
        // 使用绝对路径，确保能够正确访问
        String uploadPath = System.getProperty("user.dir") + "/uploads/";
        registry.addResourceHandler("/uploads/**")
                .addResourceLocations("file:" + uploadPath);
        
        // 额外配置backend/uploads目录，防止路径问题
        String backendUploadPath = System.getProperty("user.dir") + "/backend/uploads/";
        java.io.File backendUploadDir = new java.io.File(backendUploadPath);
        if (backendUploadDir.exists()) {
            registry.addResourceHandler("/uploads/**")
                    .addResourceLocations("file:" + backendUploadPath);
        }
    }
}

