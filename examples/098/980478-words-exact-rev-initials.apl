# مثال 980478 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter exact, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980478-words-exact-rev-initials.apl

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
    لو طول(w) == 4:
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps banana"), "", "حالة 2")
تأكد_يساوي(ف("fox purple banana lazy night quick"), "y", "حالة 3")
تأكد_يساوي(ف("moon item tent loop item star item ocean"), "nmtpmrm", "حالة 4")
تأكد_يساوي(ف("bridge night banana banana quick summer river"), "", "حالة 5")
