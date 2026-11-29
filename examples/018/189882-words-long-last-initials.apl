# مثال 189882 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter long, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189882-words-long-last-initials.apl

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
    لو طول(w) > 4:
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night eye lazy"), "t", "حالة 2")
تأكد_يساوي(ف("winter window orange code jumps fox"), "rwes", "حالة 3")
تأكد_يساوي(ف("winter radar cloud banana item brown"), "rrdan", "حالة 4")
تأكد_يساوي(ف("fox rocket radar brown ocean orange yellow"), "trnnew", "حالة 5")
