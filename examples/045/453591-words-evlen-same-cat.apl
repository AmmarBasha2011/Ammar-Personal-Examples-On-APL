# مثال 453591 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453591-words-evlen-same-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest"), "forest", "حالة 2")
تأكد_يساوي(ف("noon eye winter moon data"), "noonwintermoondata", "حالة 3")
تأكد_يساوي(ف("jumps silver purple the cloud star"), "silverpurplestar", "حالة 4")
تأكد_يساوي(ف("summer pencil market cloud tent eye"), "summerpencilmarkettent", "حالة 5")
