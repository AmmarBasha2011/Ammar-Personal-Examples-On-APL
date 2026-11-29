# مثال 454056 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter uniq, map last, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454056-words-uniq-last-distinct.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("light item purple"), 2, "حالة 2")
تأكد_يساوي(ف("light kayak rocket quick rocket light"), 2, "حالة 3")
تأكد_يساوي(ف("river star over orange planet"), 3, "حالة 4")
تأكد_يساوي(ف("moon tent noon pencil cloud window list"), 3, "حالة 5")
