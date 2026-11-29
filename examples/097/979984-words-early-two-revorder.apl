# مثال 979984 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979984-words-early-two-revorder.apl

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
    لو w[0] < "m":
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer market"), [], "حالة 2")
تأكد_يساوي(ف("river rocket banana bridge"), ["br", "ba"], "حالة 3")
تأكد_يساوي(ف("jumps noon yellow item ocean stone cloud"), ["cl", "it", "ju"], "حالة 4")
تأكد_يساوي(ف("fox night radar light dog lazy item"), ["it", "la", "do", "li", "fo"], "حالة 5")
