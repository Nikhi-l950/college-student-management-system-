package com.univ.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.univ.daoimpl.ProductDaoImpl;
import com.univ.pojo.Product;

@WebServlet("/GetAllProductServlet")
public class GetAllProductServlet extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		ProductDaoImpl daoimpl = new ProductDaoImpl();
		List<Product>lst = daoimpl.getAllProduct();
		
		request.setAttribute("allproduct", lst);
		
		RequestDispatcher rd = 
				request.getRequestDispatcher("/listofallproduct.jsp");
		rd.forward(request, response);
	}

}
