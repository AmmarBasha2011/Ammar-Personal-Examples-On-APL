# مثال 454434 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454434-words-nothe-tail-revorder.apl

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
    لو w != "the":
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar over radar"), ["adar", "ver", "adar"], "حالة 2")
تأكد_يساوي(ف("planet stone jumps garden"), ["arden", "umps", "tone", "lanet"], "حالة 3")
تأكد_يساوي(ف("forest cloud tree yellow light"), ["ight", "ellow", "ree", "loud", "orest"], "حالة 4")
تأكد_يساوي(ف("list apple fox apple apple lazy"), ["azy", "pple", "pple", "ox", "pple", "ist"], "حالة 5")
