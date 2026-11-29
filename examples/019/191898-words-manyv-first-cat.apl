# مثال 191898 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191898-words-manyv-first-cat.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[0])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item tree"), "it", "حالة 2")
تأكد_يساوي(ف("bridge winter winter banana market"), "bwwbm", "حالة 3")
تأكد_يساوي(ف("yellow noon orange market planet item level"), "ynompil", "حالة 4")
تأكد_يساوي(ف("summer quick river lazy banana garden night"), "sqrbg", "حالة 5")
