# مثال 453043 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter vstart, map cap, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453043-words-vstart-cap-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("loop winter"), 0, "حالة 2")
تأكد_يساوي(ف("data eye banana pencil garden code"), 1, "حالة 3")
تأكد_يساوي(ف("over list eye rocket garden code list purple"), 2, "حالة 4")
تأكد_يساوي(ف("jumps bridge night quick radar winter cloud fox brown"), 0, "حالة 5")
