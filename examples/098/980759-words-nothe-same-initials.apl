# مثال 980759 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980759-words-nothe-same-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket list data"), "rld", "حالة 2")
تأكد_يساوي(ف("tree rocket rocket bridge"), "trrb", "حالة 3")
تأكد_يساوي(ف("over garden moon moon eye cloud item data"), "ogmmecid", "حالة 4")
تأكد_يساوي(ف("lazy eye forest bridge moon over dog pencil"), "lefbmodp", "حالة 5")
