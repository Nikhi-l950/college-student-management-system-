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

@WebServlet("/SaveProductServlet")
public class SaveProductServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		Product p = new Product();
		try
		{
			p.setpId(Integer.parseInt(request.getParameter("pid")));
		}
		catch(NumberFormatException e)
		{
			System.out.print("Invalid Input");
		}
		p.setpName(request.getParameter("pname"));

		try
		{
			p.setPrice(Double.parseDouble(request.getParameter("price")));
		}
		catch(NumberFormatException e)
		{
			System.out.print("Invalid Input");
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
