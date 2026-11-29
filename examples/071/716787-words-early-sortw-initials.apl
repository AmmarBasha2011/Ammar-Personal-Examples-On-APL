# مثال 716787 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter early, map sortw, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716787-words-early-sortw-initials.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river lazy fox"), "af", "حالة 2")
تأكد_يساوي(ف("night data orange silver night"), "a", "حالة 3")
تأكد_يساوي(ف("stone rocket radar tent ocean cloud light"), "cg", "حالة 4")
تأكد_يساوي(ف("stone summer star star radar jumps radar moon"), "j", "حالة 5")
