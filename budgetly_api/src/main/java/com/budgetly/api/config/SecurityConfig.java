package com.budgetly.api.config;

import com.budgetly.api.security.JwtAuthFilter;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

/**
 * Stateless JWT security: public auth and health endpoints stay open, every other request must
 * carry a valid token, and the JWT filter runs before username/password authentication.
 */
@Configuration
@EnableWebSecurity
@RequiredArgsConstructor
public class SecurityConfig {

  private final JwtAuthFilter jwtAuthFilter;

  /** Builds the stateless filter chain that authenticates non-public requests via JWT. */
  @Bean
  public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
    // CodeQL java/spring-disabled-csrf-protection: CSRF protection is intentionally disabled —
    // this is a stateless JWT API (no cookie/session), so there is no cross-origin state to forge.
    // codeql[java/spring-disabled-csrf-protection]
    http.csrf(AbstractHttpConfigurer::disable)
        .sessionManagement(sm -> sm.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
        .authorizeHttpRequests(auth ->
            auth
                // Public endpoints
                .requestMatchers(HttpMethod.POST, "/api/v1/auth/google")
                .permitAll()
                .requestMatchers(HttpMethod.POST, "/api/v1/auth/refresh")
                .permitAll()
                .requestMatchers("/actuator/health", "/actuator/info")
                .permitAll()
                .requestMatchers("/swagger-ui.html", "/swagger-ui/**", "/api-docs/**")
                .permitAll()
                // Everything else requires authentication
                .anyRequest()
                .authenticated())
        .addFilterBefore(jwtAuthFilter, UsernamePasswordAuthenticationFilter.class);

    return http.build();
  }
}
