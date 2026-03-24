Imports System.IO

Public Class Explorer
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Me.IsPostBack Then
            creaAlbero()
        End If

        Dim admin = If(Request.Params("Admin") IsNot Nothing AndAlso Request.Params("Admin").Equals("TRUE", StringComparison.OrdinalIgnoreCase), True, False)
        TreeView1.ShowCheckBoxes = If(admin, TreeNodeTypes.Leaf, TreeNodeTypes.None)
        PanelAdmin.Visible = admin
    End Sub

    Private Sub creaAlbero()
        TreeView1.Nodes.Clear()
        Dim root = New TreeNode("Documenti") With {
            .SelectAction = TreeNodeSelectAction.Expand
        }
        TreeView1.Nodes.Add(root)
        CreaListaCartelle(root)
    End Sub

    Protected Sub TreeView1_Load(ByVal sender As Object, ByVal e As EventArgs) Handles TreeView1.Load
    
    End Sub

    Private Sub CreaListaCartelle(ByRef root As TreeNode)
        root.ChildNodes.Clear()
        For Each d In My.Computer.FileSystem.GetDirectories(MapPath(root.ValuePath))
            Dim di As DirectoryInfo = My.Computer.FileSystem.GetDirectoryInfo(d)
            Dim cartella = New TreeNode(di.Name) With {
                .SelectAction = TreeNodeSelectAction.SelectExpand,
                .ImageUrl = "\Images\Treeview\closefolder.png"
            }
            root.ChildNodes.Add(cartella)
            CreaListaCartelle(cartella)
            cartella.CollapseAll()
        Next
        CreaListaFiles(root)
    End Sub

    Private Sub CreaListaFiles(ByRef root As TreeNode)
        Dim lista As System.Collections.ObjectModel.ReadOnlyCollection(Of String) = My.Computer.FileSystem.GetFiles(MapPath(root.ValuePath))

        For Each f In lista.Reverse()
            Dim fi As FileInfo = My.Computer.FileSystem.GetFileInfo(f)
            Dim file = New TreeNode(fi.Name) With {
                .SelectAction = TreeNodeSelectAction.Select,
                .ImageUrl = "\Images\Treeview\download.png"
            }
            root.ChildNodes.Add(file)
        Next
    End Sub

    Protected Sub TreeView1_SelectedNodeChanged(ByVal sender As Object, ByVal e As EventArgs) Handles TreeView1.SelectedNodeChanged
        If TreeView1.SelectedNode.SelectAction = TreeNodeSelectAction.Select Then
            Dim fi = My.Computer.FileSystem.GetFileInfo(MapPath(TreeView1.SelectedNode.ValuePath))

            Response.AppendHeader("Content-Disposition", "attachment; filename=" & fi.Name)

            Response.TransmitFile(MapPath(TreeView1.SelectedNode.ValuePath))
            Response.End()
        Else
            aggiornaIcone(TreeView1.Nodes(0))
        End If
    End Sub

    Private Sub aggiornaIcone(ByVal root As TreeNode)
        For Each nodo As TreeNode In root.ChildNodes
            If nodo.SelectAction = TreeNodeSelectAction.SelectExpand Then
                If nodo.Selected Then
                    nodo.ImageUrl = "\Images\Treeview\openfolder.png"
                Else
                    nodo.ImageUrl = "\Images\Treeview\closefolder.png"
                End If
                aggiornaIcone(nodo)
            End If
        Next
    End Sub

    Protected Sub buttonSalva_Click(ByVal sender As Object, ByVal e As EventArgs) Handles buttonSalva.Click
        Dim nodo = TreeView1.SelectedNode
        Dim isRoot = False
        If nodo Is Nothing Then
            nodo = TreeView1.Nodes(0)
            isRoot = True
        End If

        If nodo IsNot Nothing Then
            If (nodo.SelectAction = TreeNodeSelectAction.SelectExpand AndAlso
               FileUpload1.FileName <> "") Or isRoot Then

                FileUpload1.SaveAs(MapPath(nodo.ValuePath & "/" & FileUpload1.FileName))

                CreaListaCartelle(nodo)
            End If
        End If
    End Sub

    Protected Sub buttonCancella_Click(ByVal sender As Object, ByVal e As EventArgs) Handles buttonCancella.Click
        For Each nodo As TreeNode In TreeView1.CheckedNodes
            If nodo.Parent IsNot Nothing Then
                If nodo.SelectAction <> TreeNodeSelectAction.Select Then
                    If My.Computer.FileSystem.DirectoryExists(MapPath(nodo.ValuePath)) Then
                        My.Computer.FileSystem.DeleteDirectory(MapPath(nodo.ValuePath), FileIO.DeleteDirectoryOption.DeleteAllContents)
                    End If
                Else
                    If My.Computer.FileSystem.FileExists(MapPath(nodo.ValuePath)) Then
                        My.Computer.FileSystem.DeleteFile(MapPath(nodo.ValuePath))
                    End If
                End If
            End If
        Next
        CreaListaCartelle(TreeView1.Nodes(0))

    End Sub

    Protected Sub CreaCartellaButton_Click(ByVal sender As Object, ByVal e As EventArgs) Handles CreaCartellaButton.Click
        Dim nodo = TreeView1.SelectedNode
        Dim isRoot = False
        If nodo Is Nothing Then
            nodo = TreeView1.Nodes(0)
            isRoot = True
        End If

        If nodo IsNot Nothing Then
            If (nodo.SelectAction = TreeNodeSelectAction.SelectExpand AndAlso
               TextBox1.Text <> "") Or isRoot Then

                My.Computer.FileSystem.CreateDirectory(MapPath(nodo.ValuePath & "/" & TextBox1.Text))

                CreaListaCartelle(nodo)
            End If
        End If
    End Sub

    Protected Sub RinominaCartellaButton_Click(ByVal sender As Object, ByVal e As EventArgs) Handles RinominaCartellaButton.Click
        Dim nodo = TreeView1.SelectedNode
        If nodo IsNot Nothing Then
            If nodo.SelectAction = TreeNodeSelectAction.SelectExpand AndAlso
               TextBox2.Text <> "" Then

                My.Computer.FileSystem.RenameDirectory(MapPath(nodo.ValuePath), TextBox2.Text)


                nodo.Text = TextBox2.Text

                creaAlbero
            End If
        End If
    End Sub
End Class