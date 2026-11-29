# مثال 716028 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرفين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter short, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716028-words-short-two-count.apl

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
      r.أضف(w[:2])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("window lazy item"), 2, "حالة 2")
تأكد_يساوي(ف("radar purple pencil loop tree summer"), 3, "حالة 3")
تأكد_يساوي(ف("garden river dog level data radar star"), 6, "حالة 4")
تأكد_يساوي(ف("over eye tree kayak data bridge noon cloud"), 7, "حالة 5")
