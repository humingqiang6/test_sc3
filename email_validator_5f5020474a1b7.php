<?php
/**
 * Función para validar un correo electrónico
 * 
 * @param string $email El correo electrónico a validar
 * @return bool True si el correo es válido, false en caso contrario
 */
function validarEmail($email) {
    // Usar filter_var con FILTER_VALIDATE_EMAIL para validar el formato del correo
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso:
// echo validarEmail('test@example.com') ? 'Válido' : 'Inválido';
// echo validarEmail('correo-no-valido') ? 'Válido' : 'Inválido';
?>