# مثال 452868 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452868-words-long-tail-join.apl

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
تأكد_يساوي(ف("item garden"), "tem arden", "حالة 2")
تأكد_يساوي(ف("kayak data summer item fox"), "ayak ata ummer tem", "حالة 3")
تأكد_يساوي(ف("cloud ocean lazy market purple summer market eye"), "loud cean azy arket urple ummer arket", "حالة 4")
تأكد_يساوي(ف("tree yellow river planet moon silver eye eye quick"), "ree ellow iver lanet oon ilver uick", "حالة 5")
