package modelo;

import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;

public class ClienteDAO {

    public boolean registrarCliente(Cliente cliente) {

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {

            tx.begin();

            if (cliente.getIdPlan() > 0) {
                PlanEntrenamiento plan = em.getReference(
                        PlanEntrenamiento.class,
                        cliente.getIdPlan());
                cliente.setPlan(plan);
            }

            em.persist(cliente);
            tx.commit();

            return true;

        } catch (Exception e) {

            if (tx.isActive()) {
                tx.rollback();
            }

            System.out.println(
                    "Error registrarCliente: "
                    + e.getMessage());

            return false;

        } finally {
            em.close();
        }

    }

    public List<Cliente> listarClientes() {

        EntityManager em = JpaUtil.getEntityManager();

        try {

            return em.createQuery(
                    "SELECT c FROM Cliente c "
                    + "LEFT JOIN FETCH c.plan "
                    + "ORDER BY c.idCliente",
                    Cliente.class)
                    .getResultList();

        } finally {
            em.close();
        }

    }

    public boolean eliminarCliente(int idCliente) {

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {

            tx.begin();

            Cliente cliente = em.find(
                    Cliente.class,
                    idCliente);

            if (cliente != null) {
                em.remove(cliente);
            }

            tx.commit();

            return true;

        } catch (Exception e) {

            if (tx.isActive()) {
                tx.rollback();
            }

            System.out.println(
                    "Error eliminarCliente: "
                    + e.getMessage());

            return false;

        } finally {
            em.close();
        }

    }

    public Cliente buscarClientePorId(int idCliente) {

        EntityManager em = JpaUtil.getEntityManager();

        try {

            List<Cliente> clientes = em.createQuery(
                    "SELECT c FROM Cliente c "
                    + "LEFT JOIN FETCH c.plan "
                    + "WHERE c.idCliente = :idCliente",
                    Cliente.class)
                    .setParameter("idCliente", idCliente)
                    .getResultList();

            return clientes.isEmpty()
                    ? new Cliente()
                    : clientes.get(0);

        } finally {
            em.close();
        }

    }

    public boolean actualizarCliente(Cliente cliente) {

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {

            tx.begin();

            Cliente clienteExistente = em.find(
                    Cliente.class,
                    cliente.getIdCliente());

            if (clienteExistente == null) {
                tx.rollback();
                return false;
            }

            clienteExistente.setNombre(cliente.getNombre());
            clienteExistente.setApellido(cliente.getApellido());
            clienteExistente.setCorreo(cliente.getCorreo());
            clienteExistente.setTelefono(cliente.getTelefono());
            clienteExistente.setFechaRegistro(
                    cliente.getFechaRegistro());
            clienteExistente.setEstado(cliente.getEstado());

            if (cliente.getIdPlan() > 0) {
                PlanEntrenamiento plan = em.getReference(
                        PlanEntrenamiento.class,
                        cliente.getIdPlan());
                clienteExistente.setPlan(plan);
            } else {
                clienteExistente.setPlan(null);
            }

            tx.commit();

            return true;

        } catch (Exception e) {

            if (tx.isActive()) {
                tx.rollback();
            }

            System.out.println(
                    "Error actualizarCliente: "
                    + e.getMessage());

            return false;

        } finally {
            em.close();
        }

    }

}
