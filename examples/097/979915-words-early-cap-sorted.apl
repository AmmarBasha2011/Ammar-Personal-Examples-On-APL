# مثال 979915 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979915-words-early-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick garden bridge"), ["Bridge", "Garden"], "حالة 2")
تأكد_يساوي(ف("market loop lazy stone eye planet"), ["Eye", "Lazy", "Loop"], "حالة 3")
تأكد_يساوي(ف("yellow jumps pencil night data silver level market"), ["Data", "Jumps", "Level"], "حالة 4")
تأكد_يساوي(ف("code market loop the data rocket the"), ["Code", "Data", "Loop"], "حالة 5")
