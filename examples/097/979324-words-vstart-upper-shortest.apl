# مثال 979324 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق التحويل لكبير، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter vstart, map upper, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979324-words-vstart-upper-shortest.apl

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
    لو w[0] في "aeiou":
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket apple apple"), "APPLE", "حالة 2")
تأكد_يساوي(ف("jumps river level moon"), "", "حالة 3")
تأكد_يساوي(ف("dog item the purple forest window light"), "ITEM", "حالة 4")
تأكد_يساوي(ف("night list over radar banana orange summer code"), "OVER", "حالة 5")
