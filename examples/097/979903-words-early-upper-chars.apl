# مثال 979903 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter early, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979903-words-early-upper-chars.apl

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
    لو w[0] < "m":
      r.أضف(w.علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud level purple"), 10, "حالة 2")
تأكد_يساوي(ف("purple tree tree bridge river"), 6, "حالة 3")
تأكد_يساوي(ف("orange summer ocean quick the lazy"), 4, "حالة 4")
تأكد_يساوي(ف("garden night night silver summer cloud purple"), 11, "حالة 5")
