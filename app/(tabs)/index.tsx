import {
  View,
  Text,
  StyleSheet,
  TextInput,
  Pressable,
  ScrollView,
  Image,
  ActivityIndicator,
} from "react-native";

import { useState } from "react";

import * as ImagePicker from "expo-image-picker";

export default function HomeScreen() {

  const [busqueda, setBusqueda] =
    useState("cyberpunk");

  const [imagenActual, setImagenActual] =
    useState(
      "https://loremflickr.com/900/900/cyberpunk"
    );

  const [cargando, setCargando] =
    useState(false);

  const [historial, setHistorial] =
    useState<string[]>([]);

  const [imagenesLocales, setImagenesLocales] =
    useState<string[]>([]);

  const [fitModo, setFitModo] =
    useState<
      "cover" |
      "contain" |
      "stretch"
    >("cover");

  function buscarImagen() {

    if (busqueda.trim() === "") {
      return;
    }

    setCargando(true);

    const nuevaImagen =
      `https://loremflickr.com/900/900/${busqueda}`;

    setImagenActual(nuevaImagen);

    setHistorial([
      nuevaImagen,
      ...historial,
    ]);
  }

  async function seleccionarImagenLocal() {

    const permiso =
      await ImagePicker.requestMediaLibraryPermissionsAsync();

    if (!permiso.granted) {

      alert("Debes permitir acceso a galería");

      return;
    }

    const resultado =
      await ImagePicker.launchImageLibraryAsync({

        mediaTypes:
          ImagePicker.MediaTypeOptions.Images,

        allowsEditing: true,

        quality: 1,
      });

    if (!resultado.canceled) {

      const uri =
        resultado.assets[0].uri;

      setImagenActual(uri);

      setImagenesLocales([
        uri,
        ...imagenesLocales,
      ]);
    }
  }

  return (

    <ScrollView
      style={styles.container}
      showsVerticalScrollIndicator={false}
    >

      <Text style={styles.logo}>
        VisionFlow
      </Text>

      <Text style={styles.subtitulo}>
        Busca imágenes online modernas
      </Text>

      <View style={styles.buscadorContainer}>

        <TextInput
          placeholder="Buscar imágenes..."
          placeholderTextColor="#777"
          value={busqueda}
          onChangeText={setBusqueda}
          style={styles.input}
        />

        <Pressable
          style={styles.botonBuscar}
          onPress={buscarImagen}
        >

          <Text style={styles.textoBoton}>
            Buscar
          </Text>

        </Pressable>

      </View>

      <View style={styles.imagenContainer}>

        {cargando && (

          <ActivityIndicator
            size="large"
            color="#ff0050"
            style={styles.loading}
          />
        )}

        <Image
          source={{ uri: imagenActual }}
          style={styles.imagen}
          resizeMode={fitModo}
          onLoadEnd={() => setCargando(false)}
        />

      </View>

      <Text style={styles.seccion}>
        Controles BoxFit
      </Text>

      <ScrollView
        horizontal
        showsHorizontalScrollIndicator={false}
      >

        <Pressable
          style={styles.botonFit}
          onPress={() => setFitModo("cover")}
        >

          <Text style={styles.textoBoton}>
            Cover
          </Text>

        </Pressable>

        <Pressable
          style={styles.botonFitAzul}
          onPress={() => setFitModo("contain")}
        >

          <Text style={styles.textoBoton}>
            Contain
          </Text>

        </Pressable>

        <Pressable
          style={styles.botonFitMorado}
          onPress={() => setFitModo("stretch")}
        >

          <Text style={styles.textoBoton}>
            Fill
          </Text>

        </Pressable>

      </ScrollView>

      <Text style={styles.seccion}>
        Subir Imagen Local
      </Text>

      <Pressable
        style={styles.botonToggle}
        onPress={seleccionarImagenLocal}
      >

        <Text style={styles.textoBotonGrande}>
          Seleccionar Imagen
        </Text>

      </Pressable>

      <Text style={styles.seccion}>
        Historial Online
      </Text>

      <ScrollView
        horizontal
        showsHorizontalScrollIndicator={false}
      >

        {historial.map((img, index) => (

          <Pressable
            key={index}
            onPress={() => {

              setImagenActual(img);
            }}
          >

            <Image
              source={{ uri: img }}
              style={styles.miniatura}
            />

          </Pressable>
        ))}

      </ScrollView>

      <Text style={styles.seccion}>
        Historial Local
      </Text>

      <ScrollView
        horizontal
        showsHorizontalScrollIndicator={false}
      >

        {imagenesLocales.map((img, index) => (

          <Pressable
            key={index}
            onPress={() => {

              setImagenActual(img);
            }}
          >

            <Image
              source={{ uri: img }}
              style={styles.miniatura}
            />

          </Pressable>
        ))}

      </ScrollView>

      <View style={{ height: 100 }} />

    </ScrollView>
  );
}

const styles = StyleSheet.create({

  container: {
    flex: 1,
    backgroundColor: "#0f0f0f",
    padding: 20,
  },

  logo: {
    color: "white",
    fontSize: 34,
    fontWeight: "bold",
    marginTop: 30,
  },

  subtitulo: {
    color: "#aaa",
    marginTop: 5,
    marginBottom: 25,
    fontSize: 16,
  },

  buscadorContainer: {
    flexDirection: "row",
    gap: 10,
    marginBottom: 25,
  },

  input: {
    flex: 1,
    backgroundColor: "#1e1e1e",
    borderRadius: 18,
    paddingHorizontal: 20,
    color: "white",
    fontSize: 16,
  },

  botonBuscar: {
    backgroundColor: "#ff0050",
    borderRadius: 18,
    justifyContent: "center",
    paddingHorizontal: 20,
  },

  textoBoton: {
    color: "white",
    fontWeight: "bold",
  },

  imagenContainer: {
    width: "100%",
    height: 420,
    borderRadius: 30,
    overflow: "hidden",
    backgroundColor: "#000",
    justifyContent: "center",
    alignItems: "center",
  },

  imagen: {
    width: "100%",
    height: "100%",
  },

  loading: {
    position: "absolute",
    zIndex: 2,
  },

  seccion: {
    color: "white",
    fontSize: 24,
    fontWeight: "bold",
    marginTop: 35,
    marginBottom: 15,
  },

  botonFit: {
    backgroundColor: "#ff0050",
    paddingHorizontal: 25,
    paddingVertical: 15,
    borderRadius: 20,
    marginRight: 10,
  },

  botonFitAzul: {
    backgroundColor: "#0099ff",
    paddingHorizontal: 25,
    paddingVertical: 15,
    borderRadius: 20,
    marginRight: 10,
  },

  botonFitMorado: {
    backgroundColor: "#7a00ff",
    paddingHorizontal: 25,
    paddingVertical: 15,
    borderRadius: 20,
    marginRight: 10,
  },

  botonToggle: {
    backgroundColor: "#ff0050",
    padding: 20,
    borderRadius: 25,
    marginBottom: 15,
    alignItems: "center",
  },

  textoBotonGrande: {
    color: "white",
    fontSize: 18,
    fontWeight: "bold",
  },

  miniatura: {
    width: 120,
    height: 120,
    borderRadius: 20,
    marginRight: 15,
  },
});