import 'package:flutter/material.dart';
import 'package:ders_flutter/ornekler/SliverChildBuilderDelegateDinamikListe.dart';

void main()=> runApp(
MaterialApp(
title:"Liste Çeşitleri",
debugShowCheckedModeBanner:false,
home:Scaffold(
body: SliverChildBuilderDelegateDinamikListe(),
),
),
);