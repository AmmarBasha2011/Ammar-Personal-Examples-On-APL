# مثال 717452 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717452-words-nothe-twice-shortest.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown list banana"), "listlist", "حالة 2")
تأكد_يساوي(ف("rocket garden river night"), "riverriver", "حالة 3")
تأكد_يساوي(ف("list rocket pencil purple tent"), "listlist", "حالة 4")
تأكد_يساوي(ف("code market tent list winter list market eye"), "eyeeye", "حالة 5")
