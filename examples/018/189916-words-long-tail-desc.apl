# مثال 189916 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189916-words-long-tail-desc.apl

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
    لو طول(w) > 4:
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item loop garden"), ["arden"], "حالة 2")
تأكد_يساوي(ف("jumps winter star fox radar eye"), ["umps", "inter", "adar"], "حالة 3")
تأكد_يساوي(ف("cloud winter light orange winter river quick eye"), ["uick", "range", "loud", "iver", "inter", "inter", "ight"], "حالة 4")
تأكد_يساوي(ف("bridge tree banana brown summer brown"), ["ummer", "rown", "rown", "ridge", "anana"], "حالة 5")
