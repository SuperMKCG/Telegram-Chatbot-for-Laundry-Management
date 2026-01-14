from flask import Flask, request, jsonify
from flask_cors import CORS
import pymysql
from datetime import datetime
import os
from dotenv import load_dotenv

load_dotenv()

app = Flask(__name__)
CORS(app)

# ============================================
# CONFIGURACIÓN DE BASE DE DATOS
# ============================================
DB_CONFIG = {
    'host': os.getenv('DB_HOST', 'ia-database.cgck0upkbdml.us-east-1.rds.amazonaws.com'),
    'user': os.getenv('DB_USER', 'admin'),
    'password': os.getenv('DB_PASSWORD', 'Admin12345#!'),
    'database': os.getenv('DB_NAME', 'db_lavanderia'),
    'charset': 'utf8mb4',
    'cursorclass': pymysql.cursors.DictCursor
}


def get_db_connection():
    """Crea y retorna una conexión a MySQL"""
    return pymysql.connect(**DB_CONFIG)


# ============================================
# FUNCIONES DE CONVERSIÓN DE FORMATOS
# ============================================
def limpiar_valor(valor):
    """
    Limpia valores que puedan venir con = al inicio (bug de n8n)
    """
    if isinstance(valor, str) and valor.startswith('='):
        return valor[1:]
    return valor


def convertir_fecha(fecha_str):
    """
    Convierte fecha de formato dd-mm-yy (string) a DATE (MySQL)
    Ejemplo: "28-11-24" -> 2024-11-28
    """
    try:
        if not fecha_str:
            return None
        fecha_str = limpiar_valor(fecha_str)
        partes = fecha_str.split('-')
        if len(partes) == 3:
            dia = int(partes[0])
            mes = int(partes[1])
            anio = int('20' + partes[2])
            return datetime(anio, mes, dia).date()
    except (ValueError, IndexError) as e:
        print(f"Error al convertir fecha: {fecha_str} - {str(e)}")
    return None


def convertir_hora(hora_str):
    """
    Convierte hora de formato hh:mm (string) a TIME (MySQL)
    Ejemplo: "14:30" -> 14:30:00
    """
    try:
        if not hora_str:
            return None
        hora_str = limpiar_valor(hora_str)
        partes = hora_str.split(':')
        if len(partes) == 2:
            hora = int(partes[0])
            minuto = int(partes[1])
            if 0 <= hora <= 23 and 0 <= minuto <= 59:
                return datetime(2000, 1, 1, hora, minuto).time()
    except (ValueError, IndexError) as e:
        print(f"Error al convertir hora: {hora_str} - {str(e)}")
    return None


# ============================================
# ENDPOINT: AGENDAR SERVICIO
# ============================================
@app.route('/api/agendar_servicio', methods=['POST'])
def agendar_servicio():
    try:
        request_data = request.json

        if 'body' in request_data:
            data = request_data.get('body', {})
            datos = data.get('datos', {})
            telegram_id = limpiar_valor(str(data.get('telegram_id', '')).strip())
        else:
            datos = request_data
            telegram_id = limpiar_valor(str(request_data.get('telegram_id', '')).strip())

        nombre_completo = limpiar_valor(str(datos.get('nombre_completo', '')).strip())
        telefono = limpiar_valor(str(datos.get('telefono', '')).strip())
        fecha_servicio_str = limpiar_valor(str(datos.get('fecha', '')).strip())
        hora_servicio_str = limpiar_valor(str(datos.get('hora', '')).strip())
        promocion_aplicada = limpiar_valor(str(datos.get('promocion_aplicada', '')).strip())

        servicio_raw = datos.get('servicio', '1')
        if str(servicio_raw) in ['1', 1]:
            tipo_servicio = 'lavado'
        else:
            tipo_servicio = 'planchado'

        try:
            cantidad_prendas = int(datos.get('cantidad_prendas', 0))
            precio_base = float(datos.get('precio_base', 0))
            descuento = float(datos.get('descuento', 0))
            precio_final = float(datos.get('precio_final', 0))
        except (ValueError, TypeError):
            return jsonify({
                'response': 'error',
                'mensaje': 'Error al convertir valores numéricos'
            }), 400

        if not telegram_id or not nombre_completo or not telefono:
            return jsonify({
                'response': 'error',
                'mensaje': 'Faltan campos obligatorios: telegram_id, nombre_completo o telefono'
            }), 400

        if not fecha_servicio_str or not hora_servicio_str:
            return jsonify({
                'response': 'error',
                'mensaje': 'Faltan campos obligatorios: fecha o hora'
            }), 400

        fecha_servicio = convertir_fecha(fecha_servicio_str)
        if not fecha_servicio:
            return jsonify({
                'response': 'error',
                'mensaje': f'Error al convertir fecha: {fecha_servicio_str}. Formato esperado: dd-mm-yy'
            }), 400

        hora_servicio = convertir_hora(hora_servicio_str)
        if not hora_servicio:
            return jsonify({
                'response': 'error',
                'mensaje': f'Error al convertir hora: {hora_servicio_str}. Formato esperado: hh:mm'
            }), 400

        conn = get_db_connection()
        cursor = conn.cursor()

        fecha_sql = fecha_servicio.strftime('%Y-%m-%d')
        hora_sql = hora_servicio.strftime('%H:%M:%S')

        query = """
        CALL SP_LAVANDERIA_AGENDAR_SERVICIO(
            %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s,
            @id_cliente, @id_cita
        )
        """

        cursor.execute(query, (
            telegram_id,
            nombre_completo,
            telefono,
            fecha_sql,
            hora_sql,
            tipo_servicio,
            cantidad_prendas,
            precio_base,
            descuento,
            precio_final,
            promocion_aplicada
        ))

        cursor.execute("SELECT @id_cliente AS id_cliente, @id_cita AS id_cita")
        resultado = cursor.fetchone()

        conn.commit()
        cursor.close()
        conn.close()

        if not resultado or resultado.get('id_cliente') is None:
            return jsonify({
                'response': 'error',
                'mensaje': 'Error: No se pudo obtener el ID del cliente creado'
            }), 500

        return jsonify({
            'response': 'success',
            'id_cliente': resultado['id_cliente'],
            'id_cita': resultado['id_cita'],
            'mensaje': 'Servicio agendado correctamente'
        })

    except pymysql.Error as e:
        return jsonify({
            'response': 'error',
            'mensaje': f'Error de base de datos: {str(e)}'
        }), 500
    except ValueError as e:
        return jsonify({
            'response': 'error',
            'mensaje': f'Error de conversión: {str(e)}'
        }), 400
    except Exception as e:
        return jsonify({
            'response': 'error',
            'mensaje': f'Error al agendar servicio: {str(e)}'
        }), 500


