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
@WebServlet("/AMDProductServlet")
public class AMDProductServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		Product p = new Product();
		try {
			p.setpId(Integer.parseInt(request.getParameter("pid")));
		} catch (Exception e) {
			                                        
		}
		p.setpName(request.getParameter("pname"));
		
		try {
			p.setPrice(Double.parseDouble(request.getParameter("price")));
		} catch (Exception e) {
			// TODO: handle exception
		}
		
		String op = request.getParameter("b1");
		ProductDaoImpl daoimpl = new ProductDaoImpl();
		if(op.equals("Add Product"))
		{
			if(daoimpl.addProduct(p))
				request.setAttribute("msg", "Product Added Successfully");
			else
				request.setAttribute("msg", "Product Could Not Be Added");  	
		}
		if(op.equals("Update Product"))
		{
			if(daoimpl.updateProduct(p))
				request.setAttribute("msg", "Product Updated Successfully");
			else
				request.setAttribute("msg", "Product Could Not Be Updated");	
		}
		if(op.equals("Upgrade Product"))
		{
			if(daoimpl.updateProduct(p))
				request.setAttribute("msg", "Product Updated Successfully");
			else
				request.setAttribute("msg", "Product Could Not Be Updated");
			
			RequestDispatcher rd1 = request.getRequestDispatcher("/upgradeproduct.jsp");
			rd1.forward(request, response);
		}
		if(op.equals("Delete Product"))
		{
			if(daoimpl.deleteProduct(p))
				request.setAttribute("msg", "Product Deleted Successfully");
			else
				request.setAttribute("msg", "Product Could Not Be Deleted");	
		}
		
		RequestDispatcher rd = 
				request.getRequestDispatcher("/amdproduct.jsp");
		rd.forward(request, response);
	}

}
