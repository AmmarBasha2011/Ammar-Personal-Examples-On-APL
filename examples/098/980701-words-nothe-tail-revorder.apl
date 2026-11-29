# مثال 980701 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980701-words-nothe-tail-revorder.apl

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
تأكد_يساوي(ف("bridge tree light"), ["ight", "ree", "ridge"], "حالة 2")
تأكد_يساوي(ف("market item data pencil"), ["encil", "ata", "tem", "arket"], "حالة 3")
تأكد_يساوي(ف("garden river ocean purple dog lazy market"), ["arket", "azy", "og", "urple", "cean", "iver", "arden"], "حالة 4")
تأكد_يساوي(ف("data light garden fox loop lazy"), ["azy", "oop", "ox", "arden", "ight", "ata"], "حالة 5")
