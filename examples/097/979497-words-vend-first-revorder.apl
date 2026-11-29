# مثال 979497 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vend, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979497-words-vend-first-revorder.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket level summer"), [], "حالة 2")
تأكد_يساوي(ف("jumps summer summer summer quick"), [], "حالة 3")
تأكد_يساوي(ف("star rocket silver ocean banana"), ["b"], "حالة 4")
تأكد_يساوي(ف("light banana ocean stone forest banana dog garden summer"), ["b", "s", "b"], "حالة 5")
