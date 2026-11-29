# مثال 979818 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979818-words-evlen-tail-shortest.apl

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
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star forest pencil"), "tar", "حالة 2")
تأكد_يساوي(ف("forest winter rocket forest banana"), "orest", "حالة 3")
تأكد_يساوي(ف("stone data lazy cloud garden loop"), "ata", "حالة 4")
تأكد_يساوي(ف("forest radar item tree fox over jumps moon brown"), "tem", "حالة 5")
