# مثال 717524 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717524-words-nothe-same-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("orange level banana"), 17, "حالة 2")
تأكد_يساوي(ف("star pencil rocket brown ocean"), 26, "حالة 3")
تأكد_يساوي(ف("noon moon the purple level noon data planet"), 33, "حالة 4")
تأكد_يساوي(ف("the market apple night fox data ocean purple"), 34, "حالة 5")
