package modelo;

import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;

public class SesionDAO {

    public boolean registrarSesion(Sesion sesion) {

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {

            tx.begin();
            em.persist(sesion);
            tx.commit();

            return true;

        } catch (Exception e) {

            if (tx.isActive()) {
                tx.rollback();
            }

            System.out.println(
                    "Error registrarSesion: "
                    + e.getMessage());

            return false;

        } finally {
            em.close();
        }

    }

    public List<Sesion> listarSesiones() {

        EntityManager em = JpaUtil.getEntityManager();

        try {

            return em.createQuery(
                    "SELECT s FROM Sesion s "
                    + "ORDER BY s.idSesion",
                    Sesion.class)
                    .getResultList();

        } finally {
            em.close();
        }

    }

    public boolean eliminarSesion(int idSesion) {

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {

            tx.begin();

            Sesion sesion = em.find(
                    Sesion.class,
                    idSesion);

            if (sesion != null) {
                em.remove(sesion);
            }

            tx.commit();

            return true;

        } catch (Exception e) {

            if (tx.isActive()) {
                tx.rollback();
            }

            System.out.println(
                    "Error eliminarSesion: "
                    + e.getMessage());

            return false;

        } finally {
            em.close();
        }

    }

    public Sesion buscarSesionPorId(int idSesion) {

        EntityManager em = JpaUtil.getEntityManager();

        try {

            Sesion sesion = em.find(
                    Sesion.class,
                    idSesion);

            return sesion != null
                    ? sesion
                    : new Sesion();

        } finally {
            em.close();
        }

    }

    public boolean actualizarSesion(Sesion sesion) {

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {

            tx.begin();

            Sesion sesionExistente = em.find(
                    Sesion.class,
                    sesion.getIdSesion());

            if (sesionExistente == null) {
                tx.rollback();
                return false;
            }

            sesionExistente.setNombreSesion(
                    sesion.getNombreSesion());
            sesionExistente.setEntrenador(
                    sesion.getEntrenador());
            sesionExistente.setFechaSesion(
                    sesion.getFechaSesion());
            sesionExistente.setHoraSesion(
                    sesion.getHoraSesion());
            sesionExistente.setCapacidad(
                    sesion.getCapacidad());
            sesionExistente.setEstado(
                    sesion.getEstado());

            tx.commit();

            return true;

        } catch (Exception e) {

            if (tx.isActive()) {
                tx.rollback();
            }

            System.out.println(
                    "Error actualizarSesion: "
                    + e.getMessage());

            return false;

        } finally {
            em.close();
        }

    }

}
