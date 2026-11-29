# مثال 190293 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vend, map tail, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190293-words-vend-tail-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("orange kayak"), 1, "حالة 2")
تأكد_يساوي(ف("pencil banana silver eye"), 2, "حالة 3")
تأكد_يساوي(ف("light banana stone fox river jumps garden cloud"), 2, "حالة 4")
تأكد_يساوي(ف("level purple market banana window market purple tent garden"), 3, "حالة 5")
