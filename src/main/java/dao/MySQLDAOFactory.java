package dao;

import interfaces.SucursalInterface;
import modelos.SucursalModelo;

public class MySQLDAOFactory extends DAOFactory{
	@Override
	public SucursalInterface getSucursal() {
		return new SucursalModelo();
	}
}
