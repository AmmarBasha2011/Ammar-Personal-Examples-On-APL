# مثال 453137 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة كما هي، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter vstart, map same, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453137-words-vstart-same-initials.apl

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
      r.أضف(w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent silver"), "", "حالة 2")
تأكد_يساوي(ف("market winter list river"), "", "حالة 3")
تأكد_يساوي(ف("tree item quick brown light jumps summer stone"), "i", "حالة 4")
تأكد_يساوي(ف("river banana yellow orange window banana light pencil star"), "o", "حالة 5")
