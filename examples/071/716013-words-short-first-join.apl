# مثال 716013 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716013-words-short-first-join.apl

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
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the summer summer"), "t", "حالة 2")
تأكد_يساوي(ف("window jumps kayak river radar jumps"), "j k r r j", "حالة 3")
تأكد_يساوي(ف("apple brown kayak stone silver light kayak noon"), "a b k s l k n", "حالة 4")
تأكد_يساوي(ف("radar bridge brown planet tent river apple jumps level"), "r b t r a j l", "حالة 5")
