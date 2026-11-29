# مثال 453329 — جملة: ناخد الكلمات المتماثلة، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter pal, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453329-words-pal-cap-revorder.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item noon fox"), ["Noon"], "حالة 2")
تأكد_يساوي(ف("tent brown brown cloud"), [], "حالة 3")
تأكد_يساوي(ف("orange planet data planet kayak moon"), ["Kayak"], "حالة 4")
تأكد_يساوي(ف("brown star fox cloud tent stone level level orange"), ["Level", "Level"], "حالة 5")
