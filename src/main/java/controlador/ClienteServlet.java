package controlador;

import modelo.Cliente;
import modelo.ClienteDAO;
import modelo.PlanEntrenamiento;
import modelo.PlanEntrenamientoDAO;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ClienteServlet extends HttpServlet {

    ClienteDAO dao = new ClienteDAO();
PlanEntrenamientoDAO planDAO =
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

                listarClientes(request, response);
                break;

            case "nuevo":

        mostrarFormularioCliente(
            request,
            response);

    break;

            case "eliminar":

                eliminarCliente(request, response);
                break;

            case "editar":

                mostrarCliente(request, response);
                break;

            default:

                listarClientes(request, response);
                break;
        }

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion.equals("registrar")) {

            registrarCliente(request, response);

        } else if (accion.equals("actualizar")) {

            actualizarCliente(request, response);

        }

    }

    // LISTAR CLIENTES
    private void listarClientes(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Cliente> lista = dao.listarClientes();

        request.setAttribute("listaClientes", lista);

        request.getRequestDispatcher(
                "WEB-INF/jsp/lista_clientes.jsp")
                .forward(request, response);

    }

    // MOSTRAR FORMULARIO CLIENTE
private void mostrarFormularioCliente(
        HttpServletRequest request,
        HttpServletResponse response)
        throws ServletException, IOException {

    List<PlanEntrenamiento> listaPlanes =
            planDAO.listarPlanes();

    request.setAttribute(
            "listaPlanes",
            listaPlanes);

    request.getRequestDispatcher(
            "WEB-INF/jsp/registrar_cliente.jsp")
            .forward(request, response);

}
    
    
    // REGISTRAR CLIENTE
    private void registrarCliente(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Cliente cliente = new Cliente();

        cliente.setNombre(
                request.getParameter("nombre"));

        cliente.setApellido(
                request.getParameter("apellido"));

        cliente.setCorreo(
                request.getParameter("correo"));

        cliente.setTelefono(
                request.getParameter("telefono"));

        cliente.setFechaRegistro(
                request.getParameter("fechaRegistro"));

        cliente.setEstado(
                request.getParameter("estado"));
        cliente.setIdPlan(
        Integer.parseInt(
                request.getParameter("idPlan")));

        boolean resultado =
                dao.registrarCliente(cliente);

        if (resultado) {

            response.sendRedirect("clientes");

        } else {

            request.getRequestDispatcher(
                    "WEB-INF/jsp/error.jsp")
                    .forward(request, response);

        }

    }

    // ELIMINAR CLIENTE
    private void eliminarCliente(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int idCliente = Integer.parseInt(
                request.getParameter("id"));

        dao.eliminarCliente(idCliente);

        response.sendRedirect("clientes");

    }

    // MOSTRAR CLIENTE
private void mostrarCliente(
        HttpServletRequest request,
        HttpServletResponse response)
        throws ServletException, IOException {

    int idCliente = Integer.parseInt(
            request.getParameter("id"));

    Cliente cliente =
            dao.buscarClientePorId(idCliente);

    List<PlanEntrenamiento> listaPlanes =
            planDAO.listarPlanes();

    request.setAttribute("cliente", cliente);

    request.setAttribute(
            "listaPlanes",
            listaPlanes);

    request.getRequestDispatcher(
            "WEB-INF/jsp/editar_cliente.jsp")
            .forward(request, response);

}

    // ACTUALIZAR CLIENTE
    private void actualizarCliente(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Cliente cliente = new Cliente();

        cliente.setIdCliente(
                Integer.parseInt(
                        request.getParameter("idCliente")));

        cliente.setNombre(
                request.getParameter("nombre"));

        cliente.setApellido(
                request.getParameter("apellido"));

        cliente.setCorreo(
                request.getParameter("correo"));

        cliente.setTelefono(
                request.getParameter("telefono"));

        cliente.setFechaRegistro(
                request.getParameter("fechaRegistro"));

        cliente.setEstado(
                request.getParameter("estado"));
        cliente.setIdPlan(
        Integer.parseInt(
                request.getParameter("idPlan")));

        dao.actualizarCliente(cliente);

        response.sendRedirect("clientes");

    }

}