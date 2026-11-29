# مثال 191277 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191277-words-exact-tail-cat.apl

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
    لو طول(w) == 5:
      r.أضف(w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick ocean"), "uickcean", "حالة 2")
تأكد_يساوي(ف("silver star level lazy silver light"), "evelight", "حالة 3")
تأكد_يساوي(ف("data loop the data bridge lazy"), "", "حالة 4")
تأكد_يساوي(ف("market bridge light purple radar planet forest"), "ightadar", "حالة 5")