# ============================================
# ENDPOINT: CONSULTAR TARIFAS
# ============================================
@app.route('/api/consultar_tarifas', methods=['POST'])
def consultar_tarifas():
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        cursor.callproc('SP_LAVANDERIA_OBTENER_TARIFAS')
        resultados = cursor.fetchall()

        cursor.close()
        conn.close()

        tarifas = {}
        for row in resultados:
            tarifas[row['TIPO']] = {
                'valor': row['VALOR'],
                'descripcion': row['DESCRIPCION']
            }

        mensaje = f"💰 **Tarifas:**\n\n"
        mensaje += f"🧺 Lavado: ${tarifas.get('precio_lavado', {}).get('valor', 'N/A')} MXN por prenda\n"
        mensaje += f"👔 Planchado: ${tarifas.get('precio_planchado', {}).get('valor', 'N/A')} MXN por prenda"

        return jsonify({
            'response': 'success',
            'mensaje': mensaje,
            'data': tarifas
        })

    except Exception as e:
        return jsonify({
            'response': 'error',
            'mensaje': f'Error al obtener tarifas: {str(e)}'
        }), 500


# ============================================
# ENDPOINT: CONSULTAR HORARIOS
# ============================================
@app.route('/api/consultar_horarios', methods=['POST'])
def consultar_horarios():
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        cursor.callproc('SP_LAVANDERIA_OBTENER_HORARIOS')
        resultados = cursor.fetchall()

        cursor.close()
        conn.close()

        mensaje = "🕐 **Horarios de atención:**\n\n"
        mensaje += "• Lunes-Viernes: 8:00 AM - 17:00 PM\n"
        mensaje += "• Sábado: 9:00 AM - 14:00 PM\n"
        mensaje += "• Domingo: Cerrado"

        return jsonify({
            'response': 'success',
            'mensaje': mensaje,
            'data': resultados[0] if resultados else {}
        })

    except Exception as e:
        return jsonify({
            'response': 'error',
            'mensaje': f'Error al obtener horarios: {str(e)}'
        }), 500


# ============================================
# ENDPOINT: CONSULTAR PROMOCIONES
# ============================================
@app.route('/api/consultar_promociones', methods=['POST'])
def consultar_promociones():
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        cursor.callproc('SP_LAVANDERIA_OBTENER_PROMOCIONES')
        resultados = cursor.fetchall()

        cursor.close()
        conn.close()

        mensaje = "🎁 **Promociones disponibles:**\n\n"

        for row in resultados:
            tipo = row['TIPO'].replace('promocion_', '').capitalize()
            mensaje += f"• {tipo}: {row['VALOR']} - {row['DESCRIPCION']}\n"

        return jsonify({
            'response': 'success',
            'mensaje': mensaje,
            'data': [dict(row) for row in resultados]
        })

    except Exception as e:
        return jsonify({
            'response': 'error',
            'mensaje': f'Error al obtener promociones: {str(e)}'
        }), 500


# ============================================
# ENDPOINT: HEALTH CHECK
# ============================================
@app.route('/health', methods=['GET'])
def health():
    return jsonify({'status': 'ok'}), 200


# ============================================
# INICIO DE LA APLICACIÓN
# ============================================
if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5550, debug=True)