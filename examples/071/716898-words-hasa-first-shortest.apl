# مثال 716898 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716898-words-hasa-first-shortest.apl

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
    لو "a" في w:
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market"), "m", "حالة 2")
تأكد_يساوي(ف("yellow radar noon quick planet noon"), "r", "حالة 3")
تأكد_يساوي(ف("tree quick item planet fox planet"), "p", "حالة 4")
تأكد_يساوي(ف("data noon rocket the the loop stone fox market"), "d", "حالة 5")
