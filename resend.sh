#!/usr/bin/env bash
count=0
SECONDS=0

while true; do
  ((count++))
  
  curl -s -s -s -s -s 'https://paraverse.feutech.edu.ph/briefcase/profile/pshernandez32000' \
  -H 'User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:162.0) Gecko/20100101 Firefox/162.0' \
  -H 'Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8' \
  -H 'Accept-Language: en-US,en;q=0.9' \
  -H 'Accept-Encoding: gzip, deflate, br, zstd' \
  -H 'Connection: keep-alive' \
  -H 'Cookie: visid_incap_3246990=2clWEpzZSsqQ17J6zPff4/cKGWsAAAAAQUIPAAAAAABhlhbOlPNPfZOba4vyC61c; visid_incap_3240127=+UvFuhzUS3CY/fiwvaMAFxJvImsAAAAAQUIPAAAAAABdjDsFiz2adwG53CeLoIWf; _ga_SR6Q4GLJJH=GS2.1.s1797419699$o2$g1$t1797425705$j60$l0$h0; _ga=GA1.1.135506527.1797345245; remember_me_cookie=9eccdb0878c055c689cbcd5e70f63b0571cfa75ba451b0f7cbab2decfc03d72e; mbg=s4t37mi2c59a039hgk162m1g66; incap_ses_709_3240127=/B6pF1sTuQe2vuWbjeDWCRJvImsAAAAAyCdBSu6xaGSC7EAN0x8Nbg==' \
  -H 'Upgrade-Insecure-Requests: 1' \
  -H 'Sec-Fetch-Dest: document' \
  -H 'Sec-Fetch-Mode: navigate' \
  -H 'Sec-Fetch-Site: none' \
  -H 'Sec-Fetch-User: ?1' \
  -H 'Priority: u=0, i' \
  -H 'TE: trailers'

  curl -s -s -s -s -s -s -o /dev/null -w "Status: %{http_code} | Req Time: %{time_total}s" 'https://example.com'

  echo " | Count: #$count | Total Elapsed: ${SECONDS}s"
  sleep 12
done
