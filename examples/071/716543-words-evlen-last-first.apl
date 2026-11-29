# مثال 716543 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716543-words-evlen-last-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud light yellow"), "w", "حالة 2")
تأكد_يساوي(ف("winter planet brown radar moon light"), "r", "حالة 3")
تأكد_يساوي(ف("kayak ocean star pencil cloud summer list"), "r", "حالة 4")
تأكد_يساوي(ف("radar bridge orange banana quick garden planet lazy"), "e", "حالة 5")
