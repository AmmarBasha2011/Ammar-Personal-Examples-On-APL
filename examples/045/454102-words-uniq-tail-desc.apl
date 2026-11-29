# مثال 454102 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454102-words-uniq-tail-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange"), ["range"], "حالة 2")
تأكد_يساوي(ف("market code bridge bridge the radar"), ["ridge", "ridge", "ode", "he", "arket"], "حالة 3")
تأكد_يساوي(ف("rocket pencil lazy code river"), ["ode", "ocket", "encil", "azy"], "حالة 4")
تأكد_يساوي(ف("quick winter quick the river rocket"), ["uick", "uick", "ocket", "inter", "he"], "حالة 5")
