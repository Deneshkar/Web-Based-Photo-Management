package com.webProject.photo_management.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.nio.file.Path;
import java.nio.file.Paths;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // Serve uploaded photos from uploads/photos directory
        Path uploadDir = Paths.get("uploads/photos");
        String uploadPath = uploadDir.toFile().getAbsolutePath();
        
        registry.addResourceHandler("/uploads/photos/**")
                .addResourceLocations("file:" + uploadPath + "/");
        
        // Serve static resources from src/main/resources/static
        registry.addResourceHandler("/static/**")
                .addResourceLocations("classpath:/static/");
    }
}
