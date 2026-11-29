# مثال 981212 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981212-words-manyv-tail-revorder.apl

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
تأكد_يساوي(ف("item"), ["tem"], "حالة 2")
تأكد_يساوي(ف("the quick brown brown"), ["uick"], "حالة 3")
تأكد_يساوي(ف("silver bridge eye window rocket"), ["ocket", "indow", "ye", "ridge", "ilver"], "حالة 4")
تأكد_يساوي(ف("apple rocket window cloud moon winter orange bridge"), ["ridge", "range", "inter", "oon", "loud", "indow", "ocket", "pple"], "حالة 5")
