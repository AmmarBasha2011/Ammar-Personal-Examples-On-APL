# مثال 717981 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717981-words-manyv-tail-sorted.apl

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
تأكد_يساوي(ف("bridge"), ["ridge"], "حالة 2")
تأكد_يساوي(ف("over yellow light quick cloud"), ["ellow", "loud", "uick", "ver"], "حالة 3")
تأكد_يساوي(ف("summer forest garden winter banana"), ["anana", "arden", "inter", "orest", "ummer"], "حالة 4")
تأكد_يساوي(ف("light radar radar river bridge eye item rocket"), ["adar", "adar", "iver", "ocket", "ridge", "tem", "ye"], "حالة 5")
