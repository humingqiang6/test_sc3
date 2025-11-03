Sub AdvancedSheetToArray()
    ' Declaração de variáveis
    Dim dados As Variant
    Dim intervalo As Range
    Dim i As Long, j As Long
    Dim linhas As Long, colunas As Long
    Dim conteudoArquivo As String
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    Dim extensao As String
    
    On Error GoTo ErrorHandler
    
    ' Define o intervalo de dados (ajuste conforme necessário)
    ' Neste exemplo, usaremos o intervalo A1:E20 da planilha ativa
    Set intervalo = ActiveSheet.Range("A1:E20")
    
    ' Obtém as dimensões do intervalo
    linhas = intervalo.Rows.Count
    colunas = intervalo.Columns.Count
    
    ' Carrega os dados do intervalo para o array
    dados = intervalo.Value
    
    ' Cria conteúdo para o arquivo (formato CSV)
    conteudoArquivo = ""
    For i = 1 To linhas
        For j = 1 To colunas
            ' Trata células vazias e valores com vírgulas
            If IsEmpty(dados(i, j)) Then
                conteudoArquivo = conteudoArquivo & ""
            ElseIf InStr(dados(i, j), ",") > 0 Or InStr(dados(i, j), """") > 0 Then
                ' Coloca aspas em torno de valores com vírgulas ou aspas
                conteudoArquivo = conteudoArquivo & """" & Replace(dados(i, j), """", """""") & """"
            Else
                conteudoArquivo = conteudoArquivo & dados(i, j)
            End If
            
            ' Adiciona separador, exceto na última coluna
            If j < colunas Then
                conteudoArquivo = conteudoArquivo & ","
            End If
        Next j
        ' Adiciona quebra de linha, exceto na última linha
        If i < linhas Then
            conteudoArquivo = conteudoArquivo & vbCrLf
        End If
    Next i
    
    ' Define a extensão do arquivo (pode ser alterada conforme necessidade)
    extensao = ".csv"
    
    ' Gera um nome de arquivo aleatório usando data/hora e número aleatório
    Randomize
    nomeArquivo = "DadosPlanilha_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & extensao
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salva o conteúdo no arquivo
    Dim fileNum As Integer
    fileNum = FreeFile
    Open caminhoArquivo For Output As #fileNum
    Print #fileNum, conteudoArquivo
    Close #fileNum
    
    ' Mensagem de confirmação
    MsgBox "Dados salvos com sucesso em: " & caminhoArquivo & vbCrLf & _
           "Linhas: " & linhas & ", Colunas: " & colunas
    
    Exit Sub

ErrorHandler:
    If Err.Number = 70 Then ' Erro de permissão de acesso ao arquivo
        ' Tenta salvar na pasta temporária
        caminhoArquivo = Environ("TEMP") & "\" & nomeArquivo
        Open caminhoArquivo For Output As #fileNum
        Print #fileNum, conteudoArquivo
        Close #fileNum
        MsgBox "Dados salvos com sucesso em: " & caminhoArquivo & vbCrLf & _
               "(Usando pasta temporária devido a permissão)"
    Else
        MsgBox "Ocorreu um erro: " & Err.Description & " (Número: " & Err.Number & ")"
    End If
End Sub