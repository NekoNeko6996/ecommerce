package com.demo.ecommerce;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.modulith.core.ApplicationModules;

@SpringBootTest
class EcommerceApplicationTests {

	@Test
	void contextLoads() {
	}

	/**
	 * Test for moduith 
	 */
	@Test 
	void applicationModulithTest() {
		ApplicationModules.of(EcommerceApplication.class).verify();
	}
}
