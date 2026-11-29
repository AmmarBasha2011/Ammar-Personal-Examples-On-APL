# مثال 190466 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190466-words-evlen-upper-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code market"), ["MARKET", "CODE"], "حالة 2")
تأكد_يساوي(ف("kayak bridge radar orange silver"), ["SILVER", "ORANGE", "BRIDGE"], "حالة 3")
تأكد_يساوي(ف("moon level data list quick star tent item"), ["ITEM", "TENT", "STAR", "LIST", "DATA", "MOON"], "حالة 4")
تأكد_يساوي(ف("light kayak loop yellow window quick"), ["WINDOW", "YELLOW", "LOOP"], "حالة 5")
