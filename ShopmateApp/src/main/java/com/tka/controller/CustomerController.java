package com.tka.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.Customer;
import com.tka.service.CustomerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerController {


	@Autowired
	CustomerService customerService;
	@PostMapping("/verify-login")
	public String checkLoginCred(@RequestParam("username") String username,@RequestParam("password") String password, Model model, HttpSession session) {
		Customer customer=customerService.verifyLoginCred(username,password);
		if(customer != null) {
			session.setAttribute("loggedId", customer.getCid());
			model.addAttribute("msg",username+" Login successfull");
			return "home";
		}
		model.addAttribute("msg",username + " Login failed !!!!");
		return "login";
	}

	@PostMapping("/register-customer")
	public String addCustomer(@ModelAttribute Customer customer,Model model) {
		customer = customerService.addCustomer(customer);
		if(customer != null) {
			model.addAttribute("msg",customer.getCustomerName() + " register Succesfull !!!!!");
			return "login";
		}
		model.addAttribute("msg"," register failed !!!");
		return "register";
	}
	
	@GetMapping("/profile")
	public String getProfile(Model model,HttpSession session) {
		int loggedCid = (int) session.getAttribute("loggedId");
		Customer customer= customerService.getCustomerByID(loggedCid);
		model.addAttribute("customer",customer);
		return "profile";
		
	}
	
	
}
