# مثال 716031 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق أول حرفين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter short, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716031-words-short-two-distinct.apl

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
      r.أضف(w[:2])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("apple fox"), 1, "حالة 2")
تأكد_يساوي(ف("market forest star item brown"), 2, "حالة 3")
تأكد_يساوي(ف("cloud winter river star stone light"), 1, "حالة 4")
تأكد_يساوي(ف("garden cloud star market list radar star jumps level"), 2, "حالة 5")
