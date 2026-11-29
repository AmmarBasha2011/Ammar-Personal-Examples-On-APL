# مثال 454322 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454322-words-nothe-upper-shortest.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree rocket tree"), "TREE", "حالة 2")
تأكد_يساوي(ف("the list rocket silver lazy"), "LIST", "حالة 3")
تأكد_يساوي(ف("fox summer the loop market planet cloud pencil"), "FOX", "حالة 4")
تأكد_يساوي(ف("ocean dog jumps apple window loop purple dog fox"), "DOG", "حالة 5")
