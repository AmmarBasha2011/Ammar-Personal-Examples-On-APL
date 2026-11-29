# مثال 979308 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق العكس بحروف كبيرة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter short, map revup, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979308-words-short-revup-initials.apl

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
    لو طول(w) < 5:
      r.أضف(w[::-1].علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "", "حالة 2")
تأكد_يساوي(ف("window silver list stone fox tent"), "TXT", "حالة 3")
تأكد_يساوي(ف("forest forest window orange banana item"), "M", "حالة 4")
تأكد_يساوي(ف("rocket the purple level ocean code ocean orange silver"), "EE", "حالة 5")
