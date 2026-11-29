# مثال 190651 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190651-words-early-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud"), ["CLOUD"], "حالة 2")
تأكد_يساوي(ف("pencil moon garden ocean"), ["GARDEN"], "حالة 3")
تأكد_يساوي(ف("code data quick light the noon silver purple"), ["CODE", "DATA", "LIGHT"], "حالة 4")
تأكد_يساوي(ف("radar noon banana ocean winter noon eye data"), ["BANANA", "DATA", "EYE"], "حالة 5")
