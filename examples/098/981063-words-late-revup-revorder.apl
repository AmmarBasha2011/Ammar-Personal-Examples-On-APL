# مثال 981063 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981063-words-late-revup-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown noon"), ["NOON"], "حالة 2")
تأكد_يساوي(ف("light list light winter"), ["RETNIW"], "حالة 3")
تأكد_يساوي(ف("garden fox list planet winter data"), ["RETNIW", "TENALP"], "حالة 4")
تأكد_يساوي(ف("bridge noon list rocket planet noon summer"), ["REMMUS", "NOON", "TENALP", "TEKCOR", "NOON"], "حالة 5")
