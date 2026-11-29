# مثال 453726 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بدون أول حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map tail, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453726-words-early-tail-count.apl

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
    لو w[0] < "m":
      r.أضف(w[1:])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick night"), 0, "حالة 2")
تأكد_يساوي(ف("banana pencil rocket river data quick"), 2, "حالة 3")
تأكد_يساوي(ف("noon winter night garden market noon apple tent"), 2, "حالة 4")
تأكد_يساوي(ف("cloud light winter kayak list garden purple silver"), 5, "حالة 5")
