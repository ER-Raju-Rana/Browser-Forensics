Location On Windows :
Chrome Browser : C:\Users\<Username>\AppData\Local\Google\Chrome\User Data\Default\History  
Edge Browser : C:\Users\<Username>\AppData\Local\Microsoft\Edge\User Data\Default\History  
  
Location on Mac :  
Chrome Browser : /Users/<Username>/Library/Application Support/Google/Chrome/Default/History  
Edge Browser : C:\Users\<Username>\AppData\Local\Microsoft\Edge\User Data\Default\History  
  

## Google or Bing Search:

  SELECT
    datetime(v.visit_time / 1000000 - 11644473600, 'unixepoch', 'localtime') AS Search_Time,
    k.term AS Search_Query,
    u.url AS Search_URL,
    u.title AS Page_Title
FROM keyword_search_terms k
JOIN urls u ON k.url_id = u.id
JOIN visits v ON u.id = v.url
ORDER BY v.visit_time DESC;

##########################################################################################################################################


#SQL query for Browser History / URL Visited.  

SELECT
    datetime(v.visit_time / 1000000 - 11644473600, 'unixepoch', 'localtime') AS Visit_Time,
    u.url AS URL_Visited,
    u.title AS Page_Title,
    ref.url AS Referral_URL,
    v.visit_duration AS Visit_Duration
FROM visits v
JOIN urls u ON v.url = u.id
LEFT JOIN visits rv ON v.from_visit = rv.id
LEFT JOIN urls ref ON rv.url = ref.id
ORDER BY v.visit_time DESC;

##########################################################################################################################################

# SQL query for the File Downloads.

SELECT
    datetime(d.start_time / 1000000 - 11644473600, 'unixepoch', 'localtime') AS Download_Time,
    d.target_path AS File_Location,
    d.current_path AS Current_File_Location,
    d.received_bytes AS Received_Bytes,
    d.total_bytes AS Total_Bytes,
    d.mime_type AS MIME_Type,
    d.state AS Download_State,
    du.url AS Download_URL,
    ru.url AS Referral_URL
FROM downloads d
LEFT JOIN downloads_url_chains du
    ON d.id = du.id
    AND du.chain_index = (
        SELECT MAX(chain_index)
        FROM downloads_url_chains
        WHERE id = d.id
    )
LEFT JOIN downloads_url_chains ru
    ON d.id = ru.id
    AND ru.chain_index = 0
ORDER BY d.start_time DESC;

##########################################################################################################################################
