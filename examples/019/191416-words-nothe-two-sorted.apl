# مثال 191416 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191416-words-nothe-two-sorted.apl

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
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), ["ni"], "حالة 2")
تأكد_يساوي(ف("night planet garden eye summer river"), ["ey", "ga", "ni", "pl", "ri", "su"], "حالة 3")
تأكد_يساوي(ف("loop fox over yellow loop"), ["fo", "lo", "lo", "ov", "ye"], "حالة 4")
تأكد_يساوي(ف("summer jumps loop fox tree light brown"), ["br", "fo", "ju", "li", "lo", "su", "tr"], "حالة 5")
