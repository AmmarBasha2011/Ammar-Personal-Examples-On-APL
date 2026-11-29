# مثال 717950 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter manyv, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717950-words-manyv-two-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("orange over rocket"), 3, "حالة 2")
تأكد_يساوي(ف("dog summer light radar level"), 3, "حالة 3")
تأكد_يساوي(ف("lazy item cloud night kayak winter summer purple"), 6, "حالة 4")
تأكد_يساوي(ف("night pencil night apple light light list apple window"), 4, "حالة 5")
