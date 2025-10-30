import System.Random
import Control.Monad
import Data.Time
import Data.Time.Format
import System.IO

-- Gera um nome de arquivo aleatório baseado em timestamp e número aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Obtém o timestamp atual
    currentTime <- getCurrentTime
    let timeStr = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    
    -- Gera um número aleatório para adicionar ao nome do arquivo
    randomNum <- randomRIO (1000, 9999) :: IO Int
    
    -- Combina timestamp e número aleatório para formar o nome do arquivo
    return $ "output_" ++ timeStr ++ "_" ++ show randomNum ++ ".txt"

-- Função principal
main :: IO ()
main = do
    putStrLn "Digite o texto que deseja salvar no arquivo (pressione Enter para finalizar):"
    
    -- Lê a entrada do usuário
    content <- getContents
    
    -- Gera um nome de arquivo aleatório
    fileName <- generateRandomFileName
    
    -- Escreve o conteúdo no arquivo
    writeFile fileName content
    
    putStrLn $ "Conteúdo salvo no arquivo: " ++ fileName