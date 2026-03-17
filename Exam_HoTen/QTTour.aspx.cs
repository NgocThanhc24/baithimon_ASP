using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Exam02_DangNgocThanh.Models;

namespace Exam02_DangNgocThanh
{
    public partial class QTTour : System.Web.UI.Page
    {
        private TourDAO tourDAO = new TourDAO();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTours();
            }
        }

        private void LoadTours()
        {
            try
            {
                List<Tour> dsTour = tourDAO.getAll();
                gvTours.DataSource = dsTour;
                gvTours.DataBind();
            }
            catch (Exception ex)
            {
                Response.Write("Lỗi khi tải tour: " + ex.Message);
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            try
            {
                string searchText = txtSearch.Text.Trim();
                if (!string.IsNullOrEmpty(searchText))
                {
                    List<Tour> dsTour = tourDAO.getTheoTen(searchText);
                    if (dsTour.Count == 0)
                    {
                        Response.Write("<script>alert('Không có tour thỏa điều kiện');</script>");
                        LoadTours();
                    }
                    else
                    {
                        gvTours.DataSource = dsTour;
                        gvTours.DataBind();
                    }
                }
                else
                {
                    LoadTours();
                }
            }
            catch (Exception ex)
            {
                Response.Write("Lỗi khi tìm kiếm: " + ex.Message);
            }
        }

        protected void gvTours_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvTours.EditIndex = e.NewEditIndex;
            LoadTours();
        }

        protected void gvTours_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                // Lấy mã tour từ DataKey
                int maTour = Convert.ToInt32(gvTours.DataKeys[e.RowIndex].Value);
                
                // Lấy controls từ row đang edit
                TextBox txtDongia = (TextBox)gvTours.Rows[e.RowIndex].FindControl("txtDongia");
                TextBox txtSoNgay = (TextBox)gvTours.Rows[e.RowIndex].FindControl("txtSoNgay");
                
                // Tạo object tour với dữ liệu mới
                Tour tour = new Tour
                {
                    MaTour = maTour,
                    Dongia = int.Parse(txtDongia.Text.Trim()),
                    SoNgay = int.Parse(txtSoNgay.Text.Trim())
                };
                
                // Cập nhật vào database
                int result = tourDAO.Update(tour);
                
                if (result > 0)
                {
                    Response.Write("<script>alert('Cập nhật tour thành công!');</script>");
                }
                else
                {
                    Response.Write("<script>alert('Cập nhật tour thất bại!');</script>");
                }
                
                // Thoát chế độ edit và tải lại dữ liệu
                gvTours.EditIndex = -1;
                LoadTours();
            }
            catch (Exception ex)
            {
                Response.Write("Lỗi khi cập nhật: " + ex.Message);
            }
        }

        protected void gvTours_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvTours.EditIndex = -1;
            LoadTours();
        }

        protected void gvTours_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int maTour = Convert.ToInt32(gvTours.DataKeys[e.RowIndex].Value);
                Tour tour = new Tour { MaTour = maTour };
                int result = tourDAO.Delete(tour);
                
                if (result > 0)
                {
                    Response.Write("<script>alert('Xóa tour thành công!');</script>");
                    LoadTours();
                }
                else
                {
                    Response.Write("<script>alert('Xóa tour thất bại!');</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write("Lỗi khi xóa: " + ex.Message);
            }
        }

        protected void gvTours_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvTours.PageIndex = e.NewPageIndex;
            LoadTours();
        }
    }
}