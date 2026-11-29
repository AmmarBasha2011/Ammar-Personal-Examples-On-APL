# مثال 454270 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map sortw, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454270-words-exact-sortw-distinct.apl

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
    لو طول(w) == 6:
      r.أضف("".ضم(sorted(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("window"), 1, "حالة 2")
تأكد_يساوي(ف("banana quick yellow cloud"), 2, "حالة 3")
تأكد_يساوي(ف("apple brown quick ocean market noon eye list"), 1, "حالة 4")
تأكد_يساوي(ف("list planet tree star star kayak eye list forest"), 2, "حالة 5")
