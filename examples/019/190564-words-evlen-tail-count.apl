# مثال 190564 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190564-words-evlen-tail-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("radar"), 0, "حالة 2")
تأكد_يساوي(ف("moon market window light banana forest"), 5, "حالة 3")
تأكد_يساوي(ف("brown cloud planet market radar summer bridge"), 4, "حالة 4")
تأكد_يساوي(ف("item rocket yellow river level loop the over pencil"), 6, "حالة 5")
