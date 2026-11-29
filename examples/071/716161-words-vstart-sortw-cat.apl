# مثال 716161 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter vstart, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716161-words-vstart-sortw-cat.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog cloud"), "", "حالة 2")
تأكد_يساوي(ف("fox code night over fox"), "eorv", "حالة 3")
تأكد_يساوي(ف("fox kayak rocket market winter kayak tree"), "", "حالة 4")
تأكد_يساوي(ف("banana silver over quick list market lazy summer orange"), "eorvaegnor", "حالة 5")
