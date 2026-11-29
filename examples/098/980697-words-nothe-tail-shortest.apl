# مثال 980697 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980697-words-nothe-tail-shortest.apl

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
    لو w != "the":
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick night night"), "uick", "حالة 2")
تأكد_يساوي(ف("noon silver stone stone purple light"), "oon", "حالة 3")
تأكد_يساوي(ف("stone brown data rocket light kayak night window"), "ata", "حالة 4")
تأكد_يساوي(ف("yellow rocket eye light apple bridge purple"), "ye", "حالة 5")
