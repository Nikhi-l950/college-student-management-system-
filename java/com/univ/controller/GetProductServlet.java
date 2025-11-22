package com.univ.controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.univ.daoimpl.ProductDaoImpl;
import com.univ.pojo.Product;

@WebServlet("/GetProductServlet")
public class GetProductServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		int pid = 0;
		try {
			pid = Integer.parseInt(request.getParameter("s1"));
		} catch (Exception e) {
			// TODO: handle exception
		}
		ProductDaoImpl daoimpl = new ProductDaoImpl();
		Product p = daoimpl.searchProduct(pid);
		
		request.setAttribute("product", p);
		RequestDispatcher rd = 
				request.getRequestDispatcher("/upgradeproduct.jsp");
		rd.forward(request, response);
	}

}
