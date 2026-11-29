# مثال 716242 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق عكس الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter vend, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716242-words-vend-rev-first.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple dog"), "elprup", "حالة 2")
تأكد_يساوي(ف("summer winter window orange data forest"), "egnaro", "حالة 3")
تأكد_يساوي(ف("winter orange stone window list window garden brown"), "egnaro", "حالة 4")
تأكد_يساوي(ف("banana ocean summer garden stone market stone"), "ananab", "حالة 5")
