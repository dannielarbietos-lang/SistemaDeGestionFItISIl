package modelo;

import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;

public class PlanEntrenamientoDAO {

    public boolean registrarPlan(PlanEntrenamiento plan) {

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {

            tx.begin();
            em.persist(plan);
            tx.commit();

            return true;

        } catch (Exception e) {

            if (tx.isActive()) {
                tx.rollback();
            }

            System.out.println(
                    "Error registrarPlan: "
                    + e.getMessage());

            return false;

        } finally {
            em.close();
        }

    }

    public List<PlanEntrenamiento> listarPlanes() {

        EntityManager em = JpaUtil.getEntityManager();

        try {

            return em.createQuery(
                    "SELECT p FROM PlanEntrenamiento p "
                    + "ORDER BY p.idPlan",
                    PlanEntrenamiento.class)
                    .getResultList();

        } finally {
            em.close();
        }

    }

    public boolean eliminarPlan(int idPlan) {

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {

            tx.begin();

            PlanEntrenamiento plan = em.find(
                    PlanEntrenamiento.class,
                    idPlan);

            if (plan != null) {
                em.remove(plan);
            }

            tx.commit();

            return true;

        } catch (Exception e) {

            if (tx.isActive()) {
                tx.rollback();
            }

            System.out.println(
                    "Error eliminarPlan: "
                    + e.getMessage());

            return false;

        } finally {
            em.close();
        }

    }

    public PlanEntrenamiento buscarPlanPorId(int idPlan) {

        EntityManager em = JpaUtil.getEntityManager();

        try {

            PlanEntrenamiento plan = em.find(
                    PlanEntrenamiento.class,
                    idPlan);

            return plan != null
                    ? plan
                    : new PlanEntrenamiento();

        } finally {
            em.close();
        }

    }

    public boolean actualizarPlan(PlanEntrenamiento plan) {

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {

            tx.begin();

            PlanEntrenamiento planExistente = em.find(
                    PlanEntrenamiento.class,
                    plan.getIdPlan());

            if (planExistente == null) {
                tx.rollback();
                return false;
            }

            planExistente.setNombrePlan(plan.getNombrePlan());
            planExistente.setDescripcion(plan.getDescripcion());
            planExistente.setDuracionSemanas(
                    plan.getDuracionSemanas());
            planExistente.setPrecio(plan.getPrecio());
            planExistente.setEstado(plan.getEstado());

            tx.commit();

            return true;

        } catch (Exception e) {

            if (tx.isActive()) {
                tx.rollback();
            }

            System.out.println(
                    "Error actualizarPlan: "
                    + e.getMessage());

            return false;

        } finally {
            em.close();
        }

    }

}
