# مثال 453154 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453154-words-vend-upper-sorted.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow window moon"), [], "حالة 2")
تأكد_يساوي(ف("silver apple code noon the"), ["APPLE", "CODE", "THE"], "حالة 3")
تأكد_يساوي(ف("bridge yellow fox pencil star data noon"), ["BRIDGE", "DATA"], "حالة 4")
تأكد_يساوي(ف("noon code garden cloud purple moon cloud quick"), ["CODE", "PURPLE"], "حالة 5")
