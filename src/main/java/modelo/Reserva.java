package modelo;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;
import javax.persistence.Transient;

@Entity
@Table(name = "reservas")
public class Reserva {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idReserva")
    private int idReserva;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "idCliente", nullable = false)
    private Cliente cliente;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "idSesion", nullable = false)
    private Sesion sesion;

    @Column(name = "fechaReserva", length = 10)
    private String fechaReserva;

    @Column(name = "estadoReserva", length = 30)
    private String estadoReserva;

    @Column(name = "observacion", length = 500)
    private String observacion;

    public Reserva() {
    }

    public Reserva(int idReserva,
            int idCliente,
            int idSesion,
            String nombreCliente,
            String nombreSesion,
            String fechaReserva,
            String estadoReserva,
            String observacion) {

        this.idReserva = idReserva;
        setIdCliente(idCliente);
        setIdSesion(idSesion);
        setNombreCliente(nombreCliente);
        setNombreSesion(nombreSesion);
        this.fechaReserva = fechaReserva;
        this.estadoReserva = estadoReserva;
        this.observacion = observacion;
    }

    public int getIdReserva() {
        return idReserva;
    }

    public void setIdReserva(int idReserva) {
        this.idReserva = idReserva;
    }

    public Cliente getCliente() {
        return cliente;
    }

    public void setCliente(Cliente cliente) {
        this.cliente = cliente;
    }

    public Sesion getSesion() {
        return sesion;
    }

    public void setSesion(Sesion sesion) {
        this.sesion = sesion;
    }

    @Transient
    public int getIdCliente() {
        return cliente != null ? cliente.getIdCliente() : 0;
    }

    public void setIdCliente(int idCliente) {
        if (idCliente > 0) {
            Cliente nuevoCliente = new Cliente();
            nuevoCliente.setIdCliente(idCliente);
            this.cliente = nuevoCliente;
        } else {
            this.cliente = null;
        }
    }

    @Transient
    public int getIdSesion() {
        return sesion != null ? sesion.getIdSesion() : 0;
    }

    public void setIdSesion(int idSesion) {
        if (idSesion > 0) {
            Sesion nuevaSesion = new Sesion();
            nuevaSesion.setIdSesion(idSesion);
            this.sesion = nuevaSesion;
        } else {
            this.sesion = null;
        }
    }

    @Transient
    public String getNombreCliente() {
        if (cliente == null) {
            return "";
        }

        String nombre = cliente.getNombre() != null
                ? cliente.getNombre()
                : "";
        String apellido = cliente.getApellido() != null
                ? cliente.getApellido()
                : "";

        return (nombre + " " + apellido).trim();
    }

    public void setNombreCliente(String nombreCliente) {
        if (this.cliente == null) {
            this.cliente = new Cliente();
        }
        this.cliente.setNombre(nombreCliente);
    }

    @Transient
    public String getNombreSesion() {
        return sesion != null ? sesion.getNombreSesion() : "";
    }

    public void setNombreSesion(String nombreSesion) {
        if (this.sesion == null) {
            this.sesion = new Sesion();
        }
        this.sesion.setNombreSesion(nombreSesion);
    }

    public String getFechaReserva() {
        return fechaReserva;
    }

    public void setFechaReserva(String fechaReserva) {
        this.fechaReserva = fechaReserva;
    }

    public String getEstadoReserva() {
        return estadoReserva;
    }

    public void setEstadoReserva(String estadoReserva) {
        this.estadoReserva = estadoReserva;
    }

    public String getObservacion() {
        return observacion;
    }

    public void setObservacion(String observacion) {
        this.observacion = observacion;
    }

}
