# مثال 979287 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979287-words-short-tail-revorder.apl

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
    لو طول(w) < 5:
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple tent tent"), ["ent", "ent"], "حالة 2")
تأكد_يساوي(ف("data forest orange planet"), ["ata"], "حالة 3")
تأكد_يساوي(ف("market lazy window light eye light stone"), ["ye", "azy"], "حالة 4")
تأكد_يساوي(ف("summer data tent brown over jumps"), ["ver", "ent", "ata"], "حالة 5")
