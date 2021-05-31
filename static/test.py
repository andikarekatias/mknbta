import requests
import json
from bs4 import BeautifulSoup

url = "https://mediakepri.co.id/wp-json/wp/v2/posts?categories=21122&per_page=100"
r = requests.get(url).json
soup = BeautifulSoup(r("content_html"))

print(soup)

# for link in links:
#     print("<a href='%s'>%s</a>" %(link.get("href"), link.text))
