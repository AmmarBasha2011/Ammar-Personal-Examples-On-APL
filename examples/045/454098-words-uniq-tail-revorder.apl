# مثال 454098 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454098-words-uniq-tail-revorder.apl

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
تأكد_يساوي(ف("banana banana eye"), [], "حالة 2")
تأكد_يساوي(ف("garden jumps stone garden"), ["arden", "tone", "umps", "arden"], "حالة 3")
تأكد_يساوي(ف("light silver market window yellow tent code night"), ["ight", "ode", "arket", "ilver", "ight"], "حالة 4")
تأكد_يساوي(ف("bridge summer silver pencil lazy cloud loop tree purple"), ["loud", "azy", "encil", "ilver", "ridge"], "حالة 5")
