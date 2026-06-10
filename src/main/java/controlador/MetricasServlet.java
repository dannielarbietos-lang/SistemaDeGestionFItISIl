package controlador;

import java.io.IOException;
import java.util.List;
import javax.persistence.EntityManager;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.JpaUtil;

public class MetricasServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        EntityManager em = JpaUtil.getEntityManager();

        try {

            Long totalClientes = em.createQuery(
                    "SELECT COUNT(c) FROM Cliente c",
                    Long.class)
                    .getSingleResult();

            Long totalPlanes = em.createQuery(
                    "SELECT COUNT(p) FROM PlanEntrenamiento p",
                    Long.class)
                    .getSingleResult();

            Long totalSesiones = em.createQuery(
                    "SELECT COUNT(s) FROM Sesion s",
                    Long.class)
                    .getSingleResult();

            Long totalReservas = em.createQuery(
                    "SELECT COUNT(r) FROM Reserva r",
                    Long.class)
                    .getSingleResult();

            List<Object[]> reservasPorEstado =
                    em.createQuery(
                            "SELECT r.estadoReserva, COUNT(r) "
                            + "FROM Reserva r "
                            + "GROUP BY r.estadoReserva "
                            + "ORDER BY r.estadoReserva",
                            Object[].class)
                            .getResultList();

            List<Object[]> clientesPorPlan =
                    em.createQuery(
                            "SELECT COALESCE(p.nombrePlan, 'Sin plan'), COUNT(c) "
                            + "FROM Cliente c "
                            + "LEFT JOIN c.plan p "
                            + "GROUP BY p.nombrePlan "
                            + "ORDER BY p.nombrePlan",
                            Object[].class)
                            .getResultList();

            List<Object[]> sesionesPorEstado =
                    em.createQuery(
                            "SELECT s.estado, COUNT(s) "
                            + "FROM Sesion s "
                            + "GROUP BY s.estado "
                            + "ORDER BY s.estado",
                            Object[].class)
                            .getResultList();

            request.setAttribute("totalClientes", totalClientes);
            request.setAttribute("totalPlanes", totalPlanes);
            request.setAttribute("totalSesiones", totalSesiones);
            request.setAttribute("totalReservas", totalReservas);

            request.setAttribute("reservasEstadoLabels",
                    toJsonLabels(reservasPorEstado));
            request.setAttribute("reservasEstadoData",
                    toJsonValues(reservasPorEstado));

            request.setAttribute("clientesPlanLabels",
                    toJsonLabels(clientesPorPlan));
            request.setAttribute("clientesPlanData",
                    toJsonValues(clientesPorPlan));

            request.setAttribute("sesionesEstadoLabels",
                    toJsonLabels(sesionesPorEstado));
            request.setAttribute("sesionesEstadoData",
                    toJsonValues(sesionesPorEstado));

            request.getRequestDispatcher(
                    "WEB-INF/jsp/metricas.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            System.out.println(
                    "Error cargarMetricas: "
                    + e.getMessage());

            request.getRequestDispatcher(
                    "WEB-INF/jsp/error.jsp")
                    .forward(request, response);

        } finally {

            em.close();

        }

    }

    private String toJsonLabels(List<Object[]> rows) {

        StringBuilder json = new StringBuilder("[");

        for (int i = 0; i < rows.size(); i++) {

            if (i > 0) {
                json.append(",");
            }

            Object label = rows.get(i)[0];
            json.append("\"")
                    .append(escapeJson(
                            label != null
                                    ? label.toString()
                                    : "Sin definir"))
                    .append("\"");

        }

        json.append("]");

        return json.toString();

    }

    private String toJsonValues(List<Object[]> rows) {

        StringBuilder json = new StringBuilder("[");

        for (int i = 0; i < rows.size(); i++) {

            if (i > 0) {
                json.append(",");
            }

            json.append(rows.get(i)[1]);

        }

        json.append("]");

        return json.toString();

    }

    private String escapeJson(String text) {

        return text.replace("\\", "\\\\")
                .replace("\"", "\\\"");

    }

}
