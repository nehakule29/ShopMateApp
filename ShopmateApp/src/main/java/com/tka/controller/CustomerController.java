package com.tka.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Customer;
import com.tka.service.CustomerService;

@Controller
public class CustomerController {


	@Autowired
	CustomerService customerService;
	@PostMapping("/verify-login")
	public String checkLoginCred(@RequestParam String username,@RequestParam String password, Model model) {
		Customer customer=customerService.verifyLoginCred(username,password);
		if(customer != null) {
			model.addAttribute("msg",username+"Login successfull");
			return "home";
		}
		model.addAttribute("msg",username + "login failed !!!!");
		return "login";
	}
	@PostMapping("/register-customer")
	public String addCustomer(@ModelAttribute Customer customer,Model model) {
		customer = customerService.addCustomer(customer);
		if(customer != null) {
			model.addAttribute("msg",customer.getCustomername() + "register Succesfull !!!!!");
			return "login";
		}
		model.addAttribute("msg","register failed");
		return "register";
	}
}
