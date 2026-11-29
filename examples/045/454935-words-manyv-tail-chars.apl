# مثال 454935 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454935-words-manyv-tail-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("kayak loop loop"), 10, "حالة 2")
تأكد_يساوي(ف("yellow moon forest forest"), 18, "حالة 3")
تأكد_يساوي(ف("tree window night kayak purple summer radar"), 26, "حالة 4")
تأكد_يساوي(ف("eye night dog apple level over winter market silver"), 28, "حالة 5")
