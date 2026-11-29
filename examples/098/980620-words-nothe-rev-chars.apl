# مثال 980620 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980620-words-nothe-rev-chars.apl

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
      r.أضف(w[::-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("dog eye"), 6, "حالة 2")
تأكد_يساوي(ف("yellow fox dog dog lazy cloud"), 24, "حالة 3")
تأكد_يساوي(ف("night item kayak rocket summer"), 26, "حالة 4")
تأكد_يساوي(ف("the data night winter star radar forest market yellow"), 42, "حالة 5")
