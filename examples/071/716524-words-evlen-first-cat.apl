# مثال 716524 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716524-words-evlen-first-cat.apl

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
      r.أضف(w[0])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data"), "d", "حالة 2")
تأكد_يساوي(ف("level market river code stone"), "mc", "حالة 3")
تأكد_يساوي(ف("market noon winter market apple light lazy light"), "mnwml", "حالة 4")
تأكد_يساوي(ف("radar window night forest cloud brown tree loop list"), "wftll", "حالة 5")
