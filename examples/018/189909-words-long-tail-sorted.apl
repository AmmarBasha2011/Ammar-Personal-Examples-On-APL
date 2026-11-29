# مثال 189909 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189909-words-long-tail-sorted.apl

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
تأكد_يساوي(ف("stone brown yellow"), ["ellow", "rown", "tone"], "حالة 2")
تأكد_يساوي(ف("code tent apple kayak data"), ["ata", "ayak", "ent", "ode", "pple"], "حالة 3")
تأكد_يساوي(ف("brown star item rocket planet ocean jumps bridge"), ["cean", "lanet", "ocket", "ridge", "rown", "tar", "tem", "umps"], "حالة 4")
تأكد_يساوي(ف("radar market garden forest ocean eye"), ["adar", "arden", "arket", "cean", "orest"], "حالة 5")
