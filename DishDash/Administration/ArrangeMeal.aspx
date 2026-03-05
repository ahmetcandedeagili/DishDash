<%@ Page Title="Edit Meal - DishDash" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ArrangeMeal.aspx.cs" Inherits="DishDash.ArrangeMeal" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<style type="text/css">

    .form-container {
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
        font-size: 14px;
        text-transform: uppercase;
    }

    .form-input-box {
        width: 95%;
        padding: 10px;
        border: 1px solid #dcdde1;
        border-radius: 8px;
        font-family: 'Poppins', sans-serif;
    }

    .form-input-box:focus {
        border-color: #ffa502;
        outline: none;
        box-shadow: 0 0 8px rgba(255, 165, 2, 0.2);
    }

    .btn-group {
        display: flex;
        gap: 10px;
        padding-top: 10px;
    }

    .btn-action {
        padding: 12px 20px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 700;
        transition: 0.3s;
        font-size: 13px;
        text-transform: uppercase;
    }

    .btn-update {
        background-color: #ffa502;
        color: #2f3542;
    }

    .btn-update:hover {
        background-color: #e69500;
        transform: translateY(-2px);
    }

    .btn-daily {
        background-color: #2f3542;
        color: #ffffff;
        border: 1px solid #ffa502;
    }

    .btn-daily:hover {
        background-color: #ffa502;
        color: #2f3542;
    }

    .page-title {
        font-size: 22px;
        font-weight: 800;
        color: #ff4757;
        margin-bottom: 20px;
        border-bottom: 2px solid #f1f2f6;
        padding-bottom: 10px;
    }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-title">Edit Meal Details</div>
    <table class="form-container">
        <tr>
            <td class="form-label">Meal Name:</td>
            <td><asp:TextBox ID="txtMealName" runat="server" CssClass="form-input-box"></asp:TextBox></td>
        </tr>
        <tr>
            <td class="form-label">Ingredients:</td>
            <td><asp:TextBox ID="txtIngredients" runat="server" Height="100px" TextMode="MultiLine" CssClass="form-input-box"></asp:TextBox></td>
        </tr>
        <tr>
            <td class="form-label">Instructions:</td>
            <td><asp:TextBox ID="txtInstructions" runat="server" Height="150px" TextMode="MultiLine" CssClass="form-input-box"></asp:TextBox></td>
        </tr>
        <tr>
            <td class="form-label">Category:</td>
            <td><asp:DropDownList ID="ddlCategories" runat="server" CssClass="form-input-box"></asp:DropDownList></td>
        </tr>
        <tr>
            <td></td>
            <td class="btn-group">
                <asp:Button ID="btnUpdate" runat="server" CssClass="btn-action btn-update" Text="UPDATE MEAL" OnClick="btnUpdate_Click" />
                <asp:Button ID="btnSetDaily" runat="server" CssClass="btn-action btn-daily" Text="SET AS DAILY MEAL" OnClick="btnSetDaily_Click" />
            </td>
        </tr>
    </table>
</asp:Content>