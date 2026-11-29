# مثال 716645 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716645-words-evlen-stars-longest.apl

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
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean purple jumps"), "*purple*", "حالة 2")
تأكد_يساوي(ف("apple ocean orange summer window"), "*orange*", "حالة 3")
تأكد_يساوي(ف("planet pencil radar tent summer brown"), "*planet*", "حالة 4")
تأكد_يساوي(ف("fox yellow stone purple orange summer"), "*yellow*", "حالة 5")
