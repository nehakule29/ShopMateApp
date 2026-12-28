package com.tka.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.tka.Model.User;
import com.tka.model.Customer;
import com.tka.repo.CustomerRepo;

@Service
public class CustomerService {

	@Autowired
	CustomerRepo customerRepo;
	
	public Customer addCustomer(Customer customer) {
		
		// TODO Auto-generated method stub
		return customerRepo.save(customer);
	}

	public Customer verifyLoginCred(String username, String password) {
		List<Customer> allCustomers = customerRepo.findAll();
		for (Customer user : allCustomers) {
			if (user.getUsername().equals(username)) {
				System.err.println("username matched....");
				if (user.getPassword().equals(password)) {
					System.err.println("& password  also matched....");
					System.err.println("@@ valid user   ....");
					return user;
				}
			}
		}
		// un & ps if exist user data else null
		System.err.println("### Invalid user  ....");
		// TODO Auto-generated method stub
		return null;
	}

}
