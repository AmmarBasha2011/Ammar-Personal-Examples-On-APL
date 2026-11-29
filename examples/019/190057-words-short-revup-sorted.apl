# مثال 190057 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190057-words-short-revup-sorted.apl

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
    لو طول(w) < 6:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item kayak dog"), ["GOD", "KAYAK", "METI"], "حالة 2")
تأكد_يساوي(ف("radar river market radar night"), ["RADAR", "RADAR", "REVIR", "THGIN"], "حالة 3")
تأكد_يساوي(ف("over forest apple winter ocean"), ["ELPPA", "NAECO", "REVO"], "حالة 4")
تأكد_يساوي(ف("noon the list radar garden pencil forest"), ["EHT", "NOON", "RADAR", "TSIL"], "حالة 5")
