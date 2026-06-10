package modelo;

import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;

public class ReservaDAO {

    public boolean registrarReserva(Reserva reserva) {

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {

            tx.begin();

            Cliente cliente = em.getReference(
                    Cliente.class,
                    reserva.getIdCliente());

            Sesion sesion = em.getReference(
                    Sesion.class,
                    reserva.getIdSesion());

            reserva.setCliente(cliente);
            reserva.setSesion(sesion);

            em.persist(reserva);
            tx.commit();

            return true;

        } catch (Exception e) {

            if (tx.isActive()) {
                tx.rollback();
            }

            System.out.println(
                    "Error registrarReserva: "
                    + e.getMessage());

            return false;

        } finally {
            em.close();
        }

    }

    public List<Reserva> listarReservas() {

        EntityManager em = JpaUtil.getEntityManager();

        try {

            return em.createQuery(
                    "SELECT r FROM Reserva r "
                    + "JOIN FETCH r.cliente c "
                    + "JOIN FETCH r.sesion s "
                    + "ORDER BY r.idReserva",
                    Reserva.class)
                    .getResultList();

        } finally {
            em.close();
        }

    }

    public boolean eliminarReserva(int idReserva) {

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {

            tx.begin();

            Reserva reserva = em.find(
                    Reserva.class,
                    idReserva);

            if (reserva != null) {
                em.remove(reserva);
            }

            tx.commit();

            return true;

        } catch (Exception e) {

            if (tx.isActive()) {
                tx.rollback();
            }

            System.out.println(
                    "Error eliminarReserva: "
                    + e.getMessage());

            return false;

        } finally {
            em.close();
        }

    }

    public Reserva buscarReservaPorId(int idReserva) {

        EntityManager em = JpaUtil.getEntityManager();

        try {

            List<Reserva> reservas = em.createQuery(
                    "SELECT r FROM Reserva r "
                    + "JOIN FETCH r.cliente c "
                    + "JOIN FETCH r.sesion s "
                    + "WHERE r.idReserva = :idReserva",
                    Reserva.class)
                    .setParameter("idReserva", idReserva)
                    .getResultList();

            return reservas.isEmpty()
                    ? new Reserva()
                    : reservas.get(0);

        } finally {
            em.close();
        }

    }

    public boolean actualizarReserva(Reserva reserva) {

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {

            tx.begin();

            Reserva reservaExistente = em.find(
                    Reserva.class,
                    reserva.getIdReserva());

            if (reservaExistente == null) {
                tx.rollback();
                return false;
            }

            Cliente cliente = em.getReference(
                    Cliente.class,
                    reserva.getIdCliente());

            Sesion sesion = em.getReference(
                    Sesion.class,
                    reserva.getIdSesion());

            reservaExistente.setCliente(cliente);
            reservaExistente.setSesion(sesion);
            reservaExistente.setFechaReserva(
                    reserva.getFechaReserva());
            reservaExistente.setEstadoReserva(
                    reserva.getEstadoReserva());
            reservaExistente.setObservacion(
                    reserva.getObservacion());

            tx.commit();

            return true;

        } catch (Exception e) {

            if (tx.isActive()) {
                tx.rollback();
            }

            System.out.println(
                    "Error actualizarReserva: "
                    + e.getMessage());

            return false;

        } finally {
            em.close();
        }

    }

}
