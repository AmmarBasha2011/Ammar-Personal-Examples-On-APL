# مثال 979855 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979855-words-evlen-revup-join.apl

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
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver"), "REVLIS", "حالة 2")
تأكد_يساوي(ف("lazy star star data rocket orange"), "YZAL RATS RATS ATAD TEKCOR EGNARO", "حالة 3")
تأكد_يساوي(ف("the over tree fox moon"), "REVO EERT NOOM", "حالة 4")
تأكد_يساوي(ف("garden brown market the radar market tent star quick"), "NEDRAG TEKRAM TEKRAM TNET RATS", "حالة 5")
