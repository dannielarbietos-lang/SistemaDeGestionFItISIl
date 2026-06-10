package controlador;

import modelo.Sesion;
import modelo.SesionDAO;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class SesionServlet extends HttpServlet {

    SesionDAO dao = new SesionDAO();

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

                listarSesiones(request, response);
                break;

            case "nuevo":

                request.getRequestDispatcher(
                        "WEB-INF/jsp/registrar_sesion.jsp")
                        .forward(request, response);

                break;

            case "eliminar":

                eliminarSesion(request, response);
                break;

            case "editar":

                mostrarSesion(request, response);
                break;

            default:

                listarSesiones(request, response);
                break;
        }

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion.equals("registrar")) {

            registrarSesion(request, response);

        } else if (accion.equals("actualizar")) {

            actualizarSesion(request, response);

        }

    }

    // LISTAR SESIONES
    private void listarSesiones(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Sesion> lista = dao.listarSesiones();

        request.setAttribute("listaSesiones", lista);

        request.getRequestDispatcher(
                "WEB-INF/jsp/lista_sesiones.jsp")
                .forward(request, response);

    }

    // REGISTRAR SESION
    private void registrarSesion(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Sesion sesion = new Sesion();

        sesion.setNombreSesion(
                request.getParameter("nombreSesion"));

        sesion.setEntrenador(
                request.getParameter("entrenador"));

        sesion.setFechaSesion(
                request.getParameter("fechaSesion"));

        sesion.setHoraSesion(
                request.getParameter("horaSesion"));

        sesion.setCapacidad(
                Integer.parseInt(
                        request.getParameter("capacidad")));

        sesion.setEstado(
                request.getParameter("estado"));

        boolean resultado =
                dao.registrarSesion(sesion);

        if (resultado) {

            response.sendRedirect("sesiones");

        } else {

            request.getRequestDispatcher(
                    "WEB-INF/jsp/error.jsp")
                    .forward(request, response);

        }

    }

    // ELIMINAR SESION
    private void eliminarSesion(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int idSesion = Integer.parseInt(
                request.getParameter("id"));

        dao.eliminarSesion(idSesion);

        response.sendRedirect("sesiones");

    }

    // MOSTRAR SESION
    private void mostrarSesion(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int idSesion = Integer.parseInt(
                request.getParameter("id"));

        Sesion sesion =
                dao.buscarSesionPorId(idSesion);

        request.setAttribute("sesion", sesion);

        request.getRequestDispatcher(
                "WEB-INF/jsp/editar_sesion.jsp")
                .forward(request, response);

    }

    // ACTUALIZAR SESION
    private void actualizarSesion(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Sesion sesion = new Sesion();

        sesion.setIdSesion(
                Integer.parseInt(
                        request.getParameter("idSesion")));

        sesion.setNombreSesion(
                request.getParameter("nombreSesion"));

        sesion.setEntrenador(
                request.getParameter("entrenador"));

        sesion.setFechaSesion(
                request.getParameter("fechaSesion"));

        sesion.setHoraSesion(
                request.getParameter("horaSesion"));

        sesion.setCapacidad(
                Integer.parseInt(
                        request.getParameter("capacidad")));

        sesion.setEstado(
                request.getParameter("estado"));

        dao.actualizarSesion(sesion);

        response.sendRedirect("sesiones");

    }

}