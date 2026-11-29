# مثال 980569 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق الكلمة كما هي، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980569-words-exact-same-distinct.apl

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
    لو طول(w) == 3:
      r.أضف(w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("fox river ocean"), 1, "حالة 2")
تأكد_يساوي(ف("star code night eye radar moon"), 1, "حالة 3")
تأكد_يساوي(ف("bridge code noon river banana tent"), 0, "حالة 4")
تأكد_يساوي(ف("winter rocket the eye cloud garden banana ocean banana"), 2, "حالة 5")
