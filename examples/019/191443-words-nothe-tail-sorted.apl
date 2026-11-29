# مثال 191443 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191443-words-nothe-tail-sorted.apl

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
تأكد_يساوي(ف("cloud list eye"), ["ist", "loud", "ye"], "حالة 2")
تأكد_يساوي(ف("stone data data purple"), ["ata", "ata", "tone", "urple"], "حالة 3")
تأكد_يساوي(ف("yellow apple loop brown dog"), ["ellow", "og", "oop", "pple", "rown"], "حالة 4")
تأكد_يساوي(ف("purple garden tent item noon rocket orange bridge"), ["arden", "ent", "ocket", "oon", "range", "ridge", "tem", "urple"], "حالة 5")
