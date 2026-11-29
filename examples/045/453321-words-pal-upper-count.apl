# مثال 453321 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter pal, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453321-words-pal-upper-count.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w == w[::-1]:
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market noon level"), 2, "حالة 2")
تأكد_يساوي(ف("winter apple kayak silver fox level"), 2, "حالة 3")
تأكد_يساوي(ف("purple tree item forest bridge cloud"), 0, "حالة 4")
تأكد_يساوي(ف("night summer level yellow banana market river silver"), 1, "حالة 5")
