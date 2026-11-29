# مثال 191931 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter manyv, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191931-words-manyv-two-first.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the kayak planet"), "ka", "حالة 2")
تأكد_يساوي(ف("noon brown summer data fox light"), "no", "حالة 3")
تأكد_يساوي(ف("eye river stone night fox cloud river tent"), "ey", "حالة 4")
تأكد_يساوي(ف("jumps item item rocket forest night jumps banana quick"), "it", "حالة 5")
