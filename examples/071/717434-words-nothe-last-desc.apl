# مثال 717434 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717434-words-nothe-last-desc.apl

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
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree kayak"), ["k", "e"], "حالة 2")
تأكد_يساوي(ف("ocean code summer tree bridge yellow"), ["w", "r", "n", "e", "e", "e"], "حالة 3")
تأكد_يساوي(ف("brown dog river ocean fox"), ["x", "r", "n", "n", "g"], "حالة 4")
تأكد_يساوي(ف("stone moon data summer ocean forest night list"), ["t", "t", "t", "r", "n", "n", "e", "a"], "حالة 5")
