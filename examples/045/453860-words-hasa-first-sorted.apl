# مثال 453860 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453860-words-hasa-first-sorted.apl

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
    لو "a" في w:
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar quick"), ["r"], "حالة 2")
تأكد_يساوي(ف("star kayak garden summer dog the"), ["g", "k", "s"], "حالة 3")
تأكد_يساوي(ف("radar lazy banana river tree level garden"), ["b", "g", "l", "r"], "حالة 4")
تأكد_يساوي(ف("brown silver apple summer quick orange"), ["a", "o"], "حالة 5")
