# مثال 980372 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980372-words-uniq-tail-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone radar"), ["tone"], "حالة 2")
تأكد_يساوي(ف("bridge garden garden kayak"), ["arden", "arden", "ridge"], "حالة 3")
تأكد_يساوي(ف("brown purple silver kayak yellow over pencil river"), ["encil", "ver", "ilver", "rown"], "حالة 4")
تأكد_يساوي(ف("rocket garden tent night kayak garden code tree star"), ["tar", "ode", "arden", "ight", "arden", "ocket"], "حالة 5")
