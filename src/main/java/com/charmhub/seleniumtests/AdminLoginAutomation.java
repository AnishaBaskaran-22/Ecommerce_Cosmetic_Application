package com.charmhub.seleniumtests;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.edge.EdgeDriver;

public class AdminLoginAutomation {
    public static void main(String[] args) throws InterruptedException {

        // 🟢 Selenium Manager will automatically handle EdgeDriver
        WebDriver driver = new EdgeDriver();

        driver.get("http://localhost:8080/CharmHub/admin_login.jsp");
        System.out.println("Opened Admin Login Page");

        System.out.println("Title: " + driver.getTitle());
        System.out.println("URL: " + driver.getCurrentUrl());

        Thread.sleep(3000);
        driver.quit();
    }
}
