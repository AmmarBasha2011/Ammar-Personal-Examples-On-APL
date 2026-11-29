# مثال 980337 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرفين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980337-words-uniq-two-join.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item"), "it", "حالة 2")
تأكد_يساوي(ف("kayak item moon banana loop"), "it", "حالة 3")
تأكد_يساوي(ف("light river purple fox market light silver rocket"), "li fo ma li si ro", "حالة 4")
تأكد_يساوي(ف("list tent bridge code ocean tent"), "li br co oc", "حالة 5")
