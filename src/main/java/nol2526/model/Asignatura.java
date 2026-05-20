package nol2526.model;

import java.util.Objects;

public class Asignatura {
	
	private String acronimo;
	private float creditos;
	private String cuatrimestre;
	private int curso;
	private String nombre;
	
	public String getAcronimo() {
		return acronimo;
	}
	public void setAcronimo(String acronimo) {
		this.acronimo = acronimo;
	}
	public float getCreditos() {
		return creditos;
	}
	public void setCreditos(float creditos) {
		this.creditos = creditos;
	}
	public String getCuatrimestre() {
		return cuatrimestre;
	}
	public void setCuatrimestre(String cuatrimestre) {
		this.cuatrimestre = cuatrimestre;
	}
	public int getCurso() {
		return curso;
	}
	public void setCurso(int curso) {
		this.curso = curso;
	}
	public String getNombre() {
		return nombre;
	}
	public void setNombre(String nombre) {
		this.nombre = nombre;
	}
	@Override
	public int hashCode() {
		return Objects.hash(acronimo, creditos, cuatrimestre, curso, nombre);
	}
	@Override
	public boolean equals(Object obj) {
		if (this == obj)
			return true;
		if (obj == null)
			return false;
		if (getClass() != obj.getClass())
			return false;
		Asignatura other = (Asignatura) obj;
		return Objects.equals(acronimo, other.acronimo)
				&& Float.floatToIntBits(creditos) == Float.floatToIntBits(other.creditos)
				&& Objects.equals(cuatrimestre, other.cuatrimestre) && curso == other.curso
				&& Objects.equals(nombre, other.nombre);
	}
	
	
}
