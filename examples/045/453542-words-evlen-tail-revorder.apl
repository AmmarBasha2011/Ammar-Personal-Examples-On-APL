# مثال 453542 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453542-words-evlen-tail-revorder.apl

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
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple list bridge"), ["ridge", "ist", "urple"], "حالة 2")
تأكد_يساوي(ف("river banana apple list rocket"), ["ocket", "ist", "anana"], "حالة 3")
تأكد_يساوي(ف("bridge code silver code data star"), ["tar", "ata", "ode", "ilver", "ode", "ridge"], "حالة 4")
تأكد_يساوي(ف("item ocean orange rocket eye ocean light noon"), ["oon", "ocket", "range", "tem"], "حالة 5")
