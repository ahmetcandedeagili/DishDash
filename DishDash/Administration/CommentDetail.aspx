<%@ Page Title="Comment Details - DishDash" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="CommentDetail.aspx.cs" Inherits="DishDash.CommentDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<style type="text/css">
  
    .comment-card {
        width: 100%;
        background: #fff;
        padding: 25px;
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
        background-color: #f8f9fa;
    }

    .modern-input:focus {
        border-color: #ffa502;
        background-color: #ffffff;
        outline: none;
    }

    .btn-approve {
        background-color: #2ed573;
        color: white;
        font-weight: 800;
        border: none;
        padding: 12px 40px;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
        text-transform: uppercase;
        letter-spacing: 1px;
        width: 100%;
    }

    .btn-approve:hover {
        background-color: #7bed9f;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(46, 213, 115, 0.3);
    }

    .page-header {
        font-size: 24px;
        font-weight: 800;
        color: #ff4757;
        margin-bottom: 25px;
        border-bottom: 2px solid #f1f2f6;
        padding-bottom: 15px;
    }

    .read-only {
        background-color: #f1f2f6;
        color: #747d8c;
        cursor: not-allowed;
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="comment-card">
        <div class="page-header">Review & Approve Comment</div>
        <table class="form-table">
            <tr>
                <td class="form-label">Full Name:</td>
                <td>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="modern-input"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="form-label">Email Address:</td>
                <td>
                    <asp:TextBox ID="txtMail" runat="server" CssClass="modern-input"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="form-label">Meal Name:</td>
                <td>
                    <asp:TextBox ID="txtMeal" runat="server" CssClass="modern-input read-only"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="form-label">Comment Content:</td>
                <td>
                    <asp:TextBox ID="txtContent" runat="server" Height="120px" TextMode="MultiLine" CssClass="modern-input"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td></td>
                <td style="padding-top: 15px;">
                    <asp:Button ID="btnApprove" runat="server" CssClass="btn-approve" OnClick="btnApprove_Click" Text="APPROVE COMMENT" />
                </td>
            </tr>
        </table>
    </div>
</asp:Content>