# مثال 717929 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter manyv, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717929-words-manyv-first-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick"), 1, "حالة 2")
تأكد_يساوي(ف("cloud level market purple code level"), 4, "حالة 3")
تأكد_يساوي(ف("bridge cloud summer over lazy radar lazy pencil"), 6, "حالة 4")
تأكد_يساوي(ف("banana eye market cloud tent dog garden quick loop"), 7, "حالة 5")
