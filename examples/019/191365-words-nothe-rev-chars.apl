# مثال 191365 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191365-words-nothe-rev-chars.apl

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
تأكد_يساوي(ف("yellow"), 6, "حالة 2")
تأكد_يساوي(ف("banana star night bridge"), 21, "حالة 3")
تأكد_يساوي(ف("fox silver noon data lazy lazy jumps winter"), 36, "حالة 4")
تأكد_يساوي(ف("fox stone night lazy purple banana moon ocean orange"), 44, "حالة 5")
