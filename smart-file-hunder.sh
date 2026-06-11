#!/bin/bash

Enter() {
  echo "Do you want to enter it: y or n"
read massg
  if [ "$massg" = "y" ] 
  then  
     if [ -d "$result" ]
      then 
          cd "$result"
          echo "Current location: $(pwd)"         

     elif [ -f "$result" ]
      then 
          cd "$(dirname "$result")"
      fi
  else 
      echo "Thanks for visiting."
   fi
}

echo "Enter file name:"
read name

result=$(find /home/kali -name "$name" 2>/dev/null)

if [ -z "$result" ]
 then 
     echo "Nothing"

elif [ -d "$result" ]
 then
     echo "Directory Found."
     echo "Type: Directory"
     echo "Path: $result "
     Enter
elif [ -f "$result" ]
 then 
     echo "file Found."
     echo "Type: File"
     echo "Path: $result "
     Enter
 fi
