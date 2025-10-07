package com.charmhub.seleniumtests;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.edge.EdgeDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.time.Duration;
import java.util.List;

public class AdminLoginElementsTest {

    public static void main(String[] args) {

        // ✅ Set the path to your EdgeDriver manually
        System.setProperty("webdriver.edge.driver", 
            "C:\\Users\\Anisha\\Downloads\\edgedriver_win64\\msedgedriver.exe");

        WebDriver driver = new EdgeDriver();

        try {
            driver.get("http://localhost:8080/CharmHub/admin_login.jsp");

            WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(10));

            // Wait for input fields
            WebElement adminIdInput = wait.until(
                    ExpectedConditions.visibilityOfElementLocated(By.name("admin_id"))
            );
            WebElement passwordInput = wait.until(
                    ExpectedConditions.visibilityOfElementLocated(By.name("password"))
            );
            WebElement loginButton = wait.until(
                    ExpectedConditions.elementToBeClickable(By.tagName("button"))
            );

            // ✅ Element state checks
            System.out.println("Admin ID displayed: " + adminIdInput.isDisplayed());
            System.out.println("Admin ID enabled: " + adminIdInput.isEnabled());
            System.out.println("Password displayed: " + passwordInput.isDisplayed());
            System.out.println("Password enabled: " + passwordInput.isEnabled());
            System.out.println("Login button displayed: " + loginButton.isDisplayed());
            System.out.println("Login button enabled: " + loginButton.isEnabled());

            // ✅ Enter values
            adminIdInput.clear();
            adminIdInput.sendKeys("admin123");
            passwordInput.clear();
            passwordInput.sendKeys("admin@123");

            // ✅ Get attributes
            System.out.println("Admin ID placeholder: " + adminIdInput.getAttribute("placeholder"));
            System.out.println("Password placeholder: " + passwordInput.getAttribute("placeholder"));
            System.out.println("Login button text: " + loginButton.getText());

            // ✅ Find multiple input elements
            List<WebElement> inputFields = driver.findElements(By.tagName("input"));
            System.out.println("Total input fields found: " + inputFields.size());
            for (WebElement input : inputFields) {
                System.out.println("Input placeholder: " + input.getAttribute("placeholder"));
            }

            // ✅ Click login button
            loginButton.click();

            // ✅ Wait a little for the next page to load
            Thread.sleep(2000); // optional, can use wait for new element instead

            // ✅ Print page title and source length
            System.out.println("Page title after login: " + driver.getTitle());
            System.out.println("Page source length: " + driver.getPageSource().length());

            // ✅ Find the signup link
            WebElement signupLink = wait.until(
                    ExpectedConditions.visibilityOfElementLocated(By.linkText("Signup"))
            );
            System.out.println("Signup link displayed: " + signupLink.isDisplayed());
            System.out.println("Signup link text: " + signupLink.getText());
            System.out.println("Signup link href: " + signupLink.getAttribute("href"));

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            driver.quit(); // close browser
        }
    }
}
