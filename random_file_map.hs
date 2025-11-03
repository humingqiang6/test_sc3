{-# LANGUAGE OverloadedStrings #-}

import System.Random
import Data.List (intercalate)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
mapAndSaveRandomFile :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
mapAndSaveRandomFile func lst = do
    -- Generar un nombre de archivo aleatorio
    randomName <- generateRandomFileName
    let fileName = randomName ++ ".txt"
    
    -- Aplicar la función a la lista y convertir a string
    let result = map func lst
    let content = unlines $ map show result
    
    -- Escribir el contenido en el archivo
    writeFile fileName content
    putStrLn $ "Resultado guardado en: " ++ fileName

-- Genera un nombre de archivo aleatorio
generateRandomFileName :: IO String
generateRandomFileName = do
    gen <- getStdGen
    let (randomInt, newGen) = randomR (100000, 999999) gen
    setStdGen newGen
    return $ "output_" ++ show randomInt

-- Ejemplo de uso
main :: IO ()
main = do
    -- Ejemplo: aplicar una función que eleva al cuadrado a una lista de números
    mapAndSaveRandomFile (^2) [1, 2, 3, 4, 5]
    
    -- Ejemplo: aplicar una función que convierte a mayúsculas a una lista de cadenas
    mapAndSaveRandomFile (map toUpper) ["hello", "world", "haskell"]
  where
    toUpper c = if c >= 'a' && c <= 'z' then chr (ord c - 32) else c
    chr = toEnum
    ord = fromEnum