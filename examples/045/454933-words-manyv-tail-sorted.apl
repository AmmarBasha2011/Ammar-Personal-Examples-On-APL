# مثال 454933 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454933-words-manyv-tail-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye orange item"), ["range", "tem", "ye"], "حالة 2")
تأكد_يساوي(ف("bridge banana bridge summer dog garden"), ["anana", "arden", "ridge", "ridge", "ummer"], "حالة 3")
تأكد_يساوي(ف("night loop moon apple river level"), ["evel", "iver", "oon", "oop", "pple"], "حالة 4")
تأكد_يساوي(ف("ocean purple apple rocket night pencil tent over quick"), ["cean", "encil", "ocket", "pple", "uick", "urple", "ver"], "حالة 5")
