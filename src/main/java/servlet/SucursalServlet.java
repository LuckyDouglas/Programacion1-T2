package servlet;
import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;

import dao.DAOFactory;
import entidades.Sucursal;
import interfaces.SucursalInterface;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SucursalServlet")
public class SucursalServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String nombre = request.getParameter("nombre");
		String region = request.getParameter("region");
		String provincia = request.getParameter("provincia");
		String distrito = request.getParameter("distrito");
		String direccion = request.getParameter("direccion");
		Date fechaRegistro = Date.valueOf(LocalDate.now());
		String gerente = request.getParameter("gerente");
		String dniGerente = request.getParameter("dniGerente");
		boolean estado = Boolean.parseBoolean(request.getParameter("estado"));

		Sucursal sucursal = new Sucursal(nombre, region, provincia, distrito, direccion, fechaRegistro, gerente, dniGerente, estado);

		DAOFactory dao = DAOFactory.getDaoFactory(DAOFactory.MYSQL);
		SucursalInterface sucursalInterface = dao.getSucursal();

		int resultado = sucursalInterface.registrar(sucursal);

		if (resultado == 1) {
			request.setAttribute("sucursales", sucursalInterface.listar());
			request.getRequestDispatcher("sucursales.jsp").forward(request, response);
		} else {
			// MENSAJE DE ERROR.
		}
	}

}