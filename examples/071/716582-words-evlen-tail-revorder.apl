# مثال 716582 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716582-words-evlen-tail-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow level"), ["ellow"], "حالة 2")
تأكد_يساوي(ف("tree forest tent summer yellow"), ["ellow", "ummer", "ent", "orest", "ree"], "حالة 3")
تأكد_يساوي(ف("purple forest orange yellow tree noon item"), ["tem", "oon", "ree", "ellow", "range", "orest", "urple"], "حالة 4")
تأكد_يساوي(ف("noon over cloud silver window bridge window stone"), ["indow", "ridge", "indow", "ilver", "ver", "oon"], "حالة 5")
