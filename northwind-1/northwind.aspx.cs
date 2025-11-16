using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Data.Entity;
using System.Web.UI.WebControls;
using System.Web.WebSockets;

namespace northwind_1
{
    public partial class northwind : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        NorthwindEntities_1 northwindDB = new NorthwindEntities_1();


        protected void btnConsulta1_Click(object sender, EventArgs e)
        {
            var consulta = from C in northwindDB.Categories select C;
            
            gvConsulta.DataSource = consulta.ToList();
            gvConsulta.DataBind();
        }

        protected void btnConsulta2_Click(object sender, EventArgs e)
        {
            var consulta2 = from C in northwindDB.Products select C;

            gvConsulta.DataSource = consulta2.ToList();
            gvConsulta.DataBind();
        }

        protected void btnConsulta3_Click(object sender, EventArgs e)
        {
            var consulta3 = from C in northwindDB.Customers select C;

            gvConsulta.DataSource= consulta3.ToList();
            gvConsulta.DataBind();
        }

        protected void btnConsulta4_Click(object sender, EventArgs e)
        {
            var consulta4 = from C in northwindDB.Employees select C;

            gvConsulta.DataSource = consulta4.ToList();
            gvConsulta.DataBind();
        }

        protected void btnConsulta5_Click(object sender, EventArgs e)
        {
            var consulta5 = from C in northwindDB.Orders select C;
            
            gvConsulta.DataSource = consulta5.ToList();
            gvConsulta.DataBind();
        }

        protected void btnConsultaP1_Click(object sender, EventArgs e)
        {
            var consulta6 = from C in northwindDB.Customers
                            select new
                            {
                                C.CustomerID,
                                C.ContactName,
                                Vivienda = C.Address + ", " + C.City
                            };
            gvConsulta2.DataSource= consulta6.ToList();
            gvConsulta2.DataBind();
        }

        protected void btnConsultaP2_Click(object sender, EventArgs e)
        {
            var consulta7 = from C in northwindDB.Orders
                            select new
                            {
                                CodigoOrden = C.OrderID,
                                NombreBarco = C.ShipName,
                                PuertoSalida = C.ShipCity,
                                PuertoDestino = C.ShipCountry
                            };
            gvConsulta2.DataSource =  consulta7.ToList();
            gvConsulta2.DataBind();
        }

        protected void btnConsultaP3_Click(object sender, EventArgs e)
        {
            var consulta8 = from C in northwindDB.Categories
                            select new
                            {
                                CodigoCategoria = C.CategoryID,
                                Nombre = C.CategoryName,
                                Descripcion = C.Description,
                                Imagen = C.Picture
                            };
            gvConsulta2.DataSource= consulta8.ToList();
            gvConsulta2.DataBind();
        }

        protected void btnConsultaP4_Click(object sender, EventArgs e)
        {
            var consulta9 = from C in northwindDB.Shippers
                            select new
                            {
                                CodigoTransportista = C.ShipperID,
                                NombreCompañia = C.CompanyName,
                                NumeroTelefonico = C.Phone
                            };
            gvConsulta2.DataSource = consulta9.ToList();
            gvConsulta2.DataBind();
        }

        protected void btnConsultaP5_Click(object sender, EventArgs e)
        {
            var consulta10 = from C in northwindDB.Employees
                             select new
                             {
                                 CodigoEmpleado = C.EmployeeID,
                                 NombreCompleto = C.LastName + ", " + C.FirstName,
                                 Direccion = C.Address + ", " + C.City + ", " + C.Country,
                                 Rol = C.Title,
                             };
            gvConsulta2.DataSource = consulta10.ToList();
            gvConsulta2.DataBind(); 
        }
    }
}