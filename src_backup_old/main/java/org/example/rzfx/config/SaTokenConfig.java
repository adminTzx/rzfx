package org.example.rzfx.config;

import cn.dev33.satoken.interceptor.SaInterceptor;
import cn.dev33.satoken.router.SaRouter;
import cn.dev33.satoken.stp.StpUtil;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * Sa-Token配置
 */
@Configuration
public class SaTokenConfig implements WebMvcConfigurer {
    
    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        // 注册Sa-Token拦截器
        registry.addInterceptor(new SaInterceptor(handle -> {
            // 指定一些需要排除的路径
            SaRouter.match("/**")
                .notMatch("/api/user/login")  // 登录接口不需要认证
                .notMatch("/api/user/register")  // 注册接口不需要认证
                .notMatch("/favicon.ico")
                .check(r -> StpUtil.checkLogin());  // 其他接口需要登录
        })).addPathPatterns("/**");
    }
}

