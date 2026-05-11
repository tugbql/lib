import 'package:flutter/material.dart';
import 'package:ders_flutter/ornekler/SliverChildListGridDelegateDinamikListe.dart';

void main()=> runApp(
MaterialApp(
title:"Liste Çeşitleri",
debugShowCheckedModeBanner:false,
home:Scaffold(
body: SliverChildListGridDelegateDinamikListe(),
),
),
);