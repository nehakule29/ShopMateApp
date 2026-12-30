package com.tka.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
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
			
		  Customer customer = customerRepo.findByUsername(username);

		    if (customer != null) {
				System.err.println("username matched....");
				if (customer.getPassword().equals(password)) {
					System.err.println("& password  also matched....");
					System.err.println("@@ valid user   ....");
					return customer;
				}
			}
		// un & ps if exist user data else null
		System.err.println("### Invalid user  ....");
		// TODO Auto-generated method stub
		return null;
	}

	public Customer getCustomerByID(int i) {
		// TODO Auto-generated method stub
		return customerRepo.findById(i).orElse(null);
	}

}
