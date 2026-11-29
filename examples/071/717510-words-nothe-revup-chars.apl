# مثال 717510 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717510-words-nothe-revup-chars.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("list"), 4, "حالة 2")
تأكد_يساوي(ف("apple dog forest brown list tree"), 27, "حالة 3")
تأكد_يساوي(ف("ocean quick level bridge loop over rocket"), 35, "حالة 4")
تأكد_يساوي(ف("eye banana star tent winter garden code bridge apple"), 44, "حالة 5")
