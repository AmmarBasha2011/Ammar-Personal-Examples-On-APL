# مثال 454282 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرف مع الطول، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454282-words-exact-tag-distinct.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("jumps light"), 0, "حالة 2")
تأكد_يساوي(ف("night cloud lazy quick banana"), 1, "حالة 3")
تأكد_يساوي(ف("list apple quick fox the star garden bridge"), 2, "حالة 4")
تأكد_يساوي(ف("silver winter banana apple night bridge radar forest stone"), 0, "حالة 5")
