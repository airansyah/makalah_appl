from rembg import remove

with open("logo_telkom.png", "rb") as i:
  hasil =  remove(i.read())

with open("logo_telkom.png", "wb") as o:
  o.write(hasil)