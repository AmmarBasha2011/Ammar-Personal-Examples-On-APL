# مثال 979658 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter pal, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979658-words-pal-two-revorder.apl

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
    لو w == w[::-1]:
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick winter radar"), ["ra"], "حالة 2")
تأكد_يساوي(ف("ocean stone star eye tent"), ["ey"], "حالة 3")
تأكد_يساوي(ف("level banana tent noon silver yellow tree over"), ["no", "le"], "حالة 4")
تأكد_يساوي(ف("winter brown apple banana night window planet"), [], "حالة 5")
