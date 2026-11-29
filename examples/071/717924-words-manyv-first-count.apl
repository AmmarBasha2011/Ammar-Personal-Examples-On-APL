# مثال 717924 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter manyv, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717924-words-manyv-first-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter"), 1, "حالة 2")
تأكد_يساوي(ف("river quick the light river yellow"), 4, "حالة 3")
تأكد_يساوي(ف("jumps garden summer window code eye star eye"), 6, "حالة 4")
تأكد_يساوي(ف("planet ocean river planet data silver item"), 7, "حالة 5")
