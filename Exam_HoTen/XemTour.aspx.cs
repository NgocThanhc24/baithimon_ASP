using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Exam02_DangNgocThanh.Models;

namespace Exam02_DangNgocThanh
{
    public partial class XemTour : System.Web.UI.Page
    {
        private TourDAO tourDAO = new TourDAO();
        private DiaDiemDAO diaDiemDAO = new DiaDiemDAO();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDiaDiem();
                LoadTours();
            }
        }

        private void LoadDiaDiem()
        {
            try
            {
                List<DiaDiem> dsDiaDiem = diaDiemDAO.getAll();
                
                ddlDiaDiem.Items.Clear();
                ddlDiaDiem.Items.Add(new ListItem("-- Tất cả địa điểm --", "0"));
                
                foreach (DiaDiem dd in dsDiaDiem)
                {
                    ddlDiaDiem.Items.Add(new ListItem(dd.TenDiaDiem, dd.MDD.ToString()));
                }
            }
            catch (Exception ex)
            {
                // Xử lý lỗi - có thể hiển thị thông báo
                Response.Write("Lỗi khi tải địa điểm: " + ex.Message);
            }
        }

        private void LoadTours()
        {
            try
            {
                List<Tour> dsTour = new List<Tour>();
                int selectedMDD;

                // Try to parse the selected value, default to 0 if fails
                if (!int.TryParse(ddlDiaDiem.SelectedValue, out selectedMDD))
                {
                    selectedMDD = 0;
                }

                if (selectedMDD == 0)
                {
                    dsTour = tourDAO.getAll();
                }
                else
                {
                    dsTour = tourDAO.getByDiaDiem(selectedMDD);
                }

                rptTours.DataSource = dsTour;
                rptTours.DataBind();
            }
            catch (Exception ex)
            {
                // Xử lý lỗi - có thể hiển thị thông báo
                Response.Write("Lỗi khi tải tour: " + ex.Message);
            }
        }

        protected void ddlDiaDiem_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadTours();
        }
    }
}