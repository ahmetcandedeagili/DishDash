<%@ Page Title="Category Details - DishDash" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="CategoryAdminDetail.aspx.cs" Inherits="DishDash.CategoryAdminDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<style type="text/css">

    .edit-card {
        width: 100%;
        background: #fff;
        padding: 20px;
        border-radius: 15px;
    }

    .form-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0 15px;
    }

    .form-label {
        text-align: right;
        font-weight: 700;
        color: #2f3542;
        padding-right: 20px;
        width: 30%;
        font-size: 13px;
        text-transform: uppercase;
    }

    .modern-input {
        width: 95%;
        padding: 10px;
        border: 1px solid #dcdde1;
        border-radius: 8px;
        font-family: 'Poppins', sans-serif;
        transition: 0.3s;
    }

    .modern-input:focus {
        border-color: #ffa502;
        outline: none;
        box-shadow: 0 0 8px rgba(255, 165, 2, 0.2);
    }

    .btn-update {
        background-color: #ffa502;
        color: #2f3542;
        font-weight: 800;
        border: none;
        padding: 12px 30px;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    .btn-update:hover {
        background-color: #ff7f50;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(255, 127, 80, 0.3);
    }

    .page-header {
        font-size: 24px;
        font-weight: 800;
        color: #ff4757;
        margin-bottom: 25px;
        border-bottom: 2px solid #f1f2f6;
        padding-bottom: 15px;
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="edit-card">
        <div class="page-header">Edit Category</div>
        <table class="form-table">
            <tr>
                <td class="form-label">Category Name:</td>
                <td>
                    <asp:TextBox ID="txtCategoryName" runat="server" CssClass="modern-input"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td></td>
                <td style="padding-top: 10px;">
                    <asp:Button ID="btnUpdate" runat="server" CssClass="btn-update" OnClick="btnUpdate_Click" Text="UPDATE CATEGORY" />
                </td>
            </tr>
        </table>
    </div>
</asp:Content>