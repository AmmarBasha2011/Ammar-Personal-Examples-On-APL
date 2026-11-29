# مثال 454763 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454763-words-late-sortw-initials.apl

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
    لو w[0] >= "m":
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone"), "e", "حالة 2")
تأكد_يساوي(ف("bridge apple level kayak"), "", "حالة 3")
تأكد_يساوي(ف("ocean bridge winter moon summer level banana noon"), "aemen", "حالة 4")
تأكد_يساوي(ف("night code lazy dog bridge bridge lazy forest"), "g", "حالة 5")
