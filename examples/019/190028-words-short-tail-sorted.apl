# مثال 190028 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190028-words-short-tail-sorted.apl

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
تأكد_يساوي(ف("apple"), [], "حالة 2")
تأكد_يساوي(ف("forest ocean market the light"), ["he"], "حالة 3")
تأكد_يساوي(ف("code ocean kayak forest loop planet"), ["ode", "oop"], "حالة 4")
تأكد_يساوي(ف("pencil code star window over kayak noon brown"), ["ode", "oon", "tar", "ver"], "حالة 5")
