# مثال 979647 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter pal, map last, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979647-words-pal-last-cat.apl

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
      r.أضف(w[-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level moon silver"), "l", "حالة 2")
تأكد_يساوي(ف("summer apple dog over summer"), "", "حالة 3")
تأكد_يساوي(ف("kayak star noon apple pencil purple pencil jumps"), "kn", "حالة 4")
تأكد_يساوي(ف("item bridge stone summer list market window"), "", "حالة 5")
