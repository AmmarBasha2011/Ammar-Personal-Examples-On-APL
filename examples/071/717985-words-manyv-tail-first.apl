# مثال 717985 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717985-words-manyv-tail-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver"), "ilver", "حالة 2")
تأكد_يساوي(ف("silver stone river tent"), "ilver", "حالة 3")
تأكد_يساوي(ف("bridge summer noon moon market night garden market"), "ridge", "حالة 4")
تأكد_يساوي(ف("purple tree forest moon window garden radar"), "urple", "حالة 5")
