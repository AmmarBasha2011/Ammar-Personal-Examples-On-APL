# مثال 190626 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190626-words-evlen-same-revorder.apl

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
تأكد_يساوي(ف("orange stone over"), ["over", "orange"], "حالة 2")
تأكد_يساوي(ف("garden list over tree"), ["tree", "over", "list", "garden"], "حالة 3")
تأكد_يساوي(ف("ocean tree ocean forest summer eye kayak night"), ["summer", "forest", "tree"], "حالة 4")
تأكد_يساوي(ف("yellow item light banana data data"), ["data", "data", "banana", "item", "yellow"], "حالة 5")
