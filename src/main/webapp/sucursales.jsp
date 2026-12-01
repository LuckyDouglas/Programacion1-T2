<%@page import="entidades.Sucursal"%>
<%@page import="dao.DAOFactory"%>
<%@page import="interfaces.SucursalInterface"%>
<%@page import="java.util.List"%>
<%@page import="java.time.LocalDate"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Bembos - Gestión de Sucursales</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f4f5f8;
        }
        .navbar-bembos {
            background-color: #2b124c;
        }
        .brand-accent {
            color: #ffc107;
            font-weight: 700;
        }
        .card {
            border: none;
            border-radius: 12px;
        }
        .table th {
            font-size: 0.85rem;
            white-space: nowrap;
        }
        .table td {
            font-size: 0.9rem;
            vertical-align: middle;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-dark navbar-bembos shadow-sm mb-4">
    <div class="container-fluid px-4">
        <span class="navbar-brand mb-0 h1">
            <span class="brand-accent">BEMBOS</span> | Gestión Nacional de Sucursales
        </span>
        <span class="text-light small">Fecha del sistema: <%= LocalDate.now() %></span>
    </div>
</nav>

<div class="container-fluid px-4 pb-5">
	<%
        List<Sucursal> lista = (List<Sucursal>) request.getAttribute("sucursales");
        if (lista == null) {
            DAOFactory dao = DAOFactory.getDaoFactory(DAOFactory.MYSQL);
            SucursalInterface sucursalInterface = dao.getSucursal();
            lista = sucursalInterface.listar();
        }
    %>

    <div class="row g-4">

        <!-- FORMULARIO DE REGISTRO -->
        <div class="col-lg-5">
            <div class="card p-4 shadow-sm">
                <h5 class="mb-3 fw-bold">Registrar Nueva Sucursal</h5>

                <form method="post" action="SucursalServlet">
                    <div class="mb-3">
                        <label class="form-label">Nombre de la sucursal *</label>
                        <input name="nombre" type="text" class="form-control" placeholder="Ej. Bembos San Juan de Lurigancho" required>
                    </div>

                    <div class="row g-2 mb-3">
                        <div class="col-md-4">
                            <label class="form-label">Región *</label>
                            <input name="region" type="text" class="form-control" placeholder="Lima" required>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Provincia *</label>
                            <input name="provincia" type="text" class="form-control" placeholder="Lima" required>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Distrito *</label>
                            <input name="distrito" type="text" class="form-control" placeholder="Miraflores" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Dirección *</label>
                        <input name="direccion" type="text" class="form-control" placeholder="Av. / Jr. / Calle y número" required>
                    </div>

                    <div class="row g-2 mb-3">
                        <div class="col-md-7">
                            <label class="form-label">Gerente asignado *</label>
                            <input name="gerente" type="text" class="form-control" placeholder="Nombres y apellidos" required>
                        </div>
                        <div class="col-md-5">
                            <label class="form-label">DNI del gerente *</label>
                            <input name="dniGerente" type="text" class="form-control" maxlength="8" pattern="[0-9]{8}" placeholder="8 dígitos" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Estado de sucursal *</label>
                        <select name="estado" class="form-select" required>
                            <option value="true" selected>Abierto</option>
                            <option value="false">Cerrado</option>
                        </select>
                    </div>

                    <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                        <button type="reset" class="btn btn-outline-secondary">Limpiar</button>
                        <button type="submit" class="btn btn-primary px-4">Registrar</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- LISTADO DE SUCURSALES -->
        <div class="col-lg-7">
            <div class="card p-4 shadow-sm">
                <h5 class="mb-3 fw-bold">Sucursales Registradas</h5>

                <div class="table-responsive">
                    <table class="table table-hover table-bordered align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>Sucursal</th>
                                <th>Ubicación</th>
                                <th>Dirección</th>
                                <th>Fecha Reg.</th>
                                <th>Gerente</th>
                                <th>DNI</th>
                                <th>Estado</th>
                            </tr>
                        </thead>
                        <tbody>
                        <%
                            if (lista != null && !lista.isEmpty()) {
                                for (Sucursal s : lista) {
                        %>
                            <tr>
                                <td><%= s.getId() %></td>
                                <td class="fw-semibold"><%= s.getNombre() %></td>
                                <td><%= s.getDistrito() %>, <%= s.getProvincia() %> (<%= s.getRegion() %>)</td>
                                <td><%= s.getDireccion() %></td>
                                <td><%= s.getFechaRegistro() %></td>
                                <td><%= s.getGerente() %></td>
                                <td><%= s.getDniGerente() %></td>
                                <td>
                                    <% if (s.isEstado()) { %>
                                        <span class="badge bg-success">Abierto</span>
                                    <% } else { %>
                                        <span class="badge bg-secondary">Cerrado</span>
                                    <% } %>
                                </td>
                            </tr>
                        <%
                                }
                            }
                        %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>