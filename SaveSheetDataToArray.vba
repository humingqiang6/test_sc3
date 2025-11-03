Sub SaveSheetDataToArray()
    ' Declaração de variáveis
    Dim dados As Variant
    Dim i As Long, j As Long
    Dim linhas As Long, colunas As Long
    Dim conteudoArquivo As String
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Define o intervalo de dados (ajuste conforme necessário)
    ' Neste exemplo, usaremos A1:C10 da planilha ativa
    linhas = 10
    colunas = 3
    
    ' Redimensiona o array para armazenar os dados
    ReDim dados(1 To linhas, 1 To colunas)
    
    ' Carrega os dados da planilha para o array
    For i = 1 To linhas
        For j = 1 To colunas
            dados(i, j) = ActiveSheet.Cells(i, j).Value
        Next j
    Next i
    
    ' Cria conteúdo para o arquivo de texto
    conteudoArquivo = ""
    For i = 1 To linhas
        For j = 1 To colunas
            conteudoArquivo = conteudoArquivo & dados(i, j) & vbTab
        Next j
        conteudoArquivo = conteudoArquivo & vbCrLf
    Next i
    
    ' Gera um nome de arquivo aleatório
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salva o conteúdo no arquivo
    Open caminhoArquivo For Output As #1
    Print #1, conteudoArquivo
    Close #1
    
    ' Mensagem de confirmação
    MsgBox "Dados salvos com sucesso em: " & caminhoArquivo
End Sub