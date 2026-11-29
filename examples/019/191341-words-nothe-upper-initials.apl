# مثال 191341 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191341-words-nothe-upper-initials.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar tent"), "RT", "حالة 2")
تأكد_يساوي(ف("rocket loop river cloud"), "RLRC", "حالة 3")
تأكد_يساوي(ف("moon yellow window rocket night market"), "MYWRNM", "حالة 4")
تأكد_يساوي(ف("stone yellow rocket orange banana the quick"), "SYROBQ", "حالة 5")
