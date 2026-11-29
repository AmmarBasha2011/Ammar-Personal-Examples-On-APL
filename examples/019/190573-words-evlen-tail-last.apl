# مثال 190573 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190573-words-evlen-tail-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox planet"), "lanet", "حالة 2")
تأكد_يساوي(ف("list market forest apple light"), "orest", "حالة 3")
تأكد_يساوي(ف("banana banana planet code planet pencil over market"), "arket", "حالة 4")
تأكد_يساوي(ف("bridge tree tree data moon night"), "oon", "حالة 5")
