# مثال 717984 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717984-words-manyv-tail-revorder.apl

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
تأكد_يساوي(ف("tree brown yellow"), ["ellow", "ree"], "حالة 2")
تأكد_يساوي(ف("apple market star garden orange"), ["range", "arden", "arket", "pple"], "حالة 3")
تأكد_يساوي(ف("radar pencil yellow bridge brown rocket noon garden"), ["arden", "oon", "ocket", "ridge", "ellow", "encil", "adar"], "حالة 4")
تأكد_يساوي(ف("dog list planet item kayak silver dog"), ["ilver", "ayak", "tem", "lanet"], "حالة 5")
