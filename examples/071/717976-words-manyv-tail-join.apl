# مثال 717976 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717976-words-manyv-tail-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light pencil"), "encil", "حالة 2")
تأكد_يساوي(ف("item lazy cloud pencil rocket over"), "tem loud encil ocket ver", "حالة 3")
تأكد_يساوي(ف("cloud brown rocket item the pencil"), "loud ocket tem encil", "حالة 4")
تأكد_يساوي(ف("stone stone brown planet light fox"), "tone tone lanet", "حالة 5")
