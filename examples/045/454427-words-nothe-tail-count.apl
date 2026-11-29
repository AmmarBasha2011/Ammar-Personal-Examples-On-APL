# مثال 454427 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454427-words-nothe-tail-count.apl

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
    لو w != "the":
      r.أضف(w[1:])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("yellow"), 1, "حالة 2")
تأكد_يساوي(ف("cloud stone level light data pencil"), 6, "حالة 3")
تأكد_يساوي(ف("tent yellow item river banana winter night over"), 8, "حالة 4")
تأكد_يساوي(ف("noon banana noon forest radar cloud bridge eye night"), 9, "حالة 5")
