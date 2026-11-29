# مثال 454092 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454092-words-uniq-tail-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy light"), "azyight", "حالة 2")
تأكد_يساوي(ف("bridge data forest yellow silver winter"), "ridgeorestilverinter", "حالة 3")
تأكد_يساوي(ف("cloud bridge bridge loop light over"), "loudridgeridgeightver", "حالة 4")
تأكد_يساوي(ف("rocket lazy moon radar radar apple planet night"), "ocketazylanetight", "حالة 5")
