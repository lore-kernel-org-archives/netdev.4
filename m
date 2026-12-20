Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758544;
	b=Ebn51BqB65UyJt45nk6lnaD8qhNOT5IGwPzANRQtdZW+ckZAKGmPCzM/O1hS0/aqpO54
	 /cDHy3deNez4hX/Wu2pvDuGNJaazaTzwXn1d+4/JTKnjMn2zDIXy3FtgDSX3i6g9VMsWB
	 u+k8TRlHevsrfM4diutuoDINqQlQBDoIvL22q/VzYmspkmknBHnaJSTzha4S57TRAyvvB
	 y6cnHy7u6Bi9X0t7tzOUS1GNOXuh/PIzj15Z8HSuKOGerj47d5m0Uf9AYWOLKj5XcK2+v
	 3lgjX7X2BQS0gtrqFyOXL8k2UMGu8VHCASZ2m0TXo39w06pyM6dvE6NVBZYCF0j71RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758544;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=jXJCL8bzLHdJh+Vten6mN2M9M9wkDE0H9YhbNGvHi8M=;
	b=TXjXA3Em4c69XJYmy+0iGI2gFQZOJbPrBLtzes0rzoEDxx7sWEhVBf2bZF8D7CT/0P3/
	 2FRssQ0EBbIG6RpPBrPMGgleH+d81IwkgKY/j4juvwfcxZyaS849QGseeaIckwVaT3gz+
	 oMhjwg/T+p+yPDrQNx6uiT9S6LfUVyGUx3q3svd5mh+puouzDR+bFyxPHg/SDG+oYzZ3O
	 TRTnNlilSSBhaLC/+weMT7vQLrndJxONN22WjyTzDxKUP7JCAclXvZVDe/EbJyS5yQnRR
	 V1VyaBj0BK9EDSBuVfvEAs2nZg27cZmXAyiNHsl8IkbLwoQK37fontKdVkfkWKIjkYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hi0EHVpE;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D1A606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hi0EHVpE
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f53ed6a424so21489955ad.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:22:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797758544; x=1798363344;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXJCL8bzLHdJh+Vten6mN2M9M9wkDE0H9YhbNGvHi8M=;
        b=WC12e+PyJGnX6EL2qxNXiUtbYqTDgO36P3vCe8q5lP3d3rAA9neC3I1kZbZdR5UFUt
         KltV8SxY0yhYYswMNNKFs1RUCdQpOj3/+YWVDbUMVzrRdTviWuezHPOW5XjOFHWCg/46
         UjkvH4dtXMPKgiZNIbuTthx9vTYfkJDrpna/fbV27vicoDz1f5wjoDklm8x1Kns+v6WJ
         BxumltGd9b5U5vrA7sYnotPz4Odxs4/lWgqMJwnZA0UegiQcGOQTT3RN+glv3LFGriP4
         ScMNrufc8giH7+3fNOZfKgZVtsAX+GgfAY5EBqT8gdcN7gp6VYvI5U60I3oqLnoe82sg
         sVbg==
X-Forwarded-Encrypted: i=1; AL+hErHRQ4EwNb+APQ3mn8N9VqUn+lywi3UC9vR/6YdO0wKjOU9WXtUXOpxeAY+4i7rpeWnBHd9Xtd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/HD1ndie9eRUSq1bdEJTgSmbqwOEeVOxxIRetycHVfmP6DVTC
	hVg7ywTYx5N4eC/FXDNzPFCM8Lq6ZRpmGRUSLVO+SiE+1M8Tc/3a7i/aJ0+B01LEbGAOvNXAjAx
	LV6jpEr1Lt3WwYJsS34dgSoPuZaVmQjqTIMnxRo0yta4DI/+r7QmO79A2dkbx3XmRfj6QYI75TL
	7NdBEW02mA7O4zZYStIG7lYsnVczvLeYcUMqSpzlAgM/+l+ddJ+Gwc5dsg4sJwF5vS7uQe1nOTa
	RC7IQXVp3A=
