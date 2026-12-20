Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760591;
	b=45hbfIn2dIdupqKEpCo2vqoHmxBcvRzLYVcgitGadJ3eL1eeV5Ck8TGfoWofpAAJbWJL
	 aq0D7ytPMwol07/XfUKMekis1hnRL5JPscwXG4owLmk0oenKl3L6mLKeMZ+FGjAYEqk5g
	 DPAMk+FsNDHc2qvqqmT4vMh3UQp716doFI9mBZPpXlqlTEK87chmkftkds4+2LMnd/FS1
	 uzNCDvFaqs43HoWj0BxXIc+XIEOdQqlYGpVqWvk5NdaZ4DSt9JBu8atJd78fyX/9usDfc
	 JOYAqhi9Fksck1Rco0ojJIyEG+Wl8fxXa26EwhjBIdi6+5ySTsbnd5AeZELvZmObF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760591;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=8QTU3FpC9uJmZf7Ix6QyjIQvRhG5gGBYixWBIFGjE1A=;
	b=TSyfggRVlNgcKdXffnBvrT9bIjs/CcM5ekST4Bg3/e7AYxh8aLwb7GW0J0mULEI1Gvwc
	 PjusqJwEkSNMuYYYSY77YCPxgLObPlpGKWBePIHNTwNTdX7/kSbd27mpjWxcR5Ke5z4eG
	 KrT7tHRprUZykGqkbWlVbCv+aGBWagyy6lIIE/CoAIIWdHGNmuCNev2YqvaIjvuPDFJbQ
	 VdNsHSQwHVW6rUMxanlvnDHU55qZ3xO022niA3FutOn8NDsPSmvNVTUP2G/ewOIPxyFFj
	 QUyCu83B/xJd7IQNCJdwMUx5gtIkP6E5ehyaquv+Abgl5pXqaYa8Hho8iNxcR2hQpag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JbAkW3IR;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DE2606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22DE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JbAkW3IR
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1685894a91.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:56:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797760590; x=1798365390;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8QTU3FpC9uJmZf7Ix6QyjIQvRhG5gGBYixWBIFGjE1A=;
        b=p0WEolxuJ8cyo41+7zZKElrKzOdIGrXEqc5DXeo2ctWmZuNOd8MTpvGxQeE7rl7xNf
         JVCjqx3DpjuJLpvLGB+lzuhsXenHtOnL4+Fd6WWEJDaUV0sMjlgAqdFAUZTrYyst1U9s
         +bO7QJcct3nAE1EZaPbOkWiWHTnGlZeY4EVGxwoSk0UNEzxfzhieYvLjWUK6zHNUZTjC
         hYq5M/hzU7yjq8gh6T4XUxlA7qDLYbw+bmJCOw2G/CNpoMXfBPuVEzvOD4+109W2YLV4
         nOX2+sVj37zc19loTHIb5JckE7KGPDkWmP866Z+zK4E/dGDwpUA5rioRl2b0QHRN1FDh
         IZoA==
X-Forwarded-Encrypted: i=1; AL+hErGdF+iNxKGbpvAjh0HckFiyiMISKETm01LO4h+yiQ4IytU1gmcWTz6fcG95ChH9kAJG6oa4s+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4GJR1N9kgi2EytWHOG77iFCYcf8iE7uW99iwaqK+rZXiZaOtP
	KCiuku2LD7TKe8ouDIWtUhFIi0D55aKuJObTxzrpScTDYKzpa8/9iy3y3LjsZ5nqOzFqheUsPf5
	Mys/UTeqdkvS9JFdVOTGbI2C3/bmukZHxTPnWwQerULVjllTTERG5RM3zAujT+zscsFc4yMgbkr
	rB/qXVw4KQ7V5zsz6hruB+SGhNac0fWJDba+Q/u3icdd27QSu75MnQ7cgPwZhxxk4hnUEqnfSu7
	2kn7T2uHMk=
X-Gm-Gg: AZFdTZcCJOlg3oMul+ekr2tdapxOA1s1kwilZNxDlcGZWqhf1WkrWc2X0GLnOlmxUIC
	0G4wegCq3xeNMJdU0HOgpM5J65FwNdGjUI4jHVSAw9p0K3lxFR5G/6YYT4fd+U3pR1PvXDdHAsF
	YKWbtT2KBs+VUuyuVxZKPzzXSEq0HFFgKZU8rLXK26dSOjIp99+WkahmhSmh73Lrt2+RKBstNAD
	dGDTmV71WL8FVJTxfks31OoGOCazHKNyoIHO+qj1VebYxYohEzEqnHiNz2u/tc70/jyY26cu92R
	+g6dXp7bFDE3Q17A2mpLTf34Z0z3FReSuYBI9Quh/QbSdtwmEB+NqRGmWj1Haeb0ONgn7FLVcx7
	FNeZqeUzbVO5v+O7FI57Rg1YtmjPh4Dzxqv2uAo0++G1mLRxPwvyx3FpV+OW+iZRVGL30j4C+ud
	Y62VV+XmhvgPWe/E1eX88KbyGwvzDrs0qGijvlDwp2eZBcLMdc
