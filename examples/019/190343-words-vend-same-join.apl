# مثال 190343 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vend, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190343-words-vend-same-join.apl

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
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code kayak"), "code", "حالة 2")
تأكد_يساوي(ف("bridge window item over stone lazy"), "bridge stone", "حالة 3")
تأكد_يساوي(ف("level fox market noon winter night market pencil"), "", "حالة 4")
تأكد_يساوي(ف("ocean item ocean tree quick loop garden forest garden"), "tree", "حالة 5")
