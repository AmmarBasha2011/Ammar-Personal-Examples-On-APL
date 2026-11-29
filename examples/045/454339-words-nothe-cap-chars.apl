# مثال 454339 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454339-words-nothe-cap-chars.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tent"), 4, "حالة 2")
تأكد_يساوي(ف("over orange forest apple forest"), 27, "حالة 3")
تأكد_يساوي(ف("item window winter bridge market stone garden cloud"), 44, "حالة 4")
تأكد_يساوي(ف("list lazy river brown summer silver item yellow over"), 44, "حالة 5")
