# مثال 191472 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191472-words-nothe-tag-distinct.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden"), 1, "حالة 2")
تأكد_يساوي(ف("light item purple rocket night dog"), 6, "حالة 3")
تأكد_يساوي(ف("summer tent pencil forest tree over"), 5, "حالة 4")
تأكد_يساوي(ف("river dog yellow jumps stone tree list garden"), 8, "حالة 5")
