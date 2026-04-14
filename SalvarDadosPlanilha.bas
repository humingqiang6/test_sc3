Option Explicit

' Macro para ler dados da planilha, armazenar em array e salvar em arquivo com nome aleatório
Sub SalvarDadosEmArquivoAleatorio()
    Dim ws As Worksheet
    Dim dadosArray() As Variant
    Dim ultimoLinha As Long
    Dim ultimaColuna As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    Dim i As Long, j As Long
    Dim conteudo As String
    
    ' Define a planilha ativa (ou especifique o nome)
    Set ws = ThisWorkbook.Sheets(1)
    
    ' Encontra a última linha e coluna com dados
    ultimoLinha = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Verifica se há dados
    If ultimoLinha < 1 Or ultimaColuna < 1 Then
        MsgBox "Nenhum dado encontrado na planilha!", vbExclamation
        Exit Sub
    End If
    
    ' Armazena os dados da planilha em um array
    ' O array é dimensionado automaticamente com o intervalo de dados
    dadosArray = ws.Range(ws.Cells(1, 1), ws.Cells(ultimoLinha, ultimaColuna)).Value
    
    ' Gera um nome de arquivo aleatório
    Randomize Timer
    nomeArquivo = "Dados_" & GenerateRandomString(8) & "_" & Format(Now, "yyyymmdd_hhnnss") & ".txt"
    
    ' Define o caminho (pasta do workbook ou outra pasta)
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Se o workbook não estiver salvo, usa a pasta Temp
    If ThisWorkbook.Path = "" Then
        caminhoArquivo = Environ("TEMP") & "\" & nomeArquivo
    End If
    
    ' Constrói o conteúdo do arquivo a partir do array
    For i = LBound(dadosArray, 1) To UBound(dadosArray, 1)
        For j = LBound(dadosArray, 2) To UBound(dadosArray, 2)
            conteudo = conteudo & CStr(dadosArray(i, j))
            
            ' Adiciona tabulação entre colunas (exceto na última)
            If j < UBound(dadosArray, 2) Then
                conteudo = conteudo & vbTab
            End If
        Next j
        
        ' Adiciona quebra de linha após cada linha do array
        conteudo = conteudo & vbCrLf
    Next i
    
    ' Salva o conteúdo no arquivo
    SalvarArquivo caminhoArquivo, conteudo
    
    ' Mensagem de confirmação
    MsgBox "Dados salvos com sucesso!" & vbCrLf & _
           "Arquivo: " & nomeArquivo & vbCrLf & _
           "Caminho: " & caminhoArquivo & vbCrLf & _
           "Linhas processadas: " & (UBound(dadosArray, 1) - LBound(dadosArray, 1) + 1), _
           vbInformation, "Sucesso"
    
End Sub

' Função auxiliar para gerar string aleatória
Function GenerateRandomString(comprimento As Integer) As String
    Dim caracteres As String
    Dim resultado As String
    Dim i As Integer
    Dim posicao As Integer
    
    caracteres = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    resultado = ""
    
    For i = 1 To comprimento
        Randomize
        posicao = Int(Len(caracteres) * Rnd) + 1
        resultado = resultado & Mid(caracteres, posicao, 1)
    Next i
    
    GenerateRandomString = resultado
End Function

' Sub-rotina para salvar conteúdo em arquivo texto
Sub SalvarArquivo(caminho As String, conteudo As String)
    Dim numeroArquivo As Integer
    
    numeroArquivo = FreeFile
    
    ' Abre o arquivo para escrita (cria se não existir, sobrescreve se existir)
    Open caminho For Output As #numeroArquivo
    
    ' Escreve o conteúdo
    Print #numeroArquivo, conteudo
    
    ' Fecha o arquivo
    Close #numeroArquivo
End Sub

' Exemplo alternativo: Salvar como CSV
Sub SalvarComoCSV()
    Dim ws As Worksheet
    Dim dadosArray() As Variant
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    Dim i As Long, j As Long
    Dim conteudo As String
    
    Set ws = ThisWorkbook.Sheets(1)
    
    ' Ler dados para o array
    dadosArray = ws.UsedRange.Value
    
    ' Gerar nome aleatório
    Randomize Timer
    nomeArquivo = "Export_" & GenerateRandomString(6) & ".csv"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    If ThisWorkbook.Path = "" Then
        caminhoArquivo = Environ("TEMP") & "\" & nomeArquivo
    End If
    
    ' Construir conteúdo CSV
    For i = LBound(dadosArray, 1) To UBound(dadosArray, 1)
        For j = LBound(dadosArray, 2) To UBound(dadosArray, 2)
            ' Adiciona aspas se houver vírgula no conteúdo
            If InStr(CStr(dadosArray(i, j)), ",") > 0 Then
                conteudo = conteudo & """" & dadosArray(i, j) & """"
            Else
                conteudo = conteudo & dadosArray(i, j)
            End If
            
            If j < UBound(dadosArray, 2) Then
                conteudo = conteudo & ","
            End If
        Next j
        conteudo = conteudo & vbCrLf
    Next i
    
    SalvarArquivo caminhoArquivo, conteudo
    
    MsgBox "CSV salvo: " & caminhoArquivo, vbInformation
End Sub
