# مثال 980567 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة كما هي، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter exact, map same, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980567-words-exact-same-shortest.apl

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
    لو طول(w) == 5:
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver"), "", "حالة 2")
تأكد_يساوي(ف("eye silver tree planet brown summer"), "brown", "حالة 3")
تأكد_يساوي(ف("code brown garden summer purple"), "brown", "حالة 4")
تأكد_يساوي(ف("tree rocket apple silver the winter pencil cloud"), "apple", "حالة 5")
