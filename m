Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453596;
	b=R4j26s3SKDLFOugo4vKWWb4sNtdGHZdjVB8dECjyaeg2wt/y3q1M/27XApnFaYsZqBSK
	 yZW0eorP7SFg3Y3M9lefoS7GXcakLcY1uCceOScw4pNNy1EtIim4kkgMwu8ODmgH6Jpo5
	 lB7b4qy4XnowJRIggBLfl0t11PYw4t2DeN4ZhIVwY5ILO7vMStxe0lVlOIUhdOvE9osAs
	 9Z8YTyKJYNtoeR/c9UTiwJOmtrtvQv18gqU6uNG95G+FFws100CvwbDKt8pPZLOZUbMY7
	 TDtdD6YXb09R/WWcC+YlN8j54WVq9aiFIpeq/iRGuLy62JvBm1HoDVa4utoAWKn2ahw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453596;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=na/nk/htpA9V1o+90bGlvNLRnXsMrK39jk1R7//51xI=;
	b=K+kAX8CUYwZt3zyb8bEdePRiMjnfAyTeKTAnR1kamt3L8nQNogXTmW3VGKX9RIo0hQxF
	 kOjH+NIgIx76otu+3hd9L083zjnJPN59udrP+179SxwC4wnVI0L4kEDnnQ673Ne7SozTE
	 53wWJdcJ5Q/k2f1gr09TWtflTgz/lEqUXB0HjUnExI+dITe3CPhZQ828Meyh1ADX3zYGZ
	 2gFyczorZcqXBTI5tPf7/sEqTmW94BkGaJQ4oKupIJj/9h/zs3JSWNEyF2P0co2WfK6eD
	 AruptFLuTeAWD/aEAoRuHgKG80DrL46oRAtIOvRfLrwXEnv8DM7jV0fOVqSjjqNvuaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BAZX2jDw;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189B8606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 10:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BAZX2jDw
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8f24950ad78so2092922b3a.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 02:26:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453595; x=1799058395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=na/nk/htpA9V1o+90bGlvNLRnXsMrK39jk1R7//51xI=;
        b=ukJW0PHMY2citB1ILevnFQ5nJ8BCfF+qpgXAiTXGhqasy5mAF4KVbVZeIf2+LjPPi+
         NJWfwOEPWIV81NFIOQWiS7E+jAd22f61Yfu/kAlrO3U6HDdDtjvTop/8l9iyxtQu7VSj
         Vr03VVwDZNIBHqoC/ks08yvEplLqoGj8SdVleAPzqpjmZU0UG3OgEIpFy7/VpS2jMowV
         JgdqSuQTgTbolJyhzeAVpSt6NTDsyqDi8WXcFVvxTVChv+0qqeHJuyAecHD7FxiyXM7J
         au2dW97EN4RmqHmMnpwR6nS9FefMopqauLQ1ggsuzermKe15LxWKwY8B5vXxt5agWyTl
         fx3w==
X-Forwarded-Encrypted: i=1; AL+hErGqu08CFlL8wn5yErhi1JMONQO45itb+63PhgSLxWQdztNJ5ilRI/aBzL/aLhjW2CuJIb95bmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS+DMCp2hPJ/ctJme9ZGCMHyMcG8gHf5LyTRsE2QV5txgseAb1
	Xo0EZWpqHV4SN4GUwyLWbAHHZui/uTtTeVSGsG/BcgZN+XVZPxPOuP6MoNNgGtU4bZ7bQMgOADX
	er3yV0XhG6Zbh5CHV7NSwssPsdRO3bjIg7PnwArN43RYiCHgHgrZLhpKJWCOqReRZwgmJNzq8AW
	TdfHG8gu9vWcbXhcKQ9d50FizhKRDfZaY2JlK4Asyon4WzgDjMpp5qbUs6zoPjf28h46JsUGTFL
	qkl5l5x1gLZT67DHg==
X-Gm-Gg: AZFdTZevQt82yzy7EtcpH23L3R6PWK3uByKNV6zQBs8rFTnJB41vhTiQrX15fyqnJX/
	cTo0EXV6GPI3547TNPrMP1UbGvQ3EPQ5xClS/m60NrnVdTjeumRz1YpBEqvLi7g8F7YAsfJKmku
	nSZ8HNhphzgLz7va0CxnBWcnuf6rC01Mc8U7lCu9Lb4WGnv/+TDkwREBllDv9DDej55dPIvFKHs
	X8vRfwjZpAptd4wZsr/4lgoqRjBz0vFSPySfecH/bH11zOjgDC/pvZHpfvzWRfhVZltuG4rMf4K
	NiDTf8J5eqIkq+m2fqD8XVbQdyru1D7hI3Jtqnc0ARUR0GZoEb4rtD/KzpG2fZWho9xKaMWCT63
	WVOPEleN3QT2c8KcO8qdeAJmgZF0x7CCnz0P7KGZeBfz+beOajurVdTEedaIYxRa7F8a246en9y
	OdBR5PbAuwsDYY1PFV84FoW7e6sHhYqS2rKo+aNRgnap9jixWU8w==
