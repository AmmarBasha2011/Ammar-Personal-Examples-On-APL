# مثال 979455 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter vend, map cap, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979455-words-vend-cap-shortest.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "Apple", "حالة 2")
تأكد_يساوي(ف("over moon tree market night pencil"), "Tree", "حالة 3")
تأكد_يساوي(ف("planet planet rocket noon fox jumps orange data"), "Data", "حالة 4")
تأكد_يساوي(ف("jumps data brown rocket list over light"), "Data", "حالة 5")
