# مثال 452900 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452900-words-long-revup-desc.apl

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
    لو طول(w) > 4:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data tree"), [], "حالة 2")
تأكد_يساوي(ف("quick ocean brown garden bridge"), ["NWORB", "NEDRAG", "NAECO", "KCIUQ", "EGDIRB"], "حالة 3")
تأكد_يساوي(ف("star night brown cloud purple tent kayak"), ["THGIN", "NWORB", "KAYAK", "ELPRUP", "DUOLC"], "حالة 4")
تأكد_يساوي(ف("silver apple river planet rocket garden"), ["TENALP", "TEKCOR", "REVLIS", "REVIR", "NEDRAG", "ELPPA"], "حالة 5")
