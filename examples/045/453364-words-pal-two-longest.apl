# مثال 453364 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرفين، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter pal, map two, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453364-words-pal-two-longest.apl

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
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple dog lazy"), "", "حالة 2")
تأكد_يساوي(ف("silver banana loop night noon"), "no", "حالة 3")
تأكد_يساوي(ف("tent star apple river forest winter planet"), "", "حالة 4")
تأكد_يساوي(ف("bridge silver jumps code brown eye banana forest level"), "ey", "حالة 5")
