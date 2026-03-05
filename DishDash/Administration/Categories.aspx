<%@ Page Title="Manage Categories - DishDash" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="DishDash.Categories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<style type="text/css">

    .panel-header {
        background-color: #2f3542;
        color: #ffa502;
        padding: 10px 20px;
        border-radius: 12px;
        margin-top: 15px;
        display: flex;
        align-items: center;
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
    }

    .panel-title {
        font-size: 18px;
        font-weight: 800;
        text-transform: uppercase;
        letter-spacing: 1px;
        flex-grow: 1;
        margin-left: 15px;
    }

    .btn-toggle {
        background-color: #57606f;
        color: white;
        border: none;
        border-radius: 6px;
        width: 35px;
        height: 35px;
        cursor: pointer;
        font-weight: bold;
        transition: 0.3s;
    }

    .btn-toggle:hover {
        background-color: #ffa502;
        color: #2f3542;
    }

    .admin-datalist {
        width: 100%;
        margin-top: 10px;
        background: white;
        border-radius: 12px;
        overflow: hidden;
    }

    .list-item-table {
        width: 100%;
        padding: 10px 20px;
        border-bottom: 1px solid #f1f2f6;
    }

    .category-name {
        font-weight: 600;
        color: #2f3542;
        font-size: 15px;
    }

    .action-icon {
        height: 30px;
        width: 30px;
        transition: transform 0.2s;
    }

    .action-icon:hover {
        transform: scale(1.1);
    }

    .form-table {
        width: 100%;
        padding: 20px;
        background: #fff;
        border-radius: 0 0 12px 12px;
    }

    .form-label {
        font-weight: 700;
        color: #57606f;
        width: 30%;
        text-align: right;
        padding-right: 15px;
        font-size: 13px;
    }

    .form-input {
        width: 90%;
        padding: 8px 12px;
        border: 1px solid #dcdde1;
        border-radius: 6px;
    }

    .btn-add {
        background-color: #ffa502;
        color: #2f3542;
        font-weight: 800;
        border: none;
        padding: 10px 25px;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn-add:hover {
        background-color: #ff7f50;
        transform: translateY(-2px);
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <asp:Panel ID="PanelHeader1" runat="server" CssClass="panel-header">
        <asp:Button ID="btnShowList" runat="server" CssClass="btn-toggle" Text="+" OnClick="btnShowList_Click" />
        <asp:Button ID="btnHideList" runat="server" CssClass="btn-toggle" Text="-" OnClick="btnHideList_Click" style="margin-left:5px;" />
        <span class="panel-title">Category List</span>
    </asp:Panel>
    
    <asp:Panel ID="PanelList" runat="server">
        <asp:DataList ID="dlCategories" runat="server" CssClass="admin-datalist">
            <ItemTemplate>
                <table class="list-item-table">
                    <tr>
                        <td class="category-name">
                            <asp:Label ID="lblCatName" runat="server" Text='<%# Eval("CategoryName") %>'></asp:Label>
                        </td>
                        <td style="text-align: right; width: 50px;">
                            <a href='<%# "Categories.aspx?CategoryID=" + Eval("CategoryID") + "&process=delete" %>'>
                                <asp:Image ID="imgDelete" runat="server" ImageUrl="~/Icons/delete.png" CssClass="action-icon" ToolTip="Delete" />
                            </a>
                        </td>
                        <td style="text-align: right; width: 50px;">
                            <a href='<%# "CategoryAdminDetail.aspx?CategoryID=" + Eval("CategoryID") %>'>
                                <asp:Image ID="imgEdit" runat="server" ImageUrl="~/Icons/edit.png" CssClass="action-icon" ToolTip="Edit" />
                            </a>
                        </td>
                    </tr>
                </table>
            </ItemTemplate>
        </asp:DataList>
    </asp:Panel>

    <asp:Panel ID="PanelHeader2" runat="server" CssClass="panel-header">
        <asp:Button ID="btnShowAdd" runat="server" CssClass="btn-toggle" Text="+" OnClick="btnShowAdd_Click" />
        <asp:Button ID="btnHideAdd" runat="server" CssClass="btn-toggle" Text="-" OnClick="btnHideAdd_Click" style="margin-left:5px;" />
        <span class="panel-title">Add New Category</span>
    </asp:Panel>

    <asp:Panel ID="PanelAdd" runat="server">
        <table class="form-table">
            <tr>
                <td class="form-label">Category Name:</td>
                <td><asp:TextBox ID="txtCategoryName" runat="server" CssClass="form-input" placeholder="e.g. Desserts"></asp:TextBox></td>
            </tr>
            <tr>
                <td></td>
                <td style="padding-top: 15px;">
                    <asp:Button ID="btnAddCategory" runat="server" CssClass="btn-add" Text="ADD CATEGORY" OnClick="btnAddCategory_Click" />
                </td>
            </tr>
        </table>
    </asp:Panel>

</asp:Content>