# مثال 190401 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرفين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter pal, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190401-words-pal-two-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data cloud banana"), 0, "حالة 2")
تأكد_يساوي(ف("river planet fox jumps market jumps"), 0, "حالة 3")
تأكد_يساوي(ف("market purple cloud purple cloud kayak eye"), 2, "حالة 4")
تأكد_يساوي(ف("radar stone purple jumps tent night"), 1, "حالة 5")
