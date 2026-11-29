# مثال 716637 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716637-words-evlen-same-revorder.apl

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
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data"), ["data"], "حالة 2")
تأكد_يساوي(ف("noon stone noon cloud level list"), ["list", "noon", "noon"], "حالة 3")
تأكد_يساوي(ف("light apple window yellow window orange tree"), ["tree", "orange", "window", "yellow", "window"], "حالة 4")
تأكد_يساوي(ف("forest yellow bridge over quick dog the"), ["over", "bridge", "yellow", "forest"], "حالة 5")
