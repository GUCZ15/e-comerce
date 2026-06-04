package com.productos.seguridad;

import java.sql.PreparedStatement;

import com.productos.datos.Conexion;

public class Usuario {
	private String name;
	private String cedula;
	public Usuario(){
		
	}
	private String correo;
	private String clave;
	private int estadoCivil;
	private int perfil;
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getCedula() {
		return cedula;
	}
	public void setCedula(String cedula) {
		this.cedula = cedula;
	}
	public String getCorreo() {
		return correo;
	}
	public void setCorreo(String correo) {
		this.correo = correo;
	}
	public String getClave() {
		return clave;
	}
	public void setClave(String clave) {
		this.clave = clave;
	}
	public int getEstadoCivil() {
		return estadoCivil;
	}
	public void setEstadoCivil(int estadoCivil) {
		this.estadoCivil = estadoCivil;
	}
	public int getPerfil() {
		return perfil;
	}
	public void setPerfil(int perfil) {
		this.perfil = perfil;
	}
	
	public Usuario(String name, String cedula, String correo, String clave, int estadoCivil, int perfil) {
		super();
		this.name = name;
		this.cedula = cedula;
		this.correo = correo;
		this.clave = clave;
		this.estadoCivil = estadoCivil;
		this.perfil = perfil;
	}
	@SuppressWarnings("finally")
	public String insertarCliente() {
		String result="";
		Conexion con=new Conexion();
		PreparedStatement pr=null;
		String sql="INSERT INTO tb_usuario (id_per,id_est,"
				+ "nombre_us,cedula_us,correo_us,clave_us)"
				+"VALUES(?,?,?,?,?,?)";
		try {
			pr=con.getConexion().prepareStatement(sql);
			pr.setInt(1, 2);
			pr.setInt(1,this.getPerfil());
			pr.setInt(2,this.getEstadoCivil());
			pr.setString(3,this.getName());
			pr.setString(4,this.getCedula());
			pr.setString(5,this.getCorreo());
			pr.setString(6,this.getClave());
			if(pr.executeUpdate()==1) {
				result="Insercion correcta";
			}else {
				result="Error en la insersion";
			}
		}catch(Exception ex) {
			result=ex.getMessage();
		}
		finally {
			try {
				pr.close();
				con.getConexion().close();
			}catch(Exception ex) {
				System.out.println(ex.getMessage());
			}
			return result;
		}
		
	}
}
