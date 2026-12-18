-- V91: Alinear la política de privacidad sembrada con la marca y el dominio de KIN Medical
UPDATE privacy_policy_versions
SET title = 'Política de Privacidad KIN Medical',
    content_md = REPLACE(
        REPLACE(content_md, 'KIN Salud', 'KIN Medical'),
        'privacidad@kin-platform.com',
        'privacidad@kin-platform-medical.com'
    )
WHERE version = '1.0';
