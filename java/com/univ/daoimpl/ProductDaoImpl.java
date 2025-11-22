package com.univ.daoimpl;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.univ.dao.ProductDao;
import com.univ.pojo.Product;

public class ProductDaoImpl implements ProductDao{

	Connection con=null;

	public ProductDaoImpl() {
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/25aug25ad?user=root&password=root");		
		} 
		catch (Exception e) {
			System.out.println("Error in loading drivers or making connection");
		}
	}

	@Override
	public boolean addProduct(Product p) {
	
		try {
			PreparedStatement ps = 
	con.prepareStatement("insert into product values(?,?,?)");
			ps.setInt(1, p.getpId());
			ps.setString(2, p.getpName());
			ps.setDouble(3, p.getPrice());
			int x = ps.executeUpdate();
			if(x>0)
				return true;
			else
				return false;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}

	}

	@Override
	public boolean updateProduct(Product p) {
		try {
			PreparedStatement ps = 
	con.prepareStatement("update product set price = ?,"
			+ " pName = ? where pId = ?");
			ps.setDouble(1, p.getPrice());
			ps.setString(2, p.getpName());
			ps.setInt(3, p.getpId());
			
			int x = ps.executeUpdate();
			if(x>0)
				return true;
			else
				return false;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	@Override
	public boolean deleteProduct(Product p) {
		try {
			PreparedStatement ps = 
	con.prepareStatement("delete from product where pId = ?");
			ps.setInt(1, p.getpId());
			
			int x = ps.executeUpdate();
			if(x>0)
				return true;
			else
				return false;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	@Override
	public Product searchProduct(int pid) {
		Product p = new Product();
		try {
			PreparedStatement ps = 
	con.prepareStatement("select * from product where pId = ?");
			ps.setInt(1, pid);
			ResultSet rs = ps.executeQuery();
			if(rs.next()==true)
			{
				p.setpId(rs.getInt("pId"));
				p.setpName(rs.getString("pName"));
				p.setPrice(rs.getDouble("price"));				
			}
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
		return p;
	}

	@Override
	public List<Product> getAllProduct() {
		List<Product>lst = new ArrayList<>();
		try {
			PreparedStatement ps = 
				con.prepareStatement("select * from product");
			ResultSet rs = ps.executeQuery();
			while(rs.next())
			{
				Product p = new Product();
				p.setpId(rs.getInt("pId"));
				p.setpName(rs.getString("pName"));
				p.setPrice(rs.getDouble("price"));
				lst.add(p);
				
			}
		} catch (Exception e) {
			e.printStackTrace();
			return null;
		}
		return lst;
	
	}
}
