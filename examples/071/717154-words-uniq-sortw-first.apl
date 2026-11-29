# مثال 717154 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717154-words-uniq-sortw-first.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge loop"), "bdegir", "حالة 2")
تأكد_يساوي(ف("eye market window market fox"), "aekmrt", "حالة 3")
تأكد_يساوي(ف("forest code dog market list dog code eye"), "eforst", "حالة 4")
تأكد_يساوي(ف("night data brown rocket lazy item noon"), "ghint", "حالة 5")
