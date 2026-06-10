package controlador;

import modelo.Cliente;
import modelo.ClienteDAO;

import modelo.Reserva;
import modelo.ReservaDAO;

import modelo.Sesion;
import modelo.SesionDAO;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ReservaServlet extends HttpServlet {

    ReservaDAO dao = new ReservaDAO();

    ClienteDAO clienteDAO = new ClienteDAO();

    SesionDAO sesionDAO = new SesionDAO();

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

                listarReservas(request, response);
                break;

            case "nuevo":

                mostrarFormularioReserva(request, response);
                break;

            case "editar":

                mostrarEditarReserva(request, response);
                break;

            case "eliminar":

                eliminarReserva(request, response);
                break;

            default:

                listarReservas(request, response);
                break;

        }

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("registrar".equals(accion)) {

            registrarReserva(request, response);

        } else if ("actualizar".equals(accion)) {

            actualizarReserva(request, response);

        }

    }

    // LISTAR RESERVAS
    private void listarReservas(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Reserva> lista =
                dao.listarReservas();

        request.setAttribute(
                "listaReservas",
                lista);

        request.getRequestDispatcher(
                "WEB-INF/jsp/lista_reservas.jsp")
                .forward(request, response);

    }

    // MOSTRAR FORMULARIO NUEVO
    private void mostrarFormularioReserva(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Cliente> listaClientes =
                clienteDAO.listarClientes();

        List<Sesion> listaSesiones =
                sesionDAO.listarSesiones();

        request.setAttribute(
                "listaClientes",
                listaClientes);

        request.setAttribute(
                "listaSesiones",
                listaSesiones);

        request.getRequestDispatcher(
                "WEB-INF/jsp/registrar_reserva.jsp")
                .forward(request, response);

    }

    // MOSTRAR FORMULARIO EDITAR
    private void mostrarEditarReserva(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int idReserva = Integer.parseInt(
                request.getParameter("id"));

        Reserva reserva =
                dao.buscarReservaPorId(
                        idReserva);

        request.setAttribute(
                "reserva",
                reserva);

        request.setAttribute(
                "listaClientes",
                clienteDAO.listarClientes());

        request.setAttribute(
                "listaSesiones",
                sesionDAO.listarSesiones());

        request.getRequestDispatcher(
                "WEB-INF/jsp/editar_reserva.jsp")
                .forward(request, response);

    }

    // REGISTRAR RESERVA
    private void registrarReserva(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Reserva reserva = new Reserva();

        reserva.setIdCliente(
                Integer.parseInt(
                        request.getParameter("idCliente")));

        reserva.setIdSesion(
                Integer.parseInt(
                        request.getParameter("idSesion")));

        reserva.setFechaReserva(
                request.getParameter("fechaReserva"));

        reserva.setEstadoReserva(
                request.getParameter("estadoReserva"));

        reserva.setObservacion(
                request.getParameter("observacion"));

        boolean resultado =
                dao.registrarReserva(reserva);

        if (resultado) {

            response.sendRedirect("reservas");

        } else {

            request.getRequestDispatcher(
                    "WEB-INF/jsp/error.jsp")
                    .forward(request, response);

        }

    }

    // ACTUALIZAR RESERVA
    private void actualizarReserva(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        Reserva reserva = new Reserva();

        reserva.setIdReserva(
                Integer.parseInt(
                        request.getParameter("idReserva")));

        reserva.setIdCliente(
                Integer.parseInt(
                        request.getParameter("idCliente")));

        reserva.setIdSesion(
                Integer.parseInt(
                        request.getParameter("idSesion")));

        reserva.setFechaReserva(
                request.getParameter("fechaReserva"));

        reserva.setEstadoReserva(
                request.getParameter("estadoReserva"));

        reserva.setObservacion(
                request.getParameter("observacion"));

        dao.actualizarReserva(reserva);

        response.sendRedirect("reservas");

    }

    // ELIMINAR RESERVA
    private void eliminarReserva(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int idReserva = Integer.parseInt(
                request.getParameter("id"));

        dao.eliminarReserva(idReserva);

        response.sendRedirect("reservas");

    }

}