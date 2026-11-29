# مثال 191811 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191811-words-late-revup-desc.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick river"), ["REVIR", "KCIUQ"], "حالة 2")
تأكد_يساوي(ف("summer night fox level cloud"), ["THGIN", "REMMUS"], "حالة 3")
تأكد_يساوي(ف("silver level forest quick yellow winter orange"), ["WOLLEY", "REVLIS", "RETNIW", "KCIUQ", "EGNARO"], "حالة 4")
تأكد_يساوي(ف("forest apple tent planet lazy jumps winter window bridge"), ["WODNIW", "TNET", "TENALP", "RETNIW"], "حالة 5")
