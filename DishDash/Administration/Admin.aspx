<%@ Page Title="Dashboard - DishDash" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="DishDash.Admin1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .dash-header {
            font-size: 26px;
            font-weight: 800;
            color: #2f3542;
            margin-bottom: 30px;
            padding-bottom: 10px;
            border-bottom: 3px solid #f1f2f6;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .dash-container {
            display: flex;
            flex-wrap: wrap;
            gap: 25px;
            justify-content: space-between;
        }

        .dash-card {
            background: #fff;
            border-radius: 15px;
            padding: 30px 20px;
            width: calc(25% - 20px); 
            box-shadow: 0 8px 20px rgba(0,0,0,0.05);
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .dash-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.1);
        }

        .card-red { border-top: 5px solid #ff4757; }
        .card-orange { border-top: 5px solid #ffa502; }
        .card-blue { border-top: 5px solid #1e90ff; }
        .card-green { border-top: 5px solid #2ed573; }

        .dash-icon {
            font-size: 40px;
            margin-bottom: 15px;
        }
        
        .card-red .dash-icon { color: #ff4757; }
        .card-orange .dash-icon { color: #ffa502; }
        .card-blue .dash-icon { color: #1e90ff; }
        .card-green .dash-icon { color: #2ed573; }

        .dash-number {
            font-size: 36px;
            font-weight: 800;
            color: #2f3542;
            margin-bottom: 5px;
            display: block;
        }

        .dash-title {
            font-size: 14px;
            font-weight: 600;
            color: #747d8c;
            text-transform: uppercase;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="dash-header">
        Welcome to DishDash Dashboard!
    </div>

    <div class="dash-container">
        
        <div class="dash-card card-red">
            <i class="fas fa-utensils dash-icon"></i>
            <asp:Label ID="lblTotalMeals" runat="server" CssClass="dash-number" Text="0"></asp:Label>
            <span class="dash-title">Total Meals</span>
        </div>

        <div class="dash-card card-blue">
            <i class="fas fa-envelope dash-icon"></i>
            <asp:Label ID="lblUnreadMessages" runat="server" CssClass="dash-number" Text="0"></asp:Label>
            <span class="dash-title">Unread Messages</span>
        </div>

        <div class="dash-card card-orange">
            <i class="fas fa-comments dash-icon"></i>
            <asp:Label ID="lblPendingComments" runat="server" CssClass="dash-number" Text="0"></asp:Label>
            <span class="dash-title">Pending Comments</span>
        </div>

        <div class="dash-card card-green">
            <i class="fas fa-lightbulb dash-icon"></i>
            <asp:Label ID="lblPendingSuggestions" runat="server" CssClass="dash-number" Text="0"></asp:Label>
            <span class="dash-title">New Suggestions</span>
        </div>

    </div>

</asp:Content>