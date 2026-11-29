# مثال 453150 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vend, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453150-words-vend-upper-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil apple ocean"), 1, "حالة 2")
تأكد_يساوي(ف("fox tree window quick silver lazy"), 1, "حالة 3")
تأكد_يساوي(ف("jumps winter eye kayak market cloud fox"), 1, "حالة 4")
تأكد_يساوي(ف("brown night the planet light moon rocket apple window"), 2, "حالة 5")
