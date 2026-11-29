# مثال 979415 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter vstart, map revup, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979415-words-vstart-revup-chars.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[::-1].علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("over cloud apple"), 9, "حالة 2")
تأكد_يساوي(ف("market garden forest moon stone"), 0, "حالة 3")
تأكد_يساوي(ف("winter dog window over radar level banana"), 4, "حالة 4")
تأكد_يساوي(ف("tree radar window yellow banana jumps"), 0, "حالة 5")