X-Gm-Gg: AZFdTZcLLkgdt+j+mnVpOCqC6OGAAifyM8evwdw6n2nCYMrpQHHATRx+birJVlJCboT
	TUUO5cj6Rh4CALkpTvyn2DwLUu6bMJlcqML1s7YWl3xdSMSXyLOYy4+QUTMm92tpxyVnGWI8/D5
	MGSNAi3v2GYGxYKs7d3OYJ3vqj5fC7PFQoQKqHginUoYf2vRJh5ykq8enWrYJ2rtKqDZXUo0vG/
	jY5ZuHYnvbeKJVyMDJNlsqqTpDNqKRsgBYymqrDYDJsU8V9KQDHGO0UdxIla7VKF8R5xP1MSY24
	CET6iUkRfuGPpXF3MK1w9W/37LopfOekMx53nMD2DB8mApJsLZ/4TYkimeMF/JNhHZiEmb1ahyV
	37PI+iRDU5gJU/F8R1rbT0KalBUiZxNS+R9xIeqwWjM+JSkkh/dU3puby+UBdDsZmKOB8pgRe5r
	jK8JQnVhG7l93UOiDTndCoNLU228ypjvdoFVGy+EPCqzs=
X-Received: by 2002:a17:902:db01:b0:2f1:8f60:3b7f with SMTP id d9443c01a7336-2f58cb3c934mr32167295ad.7.1797758543487;
        Sun, 20 Dec 2026 01:22:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f58a218985sm1673755ad.41.2026.12.20.01.22.21
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 01:22:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5997e6c979so80838166b.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797758540; x=1798363340; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jXJCL8bzLHdJh+Vten6mN2M9M9wkDE0H9YhbNGvHi8M=;
        b=hi0EHVpEFQuSb8/6A/VdFjaarKvo46bWqfFOZeGa/mQj07PpXYB0oi1nW3g5DFJ4rT
         ozhDrfxNdUTpA8Pirn+d1JN2s4W7y1dNyIKhpXa1Tm8M4L1imKTR3AUliGTZXq4LQZbU
         Sri31Ckw90UzM2Zdoezs2UxYlIbVYP2E2QhA0=
X-Forwarded-Encrypted: i=1; AL+hErHpIbwHzYbD+vHgkj0mQxVXQn+UtoqvKLJxo7xyeCSjNKwn7+pv35158HxbMd8H6DVwYRZU62s=@vger.kernel.org
X-Received: by 2002:a17:907:1b08:b0:c55:5428:e6f3 with SMTP id a640c23a62f3a-c59914fe337mr296839666b.31.1797758540169;
        Sun, 20 Dec 2026 01:22:20 -0800 (PST)
X-Received: by 2002:a17:907:1b08:b0:c55:5428:e6f3 with SMTP id
 a640c23a62f3a-c59914fe337mr296838266b.31.1797758539833; Sun, 20 Dec 2026
 01:22:19 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218041645.3889945-14-michael.chan@broadcom.com> <179772805113.3147.14311441783348414099@kernel.org>
In-Reply-To: <179772805113.3147.14311441783348414099@kernel.org>
From: Michael Chan <michael.chan@broadcom.com>
Date: Sun, 20 Dec 2026 01:22:07 -0800
X-Gm-Features: Aa3M54o2TV1BhPeFwEQ2Cmoq9VAzz90G4CTl3WeUCeenPKrp1eVCfGDgJu_nI4c
Message-ID: <CACKFLimhJO_3OayFPZv3D921TuFjVr+ML1O1kVEzbU8Yvjwy4Q@mail.gmail.com>
Subject: Re: [PATCH net-next v8 13/13] bnxt_en: Fix ring accounting/validation
 when IRQs are constrained
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, 
	pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000003290cf06630d4758"

--0000000000003290cf06630d4758
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:54=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:

> [Severity: High]
> This only fits the rings to the vectors when bp->irq_tbl is NULL. With
> static MSI-X, what happens if the rings were trimmed earlier and the
> table already exists?
...

> The same flow existed before this patch. However, the commit message says
> the patch handles the case where "there are not enough MSI-X vectors to
> satisfy the current ring configuration", and that ring adjustments for
> static MSI-X are now centralized.
>

