# مثال 979304 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979304-words-short-revup-sorted.apl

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
    لو طول(w) < 4:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown dog"), ["GOD"], "حالة 2")
تأكد_يساوي(ف("forest item the over window forest"), ["EHT"], "حالة 3")
تأكد_يساوي(ف("window silver radar bridge star over tree"), [], "حالة 4")
تأكد_يساوي(ف("night tent market window tree loop night yellow"), [], "حالة 5")
