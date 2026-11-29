# مثال 454017 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454017-words-uniq-rev-chars.apl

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
      r.أضف(w[::-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("ocean river loop"), 5, "حالة 2")
تأكد_يساوي(ف("code the market tree data window"), 13, "حالة 3")
تأكد_يساوي(ف("ocean pencil silver window window stone moon"), 22, "حالة 4")
تأكد_يساوي(ف("dog fox lazy silver river river quick pencil cloud"), 32, "حالة 5")