This is pre-existing since commit:

674f50a5b026 ("bnxt_en: Implement new method to reserve rings.").

This case is not fixed by the patch and I'd like to defer it.

--0000000000003290cf06630d4758
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
DPVtLUtep/P3evQuAtTQRaKedjamBcUpJ7qUhBuv/Z07LlLIlB/vfNSPWe1V+njTezc8m3VfvNEC
qEpXasPSfDgfcuUhcPR+7++oUDaTt9iqGFOjwiURxx08pL6ogSuiT41O4Xu7msabnUE6RY0O0xR5
5UGwbpC1QSmnBq7TAy8oQg/nNw4vowEh3S2lmjdHCOdR270Ygd7jet8WQKa5ia4ZK4QdkS8+5uLt
rMMRyM3QurndiZZJBipjPvEWJR/+jod8867f3n0CAwEAAaOCAd0wggHZMA4GA1UdDwEB/wQEAwIF
oDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3Nl
Y3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEF
BQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1Ud
IAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIB
FiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAy
hjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJAYDVR0R
BB0wG4EZbWljaGFlbC5jaGFuQGJyb2FkY29tLmNvbTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNV
HSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAdBgNVHQ4EFgQUJbO/Fi7RhZHYmATVQf6NlAH2
qUcwDQYJKoZIhvcNAQELBQADggIBABcLQEF8mPE9o6GHJd52vmHFsKsf8vRmdMEouFxrW+GhXXzg
2/AqqhXeeFZki82D6/5VAPkeVcgDeGZ43Bv89GHnjh/Vv0iCUGHgClZezpWdKCAXkn698xoh1+Wx
K/c/SHMqGWfBSVm1ygKAWkmzJLF/rd4vUE0pjvZVBpNSVkjXgc80dTZcs7OvoFnt14UgvjuYe+Ia
H/ux6819kbi0Tmmj5LwSZW8GXw3zcPmAyEYc0ZDCZk9QckL5yPzMlTAsy0Q+NMVpJ8onLj/mHgTk
Ev8zt1OUE8MlXZj2+wgVY+az2T8rGmqRU2iOzRlJnc86qVwuwjL9AA9v4R13Yt8zYyA7jL0NiBNP
WaOSajKBB5Z/4ZVtcvOMILD1+G+CVZX7GUWERT9NRXw/SyIEMU59lFbuvy4zxe3+RbOleCgp3pze
q8HE2p9rkOJT3MkCNLxe+ij4RytIvPQXACsZeLdfTDUnjeXCDDJ9KugVhuqMelAZc4NissPz8FOn
2NK++r5/QamlFqYRhsFxSBIvhkh2Q/hD3/zy4j17Yf/FUje5uyg03FblSBOk2WYpRpXEuCpyn5pb
bYVIzfhQJgwGfO+L8BAeZIFjO1QL3s/zzn+RBlTl4wdDzh8L9eS+QEDhMcSsqb4fFRDbsoVuRjpx
R5MunSUzk4GcmmM19m7oHhPGeKwIMYICVzCCAlMCAQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UE
ChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0Eg
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCBSi8Ug
hHCeglNGhU4O8ZQuprsKIoajMlh517T0zv9f6DAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjAwOTIyMjBaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBRNQmYU8qdibxGYj0v6VqPpDAYY2bv6b3K57hdxBEU
jeU5AZd932v3kEFwcHd52l+hkXY6ZNRhFSiwgk3o52p0eSKY7j72/KZzZDgIGWP4NHj3bKehsjq7
BOEXqm2yOexDlRsd0xB7I1exPrXDykb4h4626FMjKgqJ4EUUKYMkPJOwURlTPvbGWVqHYwm9qDBr
zq1p34maHFKtPcHnKEE1NWjQ0O6G5SL8XirR7wGaq03RAqL3yCUFTVvoMpLzx9QvlftUXWB7WEUE
47iLDl+dOFnVw2FEcl3N1e4B9ebRAhKAXiHFLfPOIk7oGlbs0wH/PVqwEWB5zZJs6TogdbFk
--0000000000003290cf06630d4758--
