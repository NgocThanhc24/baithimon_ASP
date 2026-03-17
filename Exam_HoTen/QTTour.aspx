<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="QTTour.aspx.cs" Inherits="Exam02_DangNgocThanh.QTTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    
    <h2>Trang quản trị tour</h2>
    <hr />    
    
    <div class="row">
        <div class="col-md-12">
            <div class="form-inline mb-3">
                <div class="form-group mr-2">
                    <label for="txtSearch">Tên tour:</label>
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control ml-2"></asp:TextBox>
                </div>
                <asp:Button ID="btnSearch" runat="server" Text="Tra cứu" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
            </div>

            <asp:GridView ID="gvTours" runat="server" CssClass="table table-bordered" AutoGenerateColumns="False" 
                DataKeyNames="MaTour" AllowPaging="True" PageSize="5" 
                OnRowEditing="gvTours_RowEditing" OnRowDeleting="gvTours_RowDeleting" 
                OnRowUpdating="gvTours_RowUpdating" OnRowCancelingEdit="gvTours_RowCancelingEdit"
                OnPageIndexChanging="gvTours_PageIndexChanging">
                <Columns>
                    <asp:TemplateField HeaderText="STT">
                        <ItemTemplate>
                            <%# Container.DataItemIndex + 1 %>
                        </ItemTemplate>
                        <ItemStyle Width="50px" HorizontalAlign="Center" />
                    </asp:TemplateField>
                    <asp:BoundField DataField="TenTour" HeaderText="Tên tour" ReadOnly="True" />
                    <asp:TemplateField HeaderText="Đơn giá">
                        <ItemTemplate>
                            <%# String.Format("{0:N0}đ", Eval("Dongia")) %>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtDongia" runat="server" Text='<%# Eval("Dongia") %>' CssClass="form-control" Width="120px"></asp:TextBox>
                        </EditItemTemplate>
                        <ItemStyle Width="150px" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Số ngày">
                        <ItemTemplate>
                            <%# Eval("SoNgay") %>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtSoNgay" runat="server" Text='<%# Eval("SoNgay") %>' CssClass="form-control" Width="80px"></asp:TextBox>
                        </EditItemTemplate>
                        <ItemStyle Width="100px" HorizontalAlign="Center" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Thao tác">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn btn-warning btn-sm">
                                <i class="fas fa-edit"></i> Sửa
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="btn btn-danger btn-sm ml-1"
                                OnClientClick="return confirm('Bạn có chắc chắn muốn xóa tour này?');">
                                <i class="fas fa-trash"></i> Xóa
                            </asp:LinkButton>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="btn btn-success btn-sm">
                                <i class="fas fa-save"></i> Update
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="btn btn-secondary btn-sm ml-1">
                                <i class="fas fa-times"></i> Cancel
                            </asp:LinkButton>
                        </EditItemTemplate>
                        <ItemStyle Width="150px" HorizontalAlign="Center" />
                    </asp:TemplateField>
                </Columns>
                <PagerStyle CssClass="pagination" HorizontalAlign="Center" />
            </asp:GridView>
        </div>
    </div>

</asp:Content>
