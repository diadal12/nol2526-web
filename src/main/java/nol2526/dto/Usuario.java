package nol2526.dto;

public class Usuario {
	
	private String dni;
	private String password;
	
	public String getDni() {
		return dni;
	}
	public void setDni(String dni) {
		this.dni = dni;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	
	public Usuario(String dni, String password) {
		super();
		this.dni = dni;
		this.password = password;
	}
	
	
	
}
