# مثال 979334 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter vstart, map cap, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979334-words-vstart-cap-first.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket over quick"), "Over", "حالة 2")
تأكد_يساوي(ف("jumps tent apple noon pencil loop"), "Apple", "حالة 3")
تأكد_يساوي(ف("cloud silver moon summer code cloud"), "", "حالة 4")
تأكد_يساوي(ف("level market quick lazy level bridge window light"), "", "حالة 5")
