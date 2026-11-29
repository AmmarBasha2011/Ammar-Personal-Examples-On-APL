# مثال 453072 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق آخر حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter vstart, map last, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453072-words-vstart-last-cat.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list quick tent"), "", "حالة 2")
تأكد_يساوي(ف("ocean cloud market noon loop winter"), "n", "حالة 3")
تأكد_يساوي(ف("tent apple the garden orange tree"), "ee", "حالة 4")
تأكد_يساوي(ف("brown rocket moon purple night pencil banana level yellow"), "", "حالة 5")
