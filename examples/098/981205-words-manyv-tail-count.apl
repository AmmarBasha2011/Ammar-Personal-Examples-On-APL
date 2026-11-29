# مثال 981205 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981205-words-manyv-tail-count.apl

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
      r.أضف(w[1:])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("item"), 1, "حالة 2")
تأكد_يساوي(ف("code planet tree purple jumps level"), 5, "حالة 3")
تأكد_يساوي(ف("light window planet winter garden planet"), 5, "حالة 4")
تأكد_يساوي(ف("purple orange level stone rocket tree rocket yellow"), 8, "حالة 5")
