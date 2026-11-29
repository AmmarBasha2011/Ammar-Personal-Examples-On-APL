# مثال 979498 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter vend, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979498-words-vend-first-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter ocean kayak"), "", "حالة 2")
تأكد_يساوي(ف("apple fox list rocket garden"), "a", "حالة 3")
تأكد_يساوي(ف("radar night summer light fox night lazy forest"), "", "حالة 4")
تأكد_يساوي(ف("quick data purple silver code purple"), "d", "حالة 5")
