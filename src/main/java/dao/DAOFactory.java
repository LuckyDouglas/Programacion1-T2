package dao;

import interfaces.SucursalInterface;

public abstract class DAOFactory {

	public static final int MYSQL = 1;
	public static final int SQLSERVER = 2;
	public static final int ORACLE = 3;
	public static final int AZURE_COSMOS = 4;
	
	public abstract SucursalInterface getSucursal();
	
	public static DAOFactory getDaoFactory(int tipo) {
		switch (tipo) {
		case MYSQL: return new MySQLDAOFactory();
		case SQLSERVER: return null;
		case ORACLE: return null;
		case AZURE_COSMOS: return null;	
		default: return null;
		}
	}
}
