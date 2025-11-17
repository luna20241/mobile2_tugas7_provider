import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:tugas6/models/animal.dart';
import 'package:tugas6/screens/detail_page.dart';

Widget buildListview() {
  Animal data = Animal();

  return ListView.builder(
    itemCount: data.dataAnimal.length,
    itemBuilder: (context, index) {
      final item = data.dataAnimal[index];
      return Card(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: ListTile(
          leading: Image.memory(
            base64Decode(item['gambar']!),
            width: 100,
            fit: BoxFit.cover,
          ),
          title: Text(item['judul']!),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailPage(
                  judul: item['judul']!,
                  gambar: item['gambar']!,
                ),
              ),
            );
          },
        ),
      );
    },
  );
}