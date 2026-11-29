# مثال 191910 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق آخر حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter manyv, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191910-words-manyv-last-count.apl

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
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("loop fox silver"), 2, "حالة 2")
تأكد_يساوي(ف("fox garden market moon"), 3, "حالة 3")
تأكد_يساوي(ف("stone planet ocean yellow loop kayak"), 6, "حالة 4")
تأكد_يساوي(ف("item silver apple brown brown list bridge jumps item"), 5, "حالة 5")
