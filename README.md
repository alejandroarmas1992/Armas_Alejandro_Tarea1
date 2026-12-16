# Comercial Andina - Tarea 1

## Implementación de infraestructura reproducible con Bicep

Se implementó infraestructura como código mediante Azure Bicep
para configurar una cuenta de almacenamiento con un contenedor
privado y recuperación de blobs eliminados mediante Soft Delete.

## Configuración inicial

| Entorno | Retención |
|---------|-----------|
| dev     | 7 días    |
| test    | 14 días   |

## Configuración final

| Entorno | Retención |
|---------|-----------|
| dev     | 7 días    |
| test    | 30 días   |

## Seguridad

- Contenedor privado: documentos.
- Acceso público deshabilitado.
- HTTPS obligatorio.
- TLS mínimo 1.2.
- Soft Delete habilitado.

## Validaciones

- Compilación Bicep.
- Bicep Linter.
- Bicep Snapshot.
- Comparación de cambios.
- Validación final de ambos entornos.

## Resultados

La comparación de Snapshots permitió identificar
el cambio de retención de test de 14 a 30 días.

El entorno dev mantuvo su configuración original
de 7 días sin modificaciones.

## Evidencia en video

[Ver demostración]https://teams.microsoft.com/l/meetingrecap?driveId=b%21Urjq-WSPvU2LbFulioedMiTPxfqF0_VFmijHJhG0mkfRvBgidKSdTqodqvr5l8WE&driveItemId=01KPLUJUZG6H54AATAHFHIIO7D4U7LAUGO&sitePath=https%3A%2F%2Fudlaec-my.sharepoint.com%2F%3Av%3A%2Fg%2Fpersonal%2Fjonathan_armas_collahuazo_udla_edu_ec%2FIQAm8fvAAmA5ToQ74-U-sFDOAVVDg0mTDV05Hp55nvkJ0Mg&fileUrl=https%3A%2F%2Fudlaec-my.sharepoint.com%2Fpersonal%2Fjonathan_armas_collahuazo_udla_edu_ec%2FDocuments%2FRecordings%2FReuni%C3%B3n+con+%28Estudiante%29+Jonathan+Alejandro+Armas+Collahuazo-20261216_002137-Grabaci%C3%B3n+de+la+reuni%C3%B3n.mp4%3Fweb%3D1&threadId=19%3Ameeting_YmFmZjZkODUtZDE0ZS00ODQyLWFhYjctYjZhYWQ4MDhjNjBj%40thread.v2&organizerId=de46d0f4-6f8f-43bd-b806-5961e54bf041&tenantId=585a4d92-db1d-4bbb-b5ac-c5299e3894e3&callId=d3451fa9-9ff4-48de-917f-9c5530bb8d07&threadType=Meeting&meetingType=MeetNow&subType=RecapSharingLink_RecapCore&recapType=RecordingAndTranscript