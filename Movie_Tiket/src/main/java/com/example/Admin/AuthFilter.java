package com.example.Admin;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebFilter("/admin/*")
public class AuthFilter implements Filter {
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String loginURI = httpRequest.getContextPath() + "/admin/login";
        String loginPage = httpRequest.getContextPath() + "/admin/login.jsp";
        String forgotPasswordPage = httpRequest.getContextPath() + "/admin/forgot_password.jsp";

        boolean loggedIn = session != null && session.getAttribute("adminEmail") != null;
        boolean loginRequest = httpRequest.getRequestURI().equals(loginURI) ||
                httpRequest.getRequestURI().equals(loginPage) ||
                httpRequest.getRequestURI().equals(forgotPasswordPage);

        if (loggedIn || loginRequest) {
            chain.doFilter(request, response);
        } else {
            // Store the original request URL for redirect after login
            String originalRequest = httpRequest.getRequestURI();
            if (httpRequest.getQueryString() != null) {
                originalRequest += "?" + httpRequest.getQueryString();
            }
            session.setAttribute("originalRequest", originalRequest);

            httpResponse.sendRedirect(httpRequest.getContextPath() + "/admin/login.jsp");
        }
    }

    public void init(FilterConfig fConfig) throws ServletException {}
    public void destroy() {}
}