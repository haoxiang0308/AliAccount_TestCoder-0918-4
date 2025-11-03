import System.Random
import Data.Time
import Data.Time.Format
import System.IO
import Control.Monad
import Text.Printf

-- Function to generate a random string
generateRandomString :: IO String
generateRandomString = do
    gen <- newStdGen
    let randomChars = take 10 (randomRs ('a','z') gen)
    return randomChars

-- Alternative approach using current time + random component
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Get current time
    currentTime <- getCurrentTime
    -- Generate random number
    randomNum <- randomRIO (1000, 9999) :: IO Int
    -- Format the filename with timestamp and random number
    let timeStr = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    return $ "user_input_" ++ timeStr ++ "_" ++ show randomNum ++ ".txt"

main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Ctrl+D ou Ctrl+Z para finalizar):"
    
    -- Read all input from user
    userInput <- getContents
    
    -- Generate a random filename
    fileName <- generateRandomFileName
    
    -- Write the input to the file
    writeFile fileName userInput
    
    putStrLn $ "Texto salvo no arquivo: " ++ fileName