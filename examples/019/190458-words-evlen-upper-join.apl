# مثال 190458 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190458-words-evlen-upper-join.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market ocean winter"), "MARKET WINTER", "حالة 2")
تأكد_يساوي(ف("brown rocket bridge radar"), "ROCKET BRIDGE", "حالة 3")
تأكد_يساوي(ف("code garden star tent bridge the star fox"), "CODE GARDEN STAR TENT BRIDGE STAR", "حالة 4")
تأكد_يساوي(ف("night winter level eye river brown kayak stone star"), "WINTER STAR", "حالة 5")
