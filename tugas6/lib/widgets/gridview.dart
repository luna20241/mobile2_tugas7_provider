import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:tugas6/models/animal.dart';
import 'package:tugas6/screens/detail_page.dart';

Widget buildGridview() {
  Animal data = Animal();

  return GridView.builder(
    itemCount: data.dataAnimal.length,
    padding: const EdgeInsets.all(10),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 15,
    ),
    itemBuilder: (context, index) {
      final item = data.dataAnimal[index];
      return InkWell(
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
        child: Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Image.memory(
                  base64Decode(item['gambar']!),
                  fit: BoxFit.cover,
                ),
              ),
              Text(
                item['judul']!,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    },
  );
}