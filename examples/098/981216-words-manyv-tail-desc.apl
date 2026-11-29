# مثال 981216 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981216-words-manyv-tail-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer orange"), ["ummer", "range"], "حالة 2")
تأكد_يساوي(ف("banana garden silver bridge kayak code"), ["ridge", "ode", "ilver", "ayak", "arden", "anana"], "حالة 3")
تأكد_يساوي(ف("forest jumps brown fox radar"), ["orest", "adar"], "حالة 4")
تأكد_يساوي(ف("data radar market radar forest cloud purple"), ["urple", "orest", "loud", "ata", "arket", "adar", "adar"], "حالة 5")
