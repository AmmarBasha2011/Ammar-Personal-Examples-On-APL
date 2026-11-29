# مثال 190525 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map last, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190525-words-evlen-last-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "n", "حالة 2")
تأكد_يساوي(ف("the lazy orange window tree planet"), "yewet", "حالة 3")
تأكد_يساوي(ف("loop cloud pencil apple loop bridge apple purple"), "plpee", "حالة 4")
تأكد_يساوي(ف("summer item cloud star bridge kayak silver light"), "rmrer", "حالة 5")
