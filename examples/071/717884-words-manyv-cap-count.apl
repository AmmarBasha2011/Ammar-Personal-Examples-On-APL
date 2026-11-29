# مثال 717884 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717884-words-manyv-cap-count.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy quick"), 1, "حالة 2")
تأكد_يساوي(ف("ocean winter pencil winter pencil market"), 6, "حالة 3")
تأكد_يساوي(ف("river light purple orange eye fox brown list"), 4, "حالة 4")
تأكد_يساوي(ف("jumps winter the summer radar ocean night"), 4, "حالة 5")
