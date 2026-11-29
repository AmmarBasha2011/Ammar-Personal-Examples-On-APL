# مثال 454247 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454247-words-exact-twice-revorder.apl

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
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean moon noon"), ["noonnoon", "moonmoon"], "حالة 2")
تأكد_يساوي(ف("moon star pencil yellow"), ["starstar", "moonmoon"], "حالة 3")
تأكد_يساوي(ف("radar level the summer river kayak rocket over"), ["overover"], "حالة 4")
تأكد_يساوي(ف("garden summer river ocean moon the"), ["moonmoon"], "حالة 5")
