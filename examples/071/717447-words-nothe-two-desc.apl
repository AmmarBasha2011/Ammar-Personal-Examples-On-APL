# مثال 717447 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717447-words-nothe-two-desc.apl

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
    لو w != "the":
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow"), ["ye"], "حالة 2")
تأكد_يساوي(ف("banana rocket bridge forest dog forest"), ["ro", "fo", "fo", "do", "br", "ba"], "حالة 3")
تأكد_يساوي(ف("data market garden code orange"), ["or", "ma", "ga", "da", "co"], "حالة 4")
تأكد_يساوي(ف("ocean the pencil market tent kayak silver tree"), ["tr", "te", "si", "pe", "oc", "ma", "ka"], "حالة 5")
