# مثال 189904 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189904-words-long-tail-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night"), "ight", "حالة 2")
تأكد_يساوي(ف("summer orange brown list"), "ummer range rown ist", "حالة 3")
تأكد_يساوي(ف("data radar star tree banana forest"), "ata adar tar ree anana orest", "حالة 4")
تأكد_يساوي(ف("purple bridge tree the garden tree"), "urple ridge ree arden ree", "حالة 5")
