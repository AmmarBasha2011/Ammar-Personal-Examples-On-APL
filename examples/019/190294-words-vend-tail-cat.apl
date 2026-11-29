# مثال 190294 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter vend, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190294-words-vend-tail-cat.apl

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
      r.أضف(w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night night"), "", "حالة 2")
تأكد_يساوي(ف("list market loop banana purple"), "ananaurple", "حالة 3")
تأكد_يساوي(ف("stone purple list forest winter banana"), "toneurpleanana", "حالة 4")
تأكد_يساوي(ف("ocean summer data moon forest brown level data purple"), "ataataurple", "حالة 5")
