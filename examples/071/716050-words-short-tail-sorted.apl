# مثال 716050 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716050-words-short-tail-sorted.apl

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
    لو طول(w) < 5:
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree banana lazy"), ["azy", "ree"], "حالة 2")
تأكد_يساوي(ف("purple summer stone kayak"), [], "حالة 3")
تأكد_يساوي(ف("forest data over brown loop star"), ["ata", "oop", "tar", "ver"], "حالة 4")
تأكد_يساوي(ف("apple kayak data level ocean data the over orange"), ["ata", "ata", "he", "ver"], "حالة 5")
