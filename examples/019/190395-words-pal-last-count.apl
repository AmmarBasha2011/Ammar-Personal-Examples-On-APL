# مثال 190395 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter pal, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190395-words-pal-last-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("ocean"), 0, "حالة 2")
تأكد_يساوي(ف("pencil quick brown star orange"), 0, "حالة 3")
تأكد_يساوي(ف("eye ocean summer cloud apple dog forest eye"), 2, "حالة 4")
تأكد_يساوي(ف("ocean loop eye loop night data code ocean banana"), 1, "حالة 5")
