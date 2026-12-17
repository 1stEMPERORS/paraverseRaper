#!/usr/bin/env bash
count=0
SECONDS=0
batch_size=50 # 50 requests × 12s = 1 ntfy ping every 10 minutes

while true; do
  ((count++))
  
  curl --url 'https://paraverse.feutech.edu.ph/briefcase/profile/pshernandez32000' \
  -H 'accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/jxl,image/avif,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.7' \
  -H 'accept-language: en-PH,en-US;q=0.9,en;q=0.8' \
  -H 'cache-control: max-age=0' \
  -b 'mbg=frcddbosi5qdnr5j95gsp9lr7j; visid_incap_3240127=AF7YfRPURRqFikjr4Gv+9Il0ImsAAAAAQUIPAAAAAAAEY3WaVhchaEd3FItZyPy4; _ga=GA1.1.1884920120.1797420173; incap_ses_709_3240127=Z1IsDRgMk2r9R66ejeDWCbpbI2sAAAAA+jhgGKfF/y22w1GKELt4Aw==; _ga_SR6Q4GLJJH=GS2.1.s1797479355$o2$g0$t1797479355$j60$l0$h0' \
  -H 'priority: u=0, i' \
  -H 'sec-ch-ua: "Google Chrome";v="159", "Not/A)Brand";v="8", "Chromium";v="159"' \
  -H 'sec-ch-ua-mobile: ?0' \
  -H 'sec-ch-ua-platform: "Windows"' \
  -H 'sec-fetch-dest: document' \
  -H 'sec-fetch-mode: navigate' \
  -H 'sec-fetch-site: none' \
  -H 'sec-fetch-user: ?1' \
  -H 'upgrade-insecure-requests: 1' \
  -H 'user-agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36'
  
  echo " | Count: #$count | Total Elapsed: ${SECONDS}s"

  # Ping ntfy.sh every 50 requests (every 10 minutes)
  if (( count % batch_size == 0 )); then
    curl -s -H "Title: Resend Batch #$((count / batch_size)) (chrome cookies)" \
      -d "Count: #$count | Total Elapsed: ${SECONDS}s ($(TZ='Asia/Manila' date '+%I:%M %p PHT'))" \
      ntfy.sh/0iCo0LvnU9IaNFEP > /dev/null
  fi

  sleep 9
done
