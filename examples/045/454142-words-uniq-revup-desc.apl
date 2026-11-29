# مثال 454142 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454142-words-uniq-revup-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak noon"), [], "حالة 2")
تأكد_يساوي(ف("tent code moon stone"), ["ENOTS", "EDOC"], "حالة 3")
تأكد_يساوي(ف("purple loop code market night silver"), ["THGIN", "TEKRAM", "REVLIS", "EDOC"], "حالة 4")
تأكد_يساوي(ف("data code window dog forest forest"), ["TSEROF", "TSEROF", "GOD", "EDOC"], "حالة 5")
