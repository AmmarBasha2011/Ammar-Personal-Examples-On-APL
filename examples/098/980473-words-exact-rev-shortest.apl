# مثال 980473 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق عكس الكلمة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter exact, map rev, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980473-words-exact-rev-shortest.apl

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
    لو طول(w) == 3:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light quick fox"), "xof", "حالة 2")
تأكد_يساوي(ف("market jumps yellow list dog forest"), "god", "حالة 3")
تأكد_يساوي(ف("radar summer lazy level ocean summer tree list"), "", "حالة 4")
تأكد_يساوي(ف("kayak kayak cloud tent quick tent"), "", "حالة 5")
