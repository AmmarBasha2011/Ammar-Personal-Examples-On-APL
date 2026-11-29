# مثال 452866 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter long, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452866-words-long-twice-first.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean apple noon"), "oceanocean", "حالة 2")
تأكد_يساوي(ف("star the radar lazy"), "radarradar", "حالة 3")
تأكد_يساوي(ف("jumps bridge data cloud window"), "jumpsjumps", "حالة 4")
تأكد_يساوي(ف("star cloud night list river brown the item"), "cloudcloud", "حالة 5")
