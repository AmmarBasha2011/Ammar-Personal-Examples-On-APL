# مثال 716414 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter pal, map last, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716414-words-pal-last-distinct.apl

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
      r.أضف(w[-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter noon stone"), 1, "حالة 2")
تأكد_يساوي(ف("star noon apple level noon forest"), 2, "حالة 3")
تأكد_يساوي(ف("yellow ocean forest silver loop cloud"), 0, "حالة 4")
تأكد_يساوي(ف("data market banana noon light data radar dog winter"), 2, "حالة 5")
