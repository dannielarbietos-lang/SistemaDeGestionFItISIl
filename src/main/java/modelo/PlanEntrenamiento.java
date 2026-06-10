package modelo;

import java.util.ArrayList;
import java.util.List;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;

@Entity
@Table(name = "planes_entrenamiento")
public class PlanEntrenamiento {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idPlan")
    private int idPlan;

    @Column(name = "nombrePlan", nullable = false, length = 120)
    private String nombrePlan;

    @Column(name = "descripcion", length = 500)
    private String descripcion;

    @Column(name = "duracionSemanas")
    private int duracionSemanas;

    @Column(name = "precio")
    private double precio;

    @Column(name = "estado", length = 30)
    private String estado;

    @OneToMany(mappedBy = "plan")
    private List<Cliente> clientes = new ArrayList<>();

    public PlanEntrenamiento() {
    }

    public PlanEntrenamiento(int idPlan,
            String nombrePlan,
            String descripcion,
            int duracionSemanas,
            double precio,
            String estado) {

        this.idPlan = idPlan;
        this.nombrePlan = nombrePlan;
        this.descripcion = descripcion;
        this.duracionSemanas = duracionSemanas;
        this.precio = precio;
        this.estado = estado;
    }

    public int getIdPlan() {
        return idPlan;
    }

    public void setIdPlan(int idPlan) {
        this.idPlan = idPlan;
    }

    public String getNombrePlan() {
        return nombrePlan;
    }

    public void setNombrePlan(String nombrePlan) {
        this.nombrePlan = nombrePlan;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public int getDuracionSemanas() {
        return duracionSemanas;
    }

    public void setDuracionSemanas(int duracionSemanas) {
        this.duracionSemanas = duracionSemanas;
    }

    public double getPrecio() {
        return precio;
    }

    public void setPrecio(double precio) {
        this.precio = precio;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public List<Cliente> getClientes() {
        return clientes;
    }

    public void setClientes(List<Cliente> clientes) {
        this.clientes = clientes;
    }

}
