# Firefox History Database Location

Location On Windows : C:\Users\<Username>\AppData\Mozilla\Firefox\Profiles\<Profile>\places.sqlite   
Location on Mac : /Users/<Username>/Application Support/Firefox/Profiles/<Profile>/places.sqlite 
    
###################################################################################################################################
# Firefox Browser - Google or Bind Search


SELECT
    datetime(h.visit_date / 1000000, 'unixepoch', 'localtime') AS Search_Time,
    p.url AS Search_URL,
    p.title AS Page_Title,
    CASE
        WHEN p.url LIKE '%google.com/search%' THEN 'Google'
        WHEN p.url LIKE '%bing.com/search%' THEN 'Bing'
        ELSE 'Other Search Engine'
    END AS Search_Engine
FROM moz_historyvisits h
JOIN moz_places p
    ON h.place_id = p.id
WHERE p.url LIKE '%google.com/search%'
   OR p.url LIKE '%bing.com/search%'
ORDER BY h.visit_date DESC;


###################################################################################################################################
# Firefox Browser - Browser History of Firefox

SELECT
    datetime(h.visit_date / 1000000, 'unixepoch', 'localtime') AS Visit_Time,
    p.url AS URL_Visited,
    p.title AS Page_Title,
    ref.url AS Referral_URL,
    h.visit_type AS Visit_Type
FROM moz_historyvisits h
JOIN moz_places p
    ON h.place_id = p.id
LEFT JOIN moz_historyvisits rh
    ON h.from_visit = rh.id
LEFT JOIN moz_places ref
    ON rh.place_id = ref.id
ORDER BY h.visit_date DESC;


###################################################################################################################################

# Firefox Browser - File Downloads

SELECT
    datetime(a.dateAdded / 1000000, 'unixepoch', 'localtime') AS Download_Time,
    a.content AS File_Location,
    a.source AS Download_URL,
    a.referrer AS Referral_URL,
    a.target AS Target_URL,
    a.state AS Download_State,
    a.mimeType AS MIME_Type
FROM moz_annos a
JOIN moz_anno_attributes aa
    ON a.anno_attribute_id = aa.id
WHERE aa.name = 'downloads/destinationFileURI'
ORDER BY a.dateAdded DESC;


###################################################################################################################################



###################################################################################################################################

