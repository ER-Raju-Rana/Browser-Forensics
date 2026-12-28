# Browser-Forensics. 
Analysis of User's Browsing History.  

# Analysis of Chrome and Microsoft Edge History. 
Location On Windows :  

Chrome Browser : `C:\Users\<Username>\AppData\Local\Google\Chrome\User Data\Default\History`.  
Edge Browser : `C:\Users\<Username>\AppData\Local\Microsoft\Edge\User Data\Default\History`.  
  
Location on Mac :  
Chrome Browser : `/Users/<Username>/Library/Application Support/Google/Chrome/Default/History`.  
Edge Browser : `/Users/<Username>/Library/Application Support/Microsoft Edge/Default/History`.  

  
SQL Queries :   
https://github.com/ER-Raju-Rana/Browser-Forensics/blob/main/ChromeEdgeHistory.sql.  
   

# Analysis of Firefox Browsing History. 

Location On Windows : `C:\Users\<Username>\AppData\Mozilla\Firefox\Profiles\<Profile>\places.sqlite`   
Location on Mac : `/Users/<Username>/Application Support/Firefox/Profiles/<Profile>/places.sqlite`     

SQL Queries :
https://github.com/ER-Raju-Rana/Browser-Forensics/blob/main/FirefoxHistory.sql

# Analysis of Safari Browsing History.

Browser history consist of 3 files History.db, History.db-wal, History.db-shm. Make sure to place all the 3 files at same location then load History.db file in SQLite DB Browser. This way it will pull data from all the 3 files. 
 
Location on Mac :  
Default profile:
`/Users/<Username>/Library/Safari/History.db`.  
`/Users/<Username>/Library/Safari/History.db-wal`.  
`/Users/<Username>/Library/Safari/History.db-shm`.  


Additional profiles (Safari 17+):  
`/Users/<Username>/Containers/com.apple.Safari/Data/Library/Safari/Profiles/<UUID>/History.db`.  
`/Users/<Username>/Containers/com.apple.Safari/Data/Library/Safari/Profiles/<UUID>/History.db-wal`.  
`/Users/<Username>/Containers/com.apple.Safari/Data/Library/Safari/Profiles/<UUID>/History.db-shm`.  

File Download History
`/Users/<Username>/Library/Safari/Downloads.plist`

SQL Queries :
https://github.com/ER-Raju-Rana/Browser-Forensics/blob/main/SafariHistory.sql
