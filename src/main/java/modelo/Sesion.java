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
@Table(name = "sesiones")
public class Sesion {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idSesion")
    private int idSesion;

    @Column(name = "nombreSesion", nullable = false, length = 120)
    private String nombreSesion;

    @Column(name = "entrenador", length = 120)
    private String entrenador;

    @Column(name = "fechaSesion", length = 10)
    private String fechaSesion;

    @Column(name = "horaSesion", length = 8)
    private String horaSesion;

    @Column(name = "capacidad")
    private int capacidad;

    @Column(name = "estado", length = 30)
    private String estado;

    @OneToMany(mappedBy = "sesion")
    private List<Reserva> reservas = new ArrayList<>();

    public Sesion() {
    }

    public Sesion(int idSesion,
            String nombreSesion,
            String entrenador,
            String fechaSesion,
            String horaSesion,
            int capacidad,
            String estado) {

        this.idSesion = idSesion;
        this.nombreSesion = nombreSesion;
        this.entrenador = entrenador;
        this.fechaSesion = fechaSesion;
        this.horaSesion = horaSesion;
        this.capacidad = capacidad;
        this.estado = estado;
    }

    public int getIdSesion() {
        return idSesion;
    }

    public void setIdSesion(int idSesion) {
        this.idSesion = idSesion;
    }

    public String getNombreSesion() {
        return nombreSesion;
    }

    public void setNombreSesion(String nombreSesion) {
        this.nombreSesion = nombreSesion;
    }

    public String getEntrenador() {
        return entrenador;
    }

    public void setEntrenador(String entrenador) {
        this.entrenador = entrenador;
    }

    public String getFechaSesion() {
        return fechaSesion;
    }

    public void setFechaSesion(String fechaSesion) {
        this.fechaSesion = fechaSesion;
    }

    public String getHoraSesion() {
        return horaSesion;
    }

    public void setHoraSesion(String horaSesion) {
        this.horaSesion = horaSesion;
    }

    public int getCapacidad() {
        return capacidad;
    }

    public void setCapacidad(int capacidad) {
        this.capacidad = capacidad;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public List<Reserva> getReservas() {
        return reservas;
    }

    public void setReservas(List<Reserva> reservas) {
        this.reservas = reservas;
    }

}
