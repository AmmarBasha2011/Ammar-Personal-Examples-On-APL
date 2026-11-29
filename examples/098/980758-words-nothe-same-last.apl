# مثال 980758 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980758-words-nothe-same-last.apl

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
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list brown"), "brown", "حالة 2")
تأكد_يساوي(ف("eye summer summer winter pencil level"), "level", "حالة 3")
تأكد_يساوي(ف("apple jumps the orange stone item"), "item", "حالة 4")
تأكد_يساوي(ف("ocean quick stone pencil eye planet tree window night"), "night", "حالة 5")
