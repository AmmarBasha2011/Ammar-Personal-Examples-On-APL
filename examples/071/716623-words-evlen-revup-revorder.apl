# مثال 716623 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716623-words-evlen-revup-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent radar star"), ["RATS", "TNET"], "حالة 2")
تأكد_يساوي(ف("eye dog data tree forest forest"), ["TSEROF", "TSEROF", "EERT", "ATAD"], "حالة 3")
تأكد_يساوي(ف("over night moon summer jumps river"), ["REMMUS", "NOOM", "REVO"], "حالة 4")
تأكد_يساوي(ف("night silver star night winter eye planet summer"), ["REMMUS", "TENALP", "RETNIW", "RATS", "REVLIS"], "حالة 5")
