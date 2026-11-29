# مثال 717528 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717528-words-nothe-same-initials.apl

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
تأكد_يساوي(ف("banana"), "b", "حالة 2")
تأكد_يساوي(ف("river banana fox kayak the data"), "rbfkd", "حالة 3")
تأكد_يساوي(ف("banana level eye kayak kayak brown"), "blekkb", "حالة 4")
تأكد_يساوي(ف("pencil night cloud pencil item night level orange"), "pncpinlo", "حالة 5")
