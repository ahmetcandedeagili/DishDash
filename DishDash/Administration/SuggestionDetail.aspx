<%@ Page Title="Review Suggestion - DishDash" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="SuggestionDetail.aspx.cs" Inherits="DishDash.SuggestionDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">

        .panel-header {
            background-color: #2f3542;
            color: #ffa502;
            padding: 10px 20px;
            border-radius: 12px;
            margin-top: 20px;
            display: flex;
            align-items: center;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .panel-title {
            font-size: 18px;
            font-weight: 800;
            text-transform: uppercase;
            flex-grow: 1;
            margin-left: 15px;
            letter-spacing: 1px;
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

        .form-table {
            width: 100%;
            padding: 20px;
            background: #fff;
            border-radius: 0 0 12px 12px;
            border-collapse: separate;
            border-spacing: 0 10px;
        }

        .form-label {
            font-weight: 700;
            color: #57606f;
            width: 25%;
            text-align: right;
            padding-right: 15px;
            font-size: 13px;
            text-transform: uppercase;
        }

        .form-input {
            width: 90%;
            padding: 10px;
            border: 1px solid #dcdde1;
            border-radius: 8px;
            font-family: 'Poppins', sans-serif;
            color: #2f3542;
        }
        
        .form-input:focus {
            border-color: #ffa502;
            outline: none;
        }

        .btn-approve {
            background-color: #2ed573;
            color: #ffffff;
            font-weight: 800;
            border: none;
            padding: 12px 30px;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
            width: 250px;
            text-transform: uppercase;
        }

        .btn-approve:hover {
            background-color: #7bed9f;
            transform: translateY(-2px);
            color: #2f3542;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <asp:Panel ID="PanelHeader1" runat="server" CssClass="panel-header">
        <asp:Button ID="btnShowDetail" runat="server" CssClass="btn-toggle" Text="+" OnClick="btnShowDetail_Click" />
        <asp:Button ID="btnHideDetail" runat="server" CssClass="btn-toggle" Text="-" OnClick="btnHideDetail_Click" style="margin-left:5px;" />
        <span class="panel-title">Review & Approve Suggestion</span>
    </asp:Panel>

    <asp:Panel ID="PanelDetail" runat="server">
        <table class="form-table">
            <tr>
                <td class="form-label">Meal Name:</td>
                <td><asp:TextBox ID="txtMealName" runat="server" CssClass="form-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="form-label">Ingredients:</td>
                <td><asp:TextBox ID="txtIngredients" runat="server" TextMode="MultiLine" Height="80px" CssClass="form-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="form-label">Instructions:</td>
                <td><asp:TextBox ID="txtInstructions" runat="server" TextMode="MultiLine" Height="150px" CssClass="form-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="form-label">Suggested By:</td>
                <td><asp:TextBox ID="txtOwner" runat="server" CssClass="form-input"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="form-label">Category:</td>
                <td><asp:DropDownList ID="ddlCategories" runat="server" CssClass="form-input"></asp:DropDownList></td>
            </tr>
            <tr>
                <td></td>
                <td style="padding-top: 15px;">
                    <asp:Button ID="btnApprove" runat="server" CssClass="btn-approve" Text="APPROVE & ADD TO MEALS" OnClick="btnApprove_Click" />
                </td>
            </tr>
        </table>
    </asp:Panel>

</asp:Content>