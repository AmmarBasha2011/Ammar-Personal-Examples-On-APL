# مثال 979162 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979162-words-long-tail-sorted.apl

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
    لو طول(w) > 3:
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox pencil"), ["encil"], "حالة 2")
تأكد_يساوي(ف("night stone bridge tent moon"), ["ent", "ight", "oon", "ridge", "tone"], "حالة 3")
تأكد_يساوي(ف("fox banana data yellow moon"), ["anana", "ata", "ellow", "oon"], "حالة 4")
تأكد_يساوي(ف("star data cloud data tree kayak"), ["ata", "ata", "ayak", "loud", "ree", "tar"], "حالة 5")
