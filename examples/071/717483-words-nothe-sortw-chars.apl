# مثال 717483 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717483-words-nothe-sortw-chars.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("banana"), 6, "حالة 2")
تأكد_يساوي(ف("the tree lazy rocket tree"), 18, "حالة 3")
تأكد_يساوي(ف("summer item stone dog data light fox"), 30, "حالة 4")
تأكد_يساوي(ف("silver tent ocean loop quick orange planet cloud apple"), 46, "حالة 5")
