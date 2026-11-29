# مثال 980979 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter late, map last, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980979-words-late-last-shortest.apl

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
    لو w[0] >= "m":
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket stone"), "t", "حالة 2")
تأكد_يساوي(ف("stone moon bridge quick yellow over"), "e", "حالة 3")
تأكد_يساوي(ف("list stone purple ocean light rocket kayak river"), "e", "حالة 4")
تأكد_يساوي(ف("light quick night fox winter list moon"), "k", "حالة 5")
