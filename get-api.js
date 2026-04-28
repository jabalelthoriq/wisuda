
const mysql = require('mysql2/promise');
const fs = require('fs');

const puppeteer = require('puppeteer');
(async () => {
    const browser = await puppeteer.launch({
        headless: true,
        args: ['--no-sandbox', '--disable-setuid-sandbox']
    });

    const page = await browser.newPage();

    await page.goto(
        'https://e-venza.page.gd/public/api/v1/event/3/guests',
        {
            waitUntil: 'networkidle2',
            timeout: 60000
        }
    );

    const bodyText = await page.evaluate(() => document.body.innerText);

    await browser.close();

    let result;

    try {
        result = JSON.parse(bodyText);
    } catch (e) {
        console.log('Gagal parse JSON');
        console.log(bodyText);
        process.exit();
    }

    if (!result.guests || !Array.isArray(result.guests)) {
        console.log('Data guests tidak ditemukan');
        process.exit();
    }

    const connection = await mysql.createConnection({
        host: '127.0.0.1',
        user: 'root',
        password: 'password',
        database: 'wisuda'
    });

    let totalSync = 0;

    for (const guest of result.guests) {
        const data = guest.data || {};

        if (!data.NIM) continue;

        await connection.execute(
    `INSERT INTO wisudawan
    (nim, nama, prodi, jurusan, tempat, no_wa, arrival, souvenir, updated_api, created_at, updated_at)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
    ON DUPLICATE KEY UPDATE
        nama = VALUES(nama),
        prodi = VALUES(prodi),
        jurusan = VALUES(jurusan),
        tempat = VALUES(tempat),
        no_wa = VALUES(no_wa),
        arrival = VALUES(arrival),
        souvenir = VALUES(souvenir),
        updated_api = VALUES(updated_api),
        updated_at = NOW()`,
    [
        data.NIM,
        data.Nama || null,
        data.Prodi || null,
        data.Jurusan || null,

        data.Kota || null,

        data.Nowa || null,
        guest.arrival ? 1 : 0,
        guest.souvenir ? 1 : 0,
        guest.updated_at || null
    ]
);

        totalSync++;
    }

    await connection.end();

    console.log(`Sync berhasil. Total data: ${totalSync}`);
})();