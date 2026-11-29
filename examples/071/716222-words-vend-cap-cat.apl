# مثال 716222 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter vend, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716222-words-vend-cap-cat.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item moon"), "", "حالة 2")
تأكد_يساوي(ف("stone rocket stone apple item"), "StoneStoneApple", "حالة 3")
تأكد_يساوي(ف("river loop winter window ocean night apple"), "Apple", "حالة 4")
تأكد_يساوي(ف("over purple yellow market kayak jumps item"), "Purple", "حالة 5")
