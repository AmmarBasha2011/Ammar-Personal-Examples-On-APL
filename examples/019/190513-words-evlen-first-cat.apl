# مثال 190513 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190513-words-evlen-first-cat.apl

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
تأكد_يساوي(ف("banana list noon"), "bln", "حالة 2")
تأكد_يساوي(ف("orange code list fox noon brown"), "ocln", "حالة 3")
تأكد_يساوي(ف("rocket silver quick star garden noon banana level"), "rssgnb", "حالة 4")
تأكد_يساوي(ف("loop lazy window data cloud tent data"), "llwdtd", "حالة 5")
