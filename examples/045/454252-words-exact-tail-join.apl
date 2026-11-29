# مثال 454252 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454252-words-exact-tail-join.apl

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
    لو طول(w) == 4:
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil level planet"), "", "حالة 2")
تأكد_يساوي(ف("light brown over loop rocket"), "ver oop", "حالة 3")
تأكد_يساوي(ف("star light star cloud eye list purple"), "tar tar ist", "حالة 4")
تأكد_يساوي(ف("rocket tent noon moon bridge item moon over"), "ent oon oon tem oon ver", "حالة 5")
