# مثال 980447 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980447-words-exact-upper-join.apl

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
    لو طول(w) == 5:
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden jumps"), "JUMPS", "حالة 2")
تأكد_يساوي(ف("loop planet silver night purple"), "NIGHT", "حالة 3")
تأكد_يساوي(ف("the silver rocket fox garden"), "", "حالة 4")
تأكد_يساوي(ف("item summer river yellow radar silver pencil jumps banana"), "RIVER RADAR JUMPS", "حالة 5")
