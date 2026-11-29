# مثال 191957 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191957-words-manyv-tail-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data market"), ["arket", "ata"], "حالة 2")
تأكد_يساوي(ف("orange over loop market level"), ["evel", "arket", "oop", "ver", "range"], "حالة 3")
تأكد_يساوي(ف("banana lazy summer stone fox"), ["tone", "ummer", "anana"], "حالة 4")
تأكد_يساوي(ف("bridge noon banana purple over summer"), ["ummer", "ver", "urple", "anana", "oon", "ridge"], "حالة 5")