X-Received: by 2002:a17:90b:1846:b0:3b9:740e:bef5 with SMTP id 98e67ed59e1d1-3b9b6969662mr2974751a91.49.1797760590281;
        Sun, 20 Dec 2026 01:56:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c9340f6bsm1820243a91.3.2026.12.20.01.56.29
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 01:56:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55f07466aaso318051666b.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797760588; x=1798365388; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QTU3FpC9uJmZf7Ix6QyjIQvRhG5gGBYixWBIFGjE1A=;
        b=JbAkW3IRZzMh3FB01i2d2slkmqt1pBrn6uPeazvDL+Fv8mJyPP8X6HVdKzC6tJCsAt
         gM9E+OS3b/eo8LXsMRWUuvwBhPxunY78j9ChjVfoi88ORdlXAVExhhyGeI8B2TKWhaKq
         vJQ8aC92fsqYPoosxPvbZIrRL/va3Rma+J7j4=
X-Forwarded-Encrypted: i=1; AL+hErEo5IZIafr13hDGWXCMgbS20BaJ8+hKwKIaDZzh+iQ774JelXBE6lGdD4lkwMYsbGSNCrZ54Nc=@vger.kernel.org
X-Received: by 2002:a05:6402:3993:b0:6c5:93f7:417 with SMTP id 4fb4d7f45d1cf-6ce63e9cf4amr1631463a12.9.1797760588388;
        Sun, 20 Dec 2026 01:56:28 -0800 (PST)
X-Received: by 2002:a05:6402:3993:b0:6c5:93f7:417 with SMTP id
 4fb4d7f45d1cf-6ce63e9cf4amr1631454a12.9.1797760588019; Sun, 20 Dec 2026
 01:56:28 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218041645.3889945-3-michael.chan@broadcom.com> <179772804547.3147.11437970599290962434@kernel.org>
In-Reply-To: <179772804547.3147.11437970599290962434@kernel.org>
From: Michael Chan <michael.chan@broadcom.com>
Date: Sun, 20 Dec 2026 01:56:16 -0800
X-Gm-Features: Aa3M54qepLd4gveFqeX01_0boBX039iDwXdR4R3MeCRD83iPxvzor66_QZ4kFUU
Message-ID: <CACKFLik7XRVD+egq87g9n1kGCtzM3u1YH=1m4bhujr_b4WzY8g@mail.gmail.com>
Subject: Re: [PATCH net-next v8 02/13] bnxt_en: Clear bp->total_irqs when
 disabling IRQs
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, 
	pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000481d4e06630dc133"

--000000000000481d4e06630dc133
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:54=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:

> [Severity: Medium]
> When bp->irq_tbl is NULL this branch skips bnxt_ulp_irq_stop() but still
> sets irq_cleared. Later in bnxt_reserve_rings() the restart runs
> unconditionally:
>
>         if (irq_cleared) {
>                 if (!rc)
>                         rc =3D bnxt_init_int_mode(bp);
>                 bnxt_ulp_irq_restart(bp, rc);
>         }
>
> Can this restart the RDMA IRQs on a device that has just been marked
> fatally detached after a firmware reset?
>

Yes, this is a valid issue.  The old code avoided this restart only by
accident if the stale bp->total_irqs happened to match the new IRQ
count.  When it did not match, static MSI-X would do the same restart
and dynamic MSI-X would hit the NULL irq_tbl (now fixed by this
patch).

The effect is temporary though.  bnxt_open() will queue
BNXT_RESTART_ULP_SP_EVENT and everything will be rebuilt properly
later.

If possible, I'd like to defer this one too.

--000000000000481d4e06630dc133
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCAdZglc
pDlhJJEXtU1QeUBdApfAxM/yoPinYKJljRWZaTAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjAwOTU2MjhaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQARdkk1CC5hanBiKBeC7UFER+DYxyPqdZd5wRe+ksxo
N6PgvEpkbMWXvSrMzjng6Km9B03Pr17T1pQPF6djGZPs3hQNhUWN4Vb/OkrI9eol3m/eiictwKP+
dZJqzE73OUxZwFD1avhL33wqGwdMC9MvSBaxtmjh3upr/LJyxJ/FVxEuFuLfYOULbnzug+1Zh7yQ
qtmWi0Vf21WKig2YdwizT6n1qh3l6sAh2MJ6fT3WbyXa5YqAkvm7Ml1uBp6P7zGsPc09MihEnOCD
XRDX5fGHcQ05ubltclCign1gFx6nmR7k6yGd932AMKNJXMXgHh5XnbfvvBNwKbaQc8upoV1o
--000000000000481d4e06630dc133--
