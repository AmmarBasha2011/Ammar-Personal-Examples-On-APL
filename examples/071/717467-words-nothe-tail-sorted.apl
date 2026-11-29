# مثال 717467 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717467-words-nothe-tail-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge purple orange"), ["range", "ridge", "urple"], "حالة 2")
تأكد_يساوي(ف("pencil pencil level bridge"), ["encil", "encil", "evel", "ridge"], "حالة 3")
تأكد_يساوي(ف("tree light noon moon list night level"), ["evel", "ight", "ight", "ist", "oon", "oon", "ree"], "حالة 4")
تأكد_يساوي(ف("yellow bridge summer level market night jumps jumps forest"), ["arket", "ellow", "evel", "ight", "orest", "ridge", "ummer", "umps", "umps"], "حالة 5")
