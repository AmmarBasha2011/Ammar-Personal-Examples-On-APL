# مثال 453494 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453494-words-evlen-last-join.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange stone"), "e", "حالة 2")
تأكد_يساوي(ف("list night radar yellow cloud data"), "t w a", "حالة 3")
تأكد_يساوي(ف("quick over stone ocean kayak radar bridge"), "r e", "حالة 4")
تأكد_يساوي(ف("cloud lazy kayak kayak night yellow moon quick purple"), "y w n e", "حالة 5")
