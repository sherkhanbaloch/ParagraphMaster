<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="ParagraphMaster.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>ParagraphMaster</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">

    <style>
        .container {
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
    </style>

</head>
<body>
    <form id="form1" runat="server">

        <header>
            <nav class="navbar navbar-expand-lg bg-body-tertiary">
                <div class="container-fluid">
                    <a class="navbar-brand" href="#">ParagraphMaster</a>
                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                        <span class="navbar-toggler-icon"></span>
                    </button>
                    <div class="collapse navbar-collapse" id="navbarSupportedContent">
                        <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                            <li class="nav-item">
                                <a class="nav-link active" aria-current="page" href="#">Home</a>
                            </li>
                        </ul>
                        <div class="d-flex" role="search">
                            <div class="form-check form-switch">
                                <input class="form-check-input" type="checkbox" role="switch" id="flexSwitchCheckDefault">
                                <label class="form-check-label" for="flexSwitchCheckDefault">Enable Dark Mode</label>
                            </div>
                        </div>
                    </div>
                </div>
            </nav>
        </header>

        <div class="alert alert-success alert-dismissible fade show" role="alert" id="successDiv" runat="server">
            <strong>Success: </strong><% Response.Write(Session["SuccessMessage"].ToString()); %>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>

        <div class="alert alert-danger alert-dismissible fade show" role="alert" id="errorDiv" runat="server">
            <strong>Error: </strong><% Response.Write(Session["ErrorMessage"].ToString()); %>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>

        <div class="container mt-5">
            <h1>Enter The Text Below To Analyze</h1>
            <hr />
            <div class="row">
                <div class="col-12">
                    <asp:TextBox Font-Names="Consolas" ID="textTxt" CssClass="form-control" TextMode="MultiLine" Rows="7" placeholder="Write or Paste Text Here" runat="server"></asp:TextBox>
                </div>
            </div>
            <div class="row">
                <div class="col-md-2 col-sm-12 d-grid">
                    <asp:Button ID="btnConvertUpperCase" CssClass="btn btn-primary mt-3" runat="server" Text="Convert Into Upper Case" OnClick="btnConvertUpperCase_Click" />
                </div>
                <div class="col-md-2 col-sm-12 d-grid">
                    <asp:Button ID="btnConverLowerCase" CssClass="btn btn-primary mt-3" runat="server" Text="Convert Into Lower Case" OnClick="btnConverLowerCase_Click" />
                </div>
                <div class="col-md-2 col-sm-12 d-grid">
                    <asp:Button ID="btnRemoveSpace" CssClass="btn btn-primary mt-3" runat="server" Text="Remove Extra Spaces" OnClick="btnRemoveSpace_Click" />
                </div>
                <div class="col-md-2 col-sm-12 d-grid">
                    <button type="button" class="btn btn-primary mt-3" data-bs-toggle="modal" data-bs-target="#staticBackdrop">
                        Find & Replace
                    </button>
                    <!-- Modal -->
                    <div class="modal fade" id="staticBackdrop" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h1 class="modal-title fs-5" id="staticBackdropLabel">Paragraph Master</h1>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                </div>
                                <div class="modal-body">
                                    <div class="row">
                                        <div class="col-12">
                                            <asp:TextBox ID="findTxt" CssClass="form-control" placeholder="Find" runat="server" />
                                        </div>
                                    </div>
                                    <br />
                                    <div class="row">
                                        <div class="col-12">
                                            <asp:TextBox ID="replaceTxt" CssClass="form-control" placeholder="Replace" runat="server" />
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <%--<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>--%>
                                    <asp:Button ID="btnFindReplace" CssClass="btn btn-primary mt-3" Text="Find & Replace" runat="server" OnClick="btnFindReplace_Click" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-2 col-sm-12 d-grid">
                    <asp:Button ID="btnCopy" CssClass="btn btn-primary mt-3" runat="server" Text="Copy Text" OnClick="btnCopy_Click" />
                </div>
                <div class="col-md-2 col-sm-12 d-grid">
                    <asp:Button ID="btnClear" CssClass="btn btn-primary mt-3" runat="server" Text="Clear Text" OnClick="btnClear_Click" />
                </div>
            </div>

            <div class="row">
                <div class="col-12">
                    <fieldset class="border rounded-3 p-3 mt-3">
                        <legend class="float-none w-auto px-3">Summary Report</legend>
                        <div class="row">
                            <div class="col-md-6">
                                <asp:Label ID="lblTotalCharacters" CssClass="d-block" Text="Total Characters:" runat="server" />
                                <asp:Label ID="lblTotalVowels" CssClass="d-block" Text="Total Vowels:" runat="server" />
                                <asp:Label ID="lblTotalConsonants" CssClass="d-block" Text="Total Consonants:" runat="server" />
                                <asp:Label ID="lblTotalSpaces" CssClass="d-block" Text="Total Spaces:" runat="server" />
                            </div>
                            <div class="col-md-6">
                                <asp:Label ID="lblTotalDigits" CssClass="d-block" Text="Total Digits:" runat="server" />
                                <asp:Label ID="lblTotalSymbols" CssClass="d-block" Text="Total Symbols:" runat="server" />
                                <asp:Label ID="lblTotalWords" CssClass="d-block" Text="Total Words:" runat="server" />
                            </div>
                        </div>
                    </fieldset>
                </div>
            </div>

            <div class="row mt-3">
                <div class="col-12">
                    <h2>Preview</h2>
                    <asp:Label ID="lblPreview" CssClass="d-block" Text="Preview of Text Will Be Displayed Here." runat="server" />
                </div>
            </div>

        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>
</body>
</html>