X-Received: by 2002:a17:90b:2f0f:b0:3bb:ff17:fa50 with SMTP id 98e67ed59e1d1-3bbff17fc37mr12819380a91.51.1798453595277;
        Mon, 28 Dec 2026 02:26:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8f246273ee2sm739852b3a.7.2026.12.28.02.26.34
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:26:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38d15a426ccso4384443eec.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 02:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798453593; x=1799058393; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=na/nk/htpA9V1o+90bGlvNLRnXsMrK39jk1R7//51xI=;
        b=BAZX2jDwLjVgsczKjEWEn8eK+6OmA032StSJ7Ye9C82mTpDztLra8erBCF6BzBV2Y3
         amORT1vBNABWcrRHfIFHtYpenhszcLUfVndVVfe0+sxlvpJOg9wAiD9J12yhSlqIKgCL
         5IyZ8VUts4sZdOlFwwXdrmmDjVszb563uTLIs=
X-Forwarded-Encrypted: i=1; AL+hErEpexXft4YwC8dJl4XVqf9y5oiHyuBS4hIV3xfzUAJXck+eaqGVLBpawfDEeZemPwYx6MY4Bqs=@vger.kernel.org
X-Received: by 2002:a05:7300:5403:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38b1fc8a847mr27911827eec.25.1798453593499;
        Mon, 28 Dec 2026 02:26:33 -0800 (PST)
X-Received: by 2002:a05:7300:5403:b0:36f:4981:da16 with SMTP id
 5a478bee46e88-38b1fc8a847mr27911785eec.25.1798453592878; Mon, 28 Dec 2026
 02:26:32 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179835550903.179043.14062134097661684885@kernel.org> <179835903826.1302913.2545874710097389826@gmail.com>
In-Reply-To: <179835903826.1302913.2545874710097389826@gmail.com>
From: Bhargava Chenna Marreddy <bhargava.marreddy@broadcom.com>
Date: Mon, 28 Dec 2026 15:56:19 +0530
X-Gm-Features: Aa3M54rQucQ9ybdYCAdSgxiBVXOaP_3G1zzyc_cUskkJayF5eZw4EgbPHBGyU-o
Message-ID: <CANXQDtZD7hTN=R70=STX4jL8OOWYLM50a-re3MmZBoeCuEzbTQ@mail.gmail.com>
Subject: Re: [PATCH net v3] bng_en: add the 800G CR8, SR8 and DR8 PHY types
To: Alex Guo <alexguo1023@gmail.com>
Cc: netdev-bot+sashiko@kernel.org, vikas.gupta@broadcom.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000009c19fe0663af1b96"

--0000000000009c19fe0663af1b96
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 1:40=E2=80=AFPM Alex Guo <alexguo1023@gmail.com> wr=
ote:
>
> > Can this mapping make a DR8 port stop reporting 100G NRZ, if firmware s=
ets
> > the 100GB NRZ bit (0x20) in its speed masks?
>
> Yes, if firmware sets that bit for a DR8 module. I do not know whether
> it ever does.
>
> 100G NRZ uses 4 lanes, and ethtool has no 4-lane 100G DR mode, so there
> is no correct entry to add to the table. Before this patch, such a port
> listed the CR4, SR4, LR4_ER4 and KR4 modes, only because its media type
> was unknown. None of them describes a DR module, so I left the NRZ entry
> empty on purpose.
>
> If firmware can report 100G NRZ for DR8, please let me know and I will
> handle that case in a v4.

Hi Alex,

Yes, firmware can set the 100G NRZ bit (0x20) in `support_speeds2` on
a DR8 port.

1. The patch looks good to me as it is. ethtool has no 4-lane 100G DR mode,
    so keeping the `[100GB][NRZ][DR]` slot empty is fine.

2. If you respin, please add a short comment above the 100G NRZ rows so the
    empty slot is clearly intentional, for example:
         /* No DR entry: ethtool has no 4-lane 100G DR link mode. */

Reviewed-by: Bhargava Marreddy <bhargava.marreddy@broadcom.com>

>
> The link partner speed mask issue was there before this patch and would
> need a separate fix.

Agreed, that can be fixed separately.

Thanks,
Bhargava Marreddy

