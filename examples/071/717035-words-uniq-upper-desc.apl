# مثال 717035 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717035-words-uniq-upper-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item stone"), ["STONE", "ITEM"], "حالة 2")
تأكد_يساوي(ف("summer night ocean ocean"), ["OCEAN", "OCEAN", "NIGHT"], "حالة 3")
تأكد_يساوي(ف("cloud window lazy lazy yellow"), ["LAZY", "LAZY", "CLOUD"], "حالة 4")
تأكد_يساوي(ف("list loop eye radar data silver window noon"), ["SILVER", "LIST"], "حالة 5")
