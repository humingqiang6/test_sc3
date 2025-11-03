#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Texto de exemplo para contar palavras
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e outras diferentes. Vamos contar cada palavra no texto.";

# Criar um hash para armazenar a contagem de palavras
my %contagem_palavras;

# Remover pontuação e converter para minúsculas
$texto =~ s/[[:punct:]]/ /g;
$texto = lc($texto);

# Separar o texto em palavras e contar
my @palavras = split(/\s+/, $texto);
foreach my $palavra (@palavras) {
    if ($palavra) {  # Verificar se a palavra não está vazia
        $contagem_palavras{$palavra}++;
    }
}

# Criar um arquivo temporário com nome aleatório
my ($fh, $nome_arquivo) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);

# Escrever a contagem de palavras no arquivo
print $fh "Contagem de palavras:\n";
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Contagem de palavras salva no arquivo: $nome_arquivo\n";

# Mostrar o conteúdo do arquivo
print "\nConteúdo do arquivo:\n";
open(my $leitura, '<', $nome_arquivo) or die "Não foi possível abrir o arquivo: $!";
while (my $linha = <$leitura>) {
    chomp $linha;
    print "$linha\n";
}
close($leitura);