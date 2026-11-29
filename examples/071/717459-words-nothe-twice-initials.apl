# مثال 717459 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717459-words-nothe-twice-initials.apl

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
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps summer kayak"), "jsk", "حالة 2")
تأكد_يساوي(ف("lazy pencil pencil star rocket brown"), "lppsrb", "حالة 3")
تأكد_يساوي(ف("tree silver orange lazy rocket"), "tsolr", "حالة 4")
تأكد_يساوي(ف("list quick over lazy purple eye"), "lqolpe", "حالة 5")
