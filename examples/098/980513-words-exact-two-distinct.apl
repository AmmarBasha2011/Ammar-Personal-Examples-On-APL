# مثال 980513 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرفين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map two, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980513-words-exact-two-distinct.apl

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
      r.أضف(w[:2])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("loop"), 1, "حالة 2")
تأكد_يساوي(ف("bridge garden winter kayak"), 0, "حالة 3")
تأكد_يساوي(ف("banana window bridge quick code window lazy"), 2, "حالة 4")
تأكد_يساوي(ف("apple banana tent light stone item bridge radar jumps"), 2, "حالة 5")
