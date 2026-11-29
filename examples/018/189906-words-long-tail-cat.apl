# مثال 189906 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189906-words-long-tail-cat.apl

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
    لو طول(w) > 5:
      r.أضف(w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer level loop"), "ummer", "حالة 2")
تأكد_يساوي(ف("night window quick over kayak"), "indow", "حالة 3")
تأكد_يساوي(ف("planet jumps winter market rocket purple forest"), "lanetinterarketocketurpleorest", "حالة 4")
تأكد_يساوي(ف("tree the summer jumps tent pencil"), "ummerencil", "حالة 5")
