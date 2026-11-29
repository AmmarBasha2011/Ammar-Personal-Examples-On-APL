# مثال 191109 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191109-words-uniq-twice-chars.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w + w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("fox winter"), 18, "حالة 2")
تأكد_يساوي(ف("garden yellow pencil banana winter star"), 44, "حالة 3")
تأكد_يساوي(ف("star level light loop tent planet silver over"), 50, "حالة 4")
تأكد_يساوي(ف("eye data quick winter eye window stone planet"), 44, "حالة 5")
