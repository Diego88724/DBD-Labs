----------------------------------------
--
-- DBD, Diseño de Bases de Datos
-- Lab07. Almacenes de Datos
--
-- Author: Diego Fernandez


CREATE TABLE PRODUCTO (ProductoID Number, ProductoNombre varchar2(20), Marca varchar2(20), PRIMARY KEY (ProductoID));
CREATE TABLE CLIENTE (ClienteID Number, NombreCliente varchar2(20), Empresa varchar2(20), PRIMARY KEY (ClienteID));
CREATE TABLE COMUNIDADAUTONOMA (ComunidadID Number, NombreComunidad varchar2(20), PRIMARY KEY (ComunidadID));
CREATE TABLE VENTAS (ProductoID Number, ClienteID Number, ComunidadID Number, Unidades Number, PRIMARY KEY (ProductoID, ClienteID, ComunidadID), FOREIGN KEY (ProductoID) REFERENCES PRODUCTO(ProductoID), FOREIGN KEY (ClienteID) REFERENCES CLIENTE(ClienteID), FOREIGN KEY (ComunidadID) REFERENCES COMUNIDADAUTONOMA(ComunidadID));



