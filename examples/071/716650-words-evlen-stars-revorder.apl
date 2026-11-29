# مثال 716650 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716650-words-evlen-stars-revorder.apl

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
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown quick"), [], "حالة 2")
تأكد_يساوي(ف("bridge summer window quick"), ["*window*", "*summer*", "*bridge*"], "حالة 3")
تأكد_يساوي(ف("purple banana banana quick orange jumps banana quick"), ["*banana*", "*orange*", "*banana*", "*banana*", "*purple*"], "حالة 4")
تأكد_يساوي(ف("market moon level tent jumps kayak"), ["*tent*", "*moon*", "*market*"], "حالة 5")
