# مثال 191473 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191473-words-nothe-tag-chars.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("radar purple"), 4, "حالة 2")
تأكد_يساوي(ف("fox fox the star winter star"), 10, "حالة 3")
تأكد_يساوي(ف("cloud jumps orange purple summer loop quick noon"), 16, "حالة 4")
تأكد_يساوي(ف("jumps bridge yellow quick list tree over yellow"), 16, "حالة 5")
