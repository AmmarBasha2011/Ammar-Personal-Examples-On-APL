# مثال 454393 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454393-words-nothe-last-chars.apl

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
      r.أضف(w[-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge"), 1, "حالة 2")
تأكد_يساوي(ف("purple lazy eye kayak bridge level"), 6, "حالة 3")
تأكد_يساوي(ف("forest silver purple apple level dog yellow bridge"), 8, "حالة 4")
تأكد_يساوي(ف("stone eye stone dog orange market"), 6, "حالة 5")
