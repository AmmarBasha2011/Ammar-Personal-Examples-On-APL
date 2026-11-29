# مثال 979340 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق عكس الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vstart, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979340-words-vstart-rev-count.apl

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
      r.أضف(w[::-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("purple jumps"), 0, "حالة 2")
تأكد_يساوي(ف("window lazy loop ocean item"), 2, "حالة 3")
تأكد_يساوي(ف("tree purple summer purple noon river tree"), 0, "حالة 4")
تأكد_يساوي(ف("night ocean tree brown yellow tree data lazy"), 1, "حالة 5")
