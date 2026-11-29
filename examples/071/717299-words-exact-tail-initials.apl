# مثال 717299 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter exact, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717299-words-exact-tail-initials.apl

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
      r.أضف(w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level noon"), "o", "حالة 2")
تأكد_يساوي(ف("tree code jumps level forest yellow"), "ro", "حالة 3")
تأكد_يساوي(ف("garden forest eye tree level forest forest"), "r", "حالة 4")
تأكد_يساوي(ف("silver level orange kayak banana brown loop tent"), "oe", "حالة 5")
