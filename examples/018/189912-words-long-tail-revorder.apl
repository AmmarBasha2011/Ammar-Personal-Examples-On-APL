# مثال 189912 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189912-words-long-tail-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone moon summer"), ["ummer", "tone"], "حالة 2")
تأكد_يساوي(ف("quick fox item moon forest brown"), ["rown", "orest", "uick"], "حالة 3")
تأكد_يساوي(ف("stone moon lazy list jumps tree"), ["umps", "tone"], "حالة 4")
تأكد_يساوي(ف("loop eye noon planet brown the level forest"), ["orest", "evel", "rown", "lanet"], "حالة 5")
