# مثال 980641 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980641-words-nothe-first-count.apl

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
      r.أضف(w[0])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("river item over"), 3, "حالة 2")
تأكد_يساوي(ف("noon tree tree ocean item"), 5, "حالة 3")
تأكد_يساوي(ف("data stone over over light over list radar"), 8, "حالة 4")
تأكد_يساوي(ف("radar loop garden item tent moon banana"), 7, "حالة 5")