--0000000000009c19fe0663af1b96
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGqjCCBJKg
AwIBAgIMFJTEEB7G+bRSFHogMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDYyMDEzNTI1NVoXDTI3MDYyMTEzNTI1NVowge0xCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzERMA8GA1UEBBMITWFycmVkZHkxGDAWBgNVBCoTD0JoYXJnYXZhIENoZW5uYTEWMBQGA1UE
ChMNQlJPQURDT00gSU5DLjEnMCUGA1UEAwweYmhhcmdhdmEubWFycmVkZHlAYnJvYWRjb20uY29t
MS0wKwYJKoZIhvcNAQkBFh5iaGFyZ2F2YS5tYXJyZWRkeUBicm9hZGNvbS5jb20wggEiMA0GCSqG
SIb3DQEBAQUAA4IBDwAwggEKAoIBAQCq1sbXItt9Z31lzjb1WqEEegmLi72l7kDsxOJCWBCSkART
C/LTHOEoELrltkLJnRJiEujzwxS1/cV0LQse38GKog0UmiG5Jsq4YbNxmC7s3BhuuZYSoyCQ7Jg+
BzqQDU+k9ESjiD/R/11eODWJOxHipYabn/b+qYM+7CTSlVAy7vlJ+z1E/LnygVYHkWFN+IJSuY26
OWgSyvM8/+TPOrECYbo+kLcjqZfLS9/8EDThXQgg9oCeQOD8pwExycHc9w6ohJLoK7mVWrDol6cl
vW0XPONZARkdcZ69nJIHt/aMhihlyTUEqD0R8yRHfBp9nQwoSs8z+8xZ+cczX/XvtCVJAgMBAAGj
ggHiMIIB3jAOBgNVHQ8BAf8EBAMCBaAwDAYDVR0TAQH/BAIwADCBkwYIKwYBBQUHAQEEgYYwgYMw
RgYIKwYBBQUHMAKGOmh0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5jb20vY2FjZXJ0L2dzZ2NjcjZz
bWltZWNhMjAyMy5jcnQwOQYIKwYBBQUHMAGGLWh0dHA6Ly9vY3NwLmdsb2JhbHNpZ24uY29tL2dz
Z2NjcjZzbWltZWNhMjAyMzBlBgNVHSAEXjBcMAkGB2eBDAEFAwMwCwYJKwYBBAGgMgEoMEIGCisG
AQQBoDIKAwIwNDAyBggrBgEFBQcCARYmaHR0cHM6Ly93d3cuZ2xvYmFsc2lnbi5jb20vcmVwb3Np
dG9yeS8wQQYDVR0fBDowODA2oDSgMoYwaHR0cDovL2NybC5nbG9iYWxzaWduLmNvbS9nc2djY3I2
c21pbWVjYTIwMjMuY3JsMCkGA1UdEQQiMCCBHmJoYXJnYXZhLm1hcnJlZGR5QGJyb2FkY29tLmNv
bTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNVHSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAd
BgNVHQ4EFgQUkiPQZ5IKnCUHj3xJyO85n4OdVl4wDQYJKoZIhvcNAQELBQADggIBALtu8uco00Hh
dGp+c7lMOYHnFquYd6CXMYL1sBTi51PmiOKDO2xgfVvR7XI/kkqK5Iut0PYzv7kvUJUpG7zmL+XW
ABC2V9jvp5rUPlGSfP9Ugwx7yoGYEO+x42LeSKypUNV0UbBO8p32C1C/OkqikHlrQGuy8oUMNvOl
rrSoYMXdlZEravXgTAGO1PLgwVHEpXKy+D523j8B7GfDKHG7M7FjuqqyuxiDvFSoo3iEjYVzKZO9
NkcawmbO73W8o/5QE6GiIIvXyc+YUfVSNmX5/XpZFqbJ/uFhmiMmBhsT7xJA+L0NHTR7m09xCfZd
+XauyU42jyqUrgRWA36o20SMf1IURZYWgH4V7gWF2f95BiJs0uV1ddjo5ND4pejlKGkCGBfXSAWP
Ye5wAfgaC3LLKUnpYc3o6q5rUrhp9JlPey7HcnY9yJzQsw++DgKprh9TM/9jwlek8Kw1SIIiaFry
iriecfkPEiR9HVip63lbWsOrBFyroVEsNmmWQYKaDM4DLIDItDZNDw0FgM1b6R/E2M0ME1Dibn8P
alTJmpepLqlS2uwywOFZMLeiiVfTYSHwV/Gikq70KjVLNF59BWZMtRvyD5EoPHQavcOQTr7I/5Gc
GboBOYvJvkYzugiHmztSchEvGtPA10eDOxR1voXJlPH95MB73ZQwqQNpRPq04ElwMYICVzCCAlMC
AQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UEChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMf
R2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0EgMjAyMwIMFJTEEB7G+bRSFHogMA0GCWCGSAFlAwQC
AQUAoIHHMC8GCSqGSIb3DQEJBDEiBCDJPS3DjVJUeyf8EC+qYe9VHA++5vWVeH8svLnBsKwwSzAY
BgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0yNjEyMjgxMDI2MzNaMFwG
CSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEqMAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYI
KoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCGSAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBbwKee
X47Bez4y82uZrxsIY4YVR60Shl/6wyrfEVL98f6Alkce6edxs+PQooDc/c7/ftSf2CBfvAMSkfFh
0XJunVkRf/4Vbml2hcLkOE92B8fUP384LxtKM9oq6LBc3UCk62haQvzq308dYTh5XX4zVCmDgveq
3QzYQR+VDr7T7GwlVJunU5Mxn/3xqti1Q+6+PqM3Lq2zGK+5hcexOSoN+QFPtVHbymrBhLcVwvOB
e9MwNeW0wxpYUy2w7vnR5Hb2ivSKvD3tghoBJFAG/tXOAPBMrX0YYlVfxZqCL2judOYZTPLH+1No
lpRMki1umajDEVPOGzqR1u23oteI/1du
--0000000000009c19fe0663af1b96--
