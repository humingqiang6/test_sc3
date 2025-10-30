-- Tabela Lua com métodos e metatable

-- Criando a tabela base
local minha_tabela = {}
minha_tabela.valor = 0
minha_tabela.nome = "Exemplo"

-- Definindo métodos para a tabela
function minha_tabela:definir_valor(novo_valor)
    self.valor = novo_valor
end

function minha_tabela:obter_valor()
    return self.valor
end

function minha_tabela:adicionar(valor)
    self.valor = self.valor + valor
end

function minha_tabela:subtrair(valor)
    self.valor = self.valor - valor
end

-- Criando a metatable
local meta = {}

-- Método __index para lidar com acessos a chaves inexistentes
meta.__index = function(tabela, chave)
    print("Tentando acessar chave inexistente: " .. chave)
    return nil
end

-- Método __newindex para lidar com atribuições a chaves inexistentes
meta.__newindex = function(tabela, chave, valor)
    print("Atribuindo " .. tostring(valor) .. " à chave " .. chave)
    rawset(tabela, chave, valor)
end

-- Método __add para permitir adição entre tabelas
meta.__add = function(tabela1, tabela2)
    local nova_tabela = {}
    nova_tabela.valor = tabela1.valor + tabela2.valor
    nova_tabela.nome = tabela1.nome .. "_" .. tabela2.nome
    setmetatable(nova_tabela, meta)
    return nova_tabela
end

-- Método __sub para permitir subtração entre tabelas
meta.__sub = function(tabela1, tabela2)
    local nova_tabela = {}
    nova_tabela.valor = tabela1.valor - tabela2.valor
    nova_tabela.nome = tabela1.nome .. "_" .. tabela2.nome
    setmetatable(nova_tabela, meta)
    return nova_tabela
end

-- Método __tostring para representação em string
meta.__tostring = function(tabela)
    return "Tabela: " .. tabela.nome .. " com valor: " .. tabela.valor
end

-- Método __call para permitir chamar a tabela como função
meta.__call = function(tabela, ...)
    print("Tabela chamada como função com argumentos:", ...)
    return tabela.valor
end

-- Associando a metatable à tabela
setmetatable(minha_tabela, meta)

-- Exemplo de uso
print("Valor inicial:", minha_tabela:obter_valor())

minha_tabela:definir_valor(10)
print("Após definir valor para 10:", minha_tabela:obter_valor())

minha_tabela:adicionar(5)
print("Após adicionar 5:", minha_tabela:obter_valor())

minha_tabela:subtrair(3)
print("Após subtrair 3:", minha_tabela:obter_valor())

-- Testando a metatable
print("Representação da tabela:", tostring(minha_tabela))

-- Testando operações aritméticas com metatables
local outra_tabela = {}
outra_tabela.valor = 7
outra_tabela.nome = "Segunda"
setmetatable(outra_tabela, meta)

local soma_tabelas = minha_tabela + outra_tabela
print("Soma das tabelas:", tostring(soma_tabelas))

local sub_tabelas = minha_tabela - outra_tabela
print("Subtração das tabelas:", tostring(sub_tabelas))

-- Testando __call
local resultado = minha_tabela("argumento", "outro_arg")
print("Resultado da chamada:", resultado)

-- Testando __index e __newindex
print(minha_tabela.chave_inexistente)
minha_tabela.nova_chave = "novo_valor"

-- Retornando a tabela para ser usada em outros lugares se necessário
return minha_tabela