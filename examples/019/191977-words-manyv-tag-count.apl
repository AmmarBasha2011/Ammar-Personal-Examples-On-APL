# مثال 191977 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف مع الطول، ونطلع العدد (نسخة بقيم مختلفة)
# words filter manyv, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191977-words-manyv-tag-count.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter orange apple"), 3, "حالة 2")
تأكد_يساوي(ف("banana banana the ocean silver"), 4, "حالة 3")
تأكد_يساوي(ف("quick window orange dog purple forest level"), 6, "حالة 4")
تأكد_يساوي(ف("tent tent window brown brown bridge orange star"), 3, "حالة 5")
