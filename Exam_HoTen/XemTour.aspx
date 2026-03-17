<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="XemTour.aspx.cs" Inherits="Exam02_DangNgocThanh.XemTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <h2>Trang xem tour</h2>
    <hr />
  
    <div class="row">
        <div class="col-md-3">
            <div class="form-group">
                <label for="ddlDiaDiem">Chọn địa điểm:</label>
                <asp:DropDownList ID="ddlDiaDiem" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDiaDiem_SelectedIndexChanged">
                </asp:DropDownList>
            </div>
        </div>
    </div>

    <div class="row" style="margin-top: 20px">
        <asp:Repeater ID="rptTours" runat="server">
            <ItemTemplate>
                <div class="col-md-4 text-center" style="margin-bottom: 30px">
                    <img src='<%# string.IsNullOrEmpty(Eval("Hinh").ToString()) ? ResolveUrl("~/Hinh_Tour/no_image.jpg") : ResolveUrl("~/Hinh_Tour/") + Eval("Hinh") %>' style="width: 250px; height: 200px; object-fit: cover" onerror="this.src='<%= ResolveUrl("~/Hinh_Tour/no_image.jpg") %>';" />
                    <br />
                    <asp:Label ID="lbTen" runat="server" Text='<%# Eval("TenTour") %>' CssClass="font-weight-bold"></asp:Label>
                    <br />
                    Giá tour 
                    <asp:Label ID="lbGia" runat="server" ForeColor="#ff6600" Text='<%# String.Format("{0:N0}đ", Convert.ToInt32(Eval("Dongia"))) %>'></asp:Label>
                    <br />
                    Số ngày  <asp:Label ID="lbSoNgay" runat="server" ForeColor="#ff6600" Text='<%# Eval("SoNgay") %>'></asp:Label>
                    Số đêm   <asp:Label ID="lbSoDem" runat="server" ForeColor="#ff6600" Text='<%# Convert.ToInt32(Eval("SoNgay")) - 1 %>'></asp:Label>
                    <br />
                    <br />
                    <a href="#" class="btn btn-primary">Đặt tour</a>
                    <a href="#" class="btn btn-success">Xem chi tiết</a>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
