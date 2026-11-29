# مثال 979613 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter pal, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979613-words-pal-upper-chars.apl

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
    لو w == w[::-1]:
      r.أضف(w.علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer silver eye"), 3, "حالة 2")
تأكد_يساوي(ف("banana night bridge loop purple"), 0, "حالة 3")
تأكد_يساوي(ف("garden market banana purple stone item"), 0, "حالة 4")
تأكد_يساوي(ف("pencil rocket forest star forest noon purple forest"), 4, "حالة 5")
