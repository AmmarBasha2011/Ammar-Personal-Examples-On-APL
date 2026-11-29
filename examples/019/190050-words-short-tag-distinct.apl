# مثال 190050 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرف مع الطول، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter short, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190050-words-short-tag-distinct.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest fox"), 1, "حالة 2")
تأكد_يساوي(ف("planet market fox code jumps"), 3, "حالة 3")
تأكد_يساوي(ف("the stone tree winter window moon data noon"), 6, "حالة 4")
تأكد_يساوي(ف("loop cloud the garden purple cloud window lazy"), 3, "حالة 5")
