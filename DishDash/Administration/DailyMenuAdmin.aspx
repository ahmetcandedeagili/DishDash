<%@ Page Title="Create Daily Menu - DishDash" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="DailyMenuAdmin.aspx.cs" Inherits="DishDash.DailyMenuAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .menu-card {
            width: 100%;
            background: #fff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        .page-header {
            font-size: 24px;
            font-weight: 800;
            color: #ff4757;
            margin-bottom: 25px;
            border-bottom: 2px solid #f1f2f6;
            padding-bottom: 15px;
            text-transform: uppercase;
        }
        .category-row {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
            padding: 15px;
            background-color: #f8f9fa;
            border-radius: 10px;
            border-left: 4px solid #ffa502;
        }
        .cat-name {
            font-weight: 800;
            color: #2f3542;
            width: 30%;
            font-size: 16px;
            text-transform: uppercase;
        }
        .modern-dropdown {
            width: 70%;
            padding: 12px;
            border: 1px solid #dcdde1;
            border-radius: 8px;
            font-family: 'Poppins', sans-serif;
            color: #57606f;
            outline: none;
            transition: 0.3s;
        }
        .modern-dropdown:focus {
            border-color: #ffa502;
            box-shadow: 0 0 8px rgba(255, 165, 2, 0.2);
        }
        .btn-save-menu {
            background-color: #2ed573;
            color: white;
            font-weight: 800;
            border: none;
            padding: 15px 40px;
            border-radius: 10px;
            cursor: pointer;
            transition: 0.3s;
            text-transform: uppercase;
            width: 100%;
            margin-top: 10px;
            font-size: 16px;
        }
        .btn-save-menu:hover {
            background-color: #7bed9f;
            transform: translateY(-2px);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="menu-card">
        <div class="page-header">Menu of the Day Builder</div>
        
        <asp:Repeater ID="rptCategories" runat="server" OnItemDataBound="rptCategories_ItemDataBound">
            <ItemTemplate>
                <div class="category-row">
                    <div class="cat-name">
                        <%# Eval("CategoryName") %>
                    </div>
                    
                    <asp:HiddenField ID="hfCategoryID" runat="server" Value='<%# Eval("CategoryID") %>' />
                    
                    <asp:DropDownList ID="ddlMeals" runat="server" CssClass="modern-dropdown">
                    </asp:DropDownList>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Button ID="btnSaveMenu" runat="server" CssClass="btn-save-menu" Text="PUBLISH DAILY MENU" OnClick="btnSaveMenu_Click" />
    </div>
</asp:Content>