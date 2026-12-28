
Safari Browser history consist of 3 files History.db, History.db-wal, History.db-shm. Make sure to place all the 3 files at same location then load History.db file in SQLite DB Browser. This way it will pull data from all the 3 files. 
 
Location on Mac :  
Default profile:
/Users/<Username>/Library/Safari/History.db.  
/Users/<Username>/Library/Safari/History.db-wal.  
/Users/<Username>/Library/Safari/History.db-shm.  


Additional profiles (Safari 17+):
/Users/<Username>/Containers/com.apple.Safari/Data/Library/Safari/Profiles/<UUID>/History.db.  
/Users/<Username>/Containers/com.apple.Safari/Data/Library/Safari/Profiles/<UUID>/History.db-wal.  
/Users/<Username>/Containers/com.apple.Safari/Data/Library/Safari/Profiles/<UUID>/History.db-shm.  

File Download History
/Users/<Username>/Library/Safari/Downloads.plist

########################################################################################################
#Safari - Browser History.

  SELECT
    datetime(v.visit_time + 978307200, 'unixepoch', 'localtime') AS Visit_Time,
    i.url AS URL_Visited,
    v.title AS Page_Title,
    ref.url AS Referral_URL,
    v.load_successful AS Load_Successful,
    v.http_non_get AS HTTP_Non_GET,
    v.redirect_source AS Redirect_Source_ID,
    v.redirect_destination AS Redirect_Destination_ID
FROM history_visits v
JOIN history_items i
    ON v.history_item = i.id
LEFT JOIN history_visits rv
    ON v.redirect_source = rv.id
LEFT JOIN history_items ref
    ON rv.history_item = ref.id
ORDER BY v.visit_time DESC;


########################################################################################################
# Safari Browser - Google or Bing Search

  SELECT
    datetime(v.visit_time + 978307200, 'unixepoch', 'localtime') AS Search_Time,
    i.url AS Search_URL,
    v.title AS Page_Title,
    CASE
        WHEN i.url LIKE '%google.%/search%' THEN 'Google'
        WHEN i.url LIKE '%bing.com/search%' THEN 'Bing'
        ELSE 'Other Search Engine'
    END AS Search_Engine
FROM history_visits v
JOIN history_items i
    ON v.history_item = i.id
WHERE i.url LIKE '%google.%/search%'
   OR i.url LIKE '%bing.com/search%'
ORDER BY v.visit_time DESC;

########################################################################################################
