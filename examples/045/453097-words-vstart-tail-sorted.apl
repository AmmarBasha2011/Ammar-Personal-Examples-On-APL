# مثال 453097 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vstart, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453097-words-vstart-tail-sorted.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge summer forest"), [], "حالة 2")
تأكد_يساوي(ف("winter eye silver level"), ["ye"], "حالة 3")
تأكد_يساوي(ف("moon night data tree over window"), ["ver"], "حالة 4")
تأكد_يساوي(ف("purple moon orange the planet night dog radar"), ["range"], "حالة 5")
