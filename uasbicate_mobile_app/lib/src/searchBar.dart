
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

class Searchbarra extends StatefulWidget {
  const Searchbarra({
    super.key, 
    required this.onTap,
    required this.idfiltro
  });

  final ValueChanged<dynamic> onTap;
  final String idfiltro;
  

  @override
  State<Searchbarra> createState() => _SearchbarState();
}

class _SearchbarState extends State<Searchbarra> {
  Timer? _debounce;
  final TextEditingController _searchController = TextEditingController();
  List <dynamic> resultados = [];
  bool cargando = false;
  int _searchRequestId = 0;
  
  @override
  void dispose(){
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Container(
      
      height: resultados.isEmpty ? 50 : 250,
      decoration: BoxDecoration(
        color: tema.cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: tema.dividerColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              
              IconButton(
                onPressed: () {
                  
                  if(_searchController.text.isNotEmpty){
                    _searchController.clear();
                    _debounce?.cancel();
                    setState(() {
                      resultados = [];
                    });
                  }
                }, 
                icon: Icon(
                  _searchController.text.isEmpty 
                  ? Icons.search 
                  : Icons.arrow_back
                )
              ),
              
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                  decoration: InputDecoration(
                    hintText: 'Buscar ubicación...',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                  ),
              
                ),
              ),
            
              if(cargando)
              Padding(
                padding: EdgeInsets.only(right: 12),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              )
              
            ],
          ),
          if (resultados.isNotEmpty)
            Expanded(
              child: ListView.builder(
              itemCount: resultados.length,
              itemBuilder: (BuildContext context, int index) {
                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () async {
                      var showData = await buscarElemento(resultados[index]);
                      widget.onTap(showData);
                      _searchController.clear();
                      _debounce?.cancel();
                      setState(() {
                        resultados = [];
                      });
                    },
                    splashColor: Colors.blue.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                    child: ListTile(
                      title: Text(resultados[index]['nombre'].toString()),
                    ),
                  ),
                );
              },
              ),
            ),
        ],
      )

    );
  }
  void _onSearchChanged(String query) {

    _debounce?.cancel();

    if(query.trim().isEmpty) {
      _searchRequestId++;

      setState(() {
        resultados = [];
        cargando = false;
      });
      return;
    }
    _debounce = Timer(
      const Duration(milliseconds: 500),
      () async {
        await llamarUrlBusqueda(query.trim());
      }
    );
    
  }

  Future<void> llamarUrlBusqueda(String busqueda) async{
    final requestId = ++_searchRequestId;

    setState(() {
      cargando = true;
    });
    try {
      final url = 'https://uasbicate-back.onrender.com/api/v1/busqueda?page=1&limit=20&q=$busqueda&unidad_regional_id=${widget.idfiltro}';
      final respuesta = await get(Uri.parse(url));

      if(respuesta.statusCode != 200){
        throw Exception('Error HTTP : ${respuesta.statusCode}');
      }

      final datos = json.decode(respuesta.body);
      if(!mounted || requestId != _searchRequestId){
        return;
      }
      setState(() {
        resultados = datos['data'];
        cargando = false;
      });
      //print('Resultados: $resultados');
    }catch (error) {
      if(!mounted || requestId != _searchRequestId){
        return;
      }

      setState(() {
        cargando = false;
      });

      //print('Error en búsqueda: $error');
    }
  }

  dynamic buscarElemento(dynamic elemento) async{
    final entidad = elemento['entidad'];
    final id = elemento['id'];

    final url = 'https://uasbicate-back.onrender.com/api/v1/$entidad/$id';
    print(url);
    final respuesta = await get(Uri.parse(url));
    final _respuestajson = json.decode(respuesta.body);

    print(_respuestajson['data']);

    return _respuestajson['data'];
   
  }

  
}
