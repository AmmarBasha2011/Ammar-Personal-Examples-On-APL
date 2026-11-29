# مثال 716425 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716425-words-pal-twice-initials.apl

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
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge"), "", "حالة 2")
تأكد_يساوي(ف("cloud apple cloud star eye radar"), "er", "حالة 3")
تأكد_يساوي(ف("window purple pencil moon summer ocean data"), "", "حالة 4")
تأكد_يساوي(ف("winter apple banana level window planet brown"), "l", "حالة 5")
