# مثال 454884 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter manyv, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454884-words-manyv-first-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak moon"), "k", "حالة 2")
تأكد_يساوي(ف("dog rocket cloud banana code bridge"), "r", "حالة 3")
تأكد_يساوي(ف("stone summer code bridge brown banana"), "s", "حالة 4")
تأكد_يساوي(ف("orange pencil brown stone data quick purple lazy"), "o", "حالة 5")
