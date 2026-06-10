package controlador;

import modelo.PlanEntrenamiento;
import modelo.PlanEntrenamientoDAO;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class PlanEntrenamientoServlet extends HttpServlet {

    PlanEntrenamientoDAO dao =
            new PlanEntrenamientoDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null) {
            accion = "listar";
        }

        switch (accion) {

            case "listar":

                listarPlanes(request, response);
                break;

            case "nuevo":

                request.getRequestDispatcher(
                        "WEB-INF/jsp/registrar_plan.jsp")
                        .forward(request, response);

                break;

            case "eliminar":

                eliminarPlan(request, response);
                break;

            case "editar":

                mostrarPlan(request, response);
                break;

            default:

                listarPlanes(request, response);
                break;
        }

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion.equals("registrar")) {

            registrarPlan(request, response);

        } else if (accion.equals("actualizar")) {

            actualizarPlan(request, response);

        }

    }

    // LISTAR PLANES
    private void listarPlanes(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<PlanEntrenamiento> lista =
                dao.listarPlanes();

        request.setAttribute("listaPlanes", lista);

        request.getRequestDispatcher(
                "WEB-INF/jsp/lista_planes.jsp")
                .forward(request, response);

    }

    // REGISTRAR PLAN
    private void registrarPlan(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        PlanEntrenamiento plan =
                new PlanEntrenamiento();

        plan.setNombrePlan(
                request.getParameter("nombrePlan"));

        plan.setDescripcion(
                request.getParameter("descripcion"));

        plan.setDuracionSemanas(
                Integer.parseInt(
                        request.getParameter(
                                "duracionSemanas")));

        plan.setPrecio(
                Double.parseDouble(
                        request.getParameter("precio")));

        plan.setEstado(
                request.getParameter("estado"));

        boolean resultado =
                dao.registrarPlan(plan);

        if (resultado) {

            response.sendRedirect("planes");

        } else {

            request.getRequestDispatcher(
                    "WEB-INF/jsp/error.jsp")
                    .forward(request, response);

        }

    }

    // ELIMINAR PLAN
    private void eliminarPlan(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int idPlan = Integer.parseInt(
                request.getParameter("id"));

        dao.eliminarPlan(idPlan);

        response.sendRedirect("planes");

    }

    // MOSTRAR PLAN
    private void mostrarPlan(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int idPlan = Integer.parseInt(
                request.getParameter("id"));

        PlanEntrenamiento plan =
                dao.buscarPlanPorId(idPlan);

        request.setAttribute("plan", plan);

        request.getRequestDispatcher(
                "WEB-INF/jsp/editar_plan.jsp")
                .forward(request, response);

    }

    // ACTUALIZAR PLAN
    private void actualizarPlan(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        PlanEntrenamiento plan =
                new PlanEntrenamiento();

        plan.setIdPlan(
                Integer.parseInt(
                        request.getParameter("idPlan")));

        plan.setNombrePlan(
                request.getParameter("nombrePlan"));

        plan.setDescripcion(
                request.getParameter("descripcion"));

        plan.setDuracionSemanas(
                Integer.parseInt(
                        request.getParameter(
                                "duracionSemanas")));

        plan.setPrecio(
                Double.parseDouble(
                        request.getParameter("precio")));

        plan.setEstado(
                request.getParameter("estado"));

        dao.actualizarPlan(plan);

        response.sendRedirect("planes");

    }

}