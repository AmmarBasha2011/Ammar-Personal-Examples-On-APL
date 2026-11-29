# مثال 715983 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715983-words-long-stars-revorder.apl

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
    لو طول(w) > 3:
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye market"), ["*market*"], "حالة 2")
تأكد_يساوي(ف("item stone code quick yellow"), ["*yellow*", "*quick*", "*code*", "*stone*", "*item*"], "حالة 3")
تأكد_يساوي(ف("stone eye tree the level"), ["*level*", "*tree*", "*stone*"], "حالة 4")
تأكد_يساوي(ف("light tent moon quick the jumps jumps moon"), ["*moon*", "*jumps*", "*jumps*", "*quick*", "*moon*", "*tent*", "*light*"], "حالة 5")
