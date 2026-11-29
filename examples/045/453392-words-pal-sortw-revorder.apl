# مثال 453392 — جملة: ناخد الكلمات المتماثلة، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter pal, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453392-words-pal-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the fox"), [], "حالة 2")
تأكد_يساوي(ف("tent yellow river market ocean"), [], "حالة 3")
تأكد_يساوي(ف("light banana data window list level pencil light"), ["eellv"], "حالة 4")
تأكد_يساوي(ف("purple cloud silver eye kayak light"), ["aakky", "eey"], "حالة 5")
