package com.charmhub.seleniumtests;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.edge.EdgeDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.time.Duration;
import java.util.List;

public class AdminLoginLocatorsTest {

    public static void main(String[] args) {

        // ✅ Set EdgeDriver path
        System.setProperty("webdriver.edge.driver",
                "C:\\Users\\Anisha\\Downloads\\edgedriver_win64\\msedgedriver.exe");

        WebDriver driver = new EdgeDriver();

        try {
            driver.get("http://localhost:8080/CharmHub/admin_login.jsp");

            WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(10));

            // ---------------------------
            // 1. By name
            WebElement adminIdByName = wait.until(
                    ExpectedConditions.visibilityOfElementLocated(By.name("admin_id"))
            );
            WebElement passwordByName = driver.findElement(By.name("password"));

            // 2. By tagName
            WebElement buttonByTag = driver.findElement(By.tagName("button"));

            // 3. By className
            WebElement formContainerByClass = driver.findElement(By.className("form-container"));

            // 4. By linkText
            WebElement signupLinkByText = driver.findElement(By.linkText("Signup"));

            // 5. By partialLinkText
            WebElement signupLinkPartial = driver.findElement(By.partialLinkText("Sign"));

            // 6. By cssSelector
            WebElement adminIdByCss = driver.findElement(By.cssSelector("input[name='admin_id']"));
            WebElement passwordByCss = driver.findElement(By.cssSelector("input[name='password']"));
            WebElement loginBtnByCss = driver.findElement(By.cssSelector("button[type='submit']"));

            // 7. By xpath
            WebElement adminIdByXpath = driver.findElement(By.xpath("//input[@name='admin_id']"));
            WebElement passwordByXpath = driver.findElement(By.xpath("//input[@name='password']"));
            WebElement loginBtnByXpath = driver.findElement(By.xpath("//button[text()='Login']"));

            // ---------------------------
            // Actions on elements
            adminIdByName.clear();
            adminIdByName.sendKeys("admin123");

            passwordByName.clear();
            passwordByName.sendKeys("admin@123");

            System.out.println("Admin ID placeholder (CSS): " + adminIdByCss.getAttribute("placeholder"));
            System.out.println("Password placeholder (XPath): " + passwordByXpath.getAttribute("placeholder"));
            System.out.println("Login button text (tagName): " + buttonByTag.getText());
            System.out.println("Signup link href: " + signupLinkByText.getAttribute("href"));
            System.out.println("Form container className: " + formContainerByClass.getAttribute("class"));
            System.out.println("Signup link (partialLinkText): " + signupLinkPartial.getText());

            // Find all input fields
            List<WebElement> inputFields = driver.findElements(By.tagName("input"));
            System.out.println("Total input fields: " + inputFields.size());
            for (WebElement input : inputFields) {
                System.out.println("Input placeholder: " + input.getAttribute("placeholder"));
            }

            // Click login
            loginBtnByXpath.click();

            // Wait for 2 seconds for next page
            Thread.sleep(2000);

            System.out.println("Page title after login: " + driver.getTitle());

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            driver.quit();
        }
    }
}
