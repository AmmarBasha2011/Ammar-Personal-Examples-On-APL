# مثال 716107 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vstart, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716107-words-vstart-cap-sorted.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil dog the"), [], "حالة 2")
تأكد_يساوي(ف("river planet light stone summer ocean"), ["Ocean"], "حالة 3")
تأكد_يساوي(ف("radar noon moon eye fox noon lazy kayak"), ["Eye"], "حالة 4")
تأكد_يساوي(ف("dog planet moon pencil loop over"), ["Over"], "حالة 5")
