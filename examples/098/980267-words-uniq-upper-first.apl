# مثال 980267 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980267-words-uniq-upper-first.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy apple loop"), "LAZY", "حالة 2")
تأكد_يساوي(ف("cloud code stone fox"), "CLOUD", "حالة 3")
تأكد_يساوي(ف("lazy silver level purple bridge tree forest brown"), "LAZY", "حالة 4")
تأكد_يساوي(ف("bridge jumps noon fox apple planet eye planet data"), "BRIDGE", "حالة 5")
