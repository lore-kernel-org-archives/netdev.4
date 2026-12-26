Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291406;
	b=SIKF7wu1JG64dW11Db12BYz/MD8j+N89LVnSMwPdrmIDHjTa42iHfwXx1NLMtwiJUg1E
	 YDODOWBEWMgt63JKssh6oq5XIUIAueg/287KOV9KdU/dwtaeembmP8ADGQltPmjQv5NJY
	 Q1Em+4TWH3EvafF2nZabIL8HqmddQGwR4LplMJ2EJ22A3p/WBk9uuRvLV+jLfdzmrk+rq
	 Rj6QM5qWHUgC0q5feOHtSKb9YbABfvO2zKM0PMkZ1AQwIavsdyVSONSYRq9jF2NTkPigx
	 oN862ujreZbwgVwSiP0isuI7PDwM25cFlIrXZ4NY/Tx+jjJOIEQ+oPfcGHdCKlHpaYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291406;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=meiKSvNnoiLp5xWcQtY8vQm2l4CrzUQ1fSaRPyoU98Q=;
	b=GJiyfibBWa9BqyvcXZr2kGw3rd33ZRHREyxMQQWQQssqwwtBaJ6RrKXgfuw4ajc4FQXs
	 RNOBB3b9P8C1XEKMn9NeK+w/yupcPzWZIywMRstWnNZENMHlcp2hZIkfrJdcQF8+s3bt1
	 jnIk1h6LAA+vpjLcSLQEegUeesM/OnMDkC9W5eDa+ygO0NNSvVkPFbErTf+i7pbNumejD
	 qCaCjrANtxyCkawVz0dEtbEd2V7NjVxAseocCn1cU/uy6kaKoiSSwrRp6I4RVlTiYboJS
	 6ZVdeQhfFWQR4LOnkoYeWPJP2TZoCWzbOuNuA3dj4WxzLWJVDyZ879jTfCSZoJGS+wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XsluI1lF;
	arc=none smtp.remote-ip=209.85.161.98
Received: from mail-oo1-f98.google.com (mail-oo1-f98.google.com [209.85.161.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61CC606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 13:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C61CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XsluI1lF
Received: by mail-oo1-f98.google.com with SMTP id 006d021491bc7-734e9f2ab98so2472248eaf.3
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 05:23:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291405; x=1798896205;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=meiKSvNnoiLp5xWcQtY8vQm2l4CrzUQ1fSaRPyoU98Q=;
        b=cd81iA7fspOsMYGVTj0cMIROBTK6x4+Sic+x71WhmUA4o0cvjBMv3od5pQVYylplMd
         AiRkROIrm2ZwyuraYrDmEs8aeaRFSBkMaG8gyZqW0v8N3Yi23mwmmM5StetfpQz8SfQt
         HFUasykK2eIv+KQGmKtsojkSzWDEP3hfH7IsD+W7FXlRjQgCGOVgYJPejgx6LLxg7+Jw
         43pkVO+e0DLQpgLGp2umK4v/rQZvz3Kx8DSck7/3/BOOEBHJDtA7t73ULD/hss5c9oH9
         BL4nJcNJIX4aiGs0sOIKSttyvR4cUcgM8sFkk0ttullNtoKPN61FCGujS6uco1D6XdAt
         Lizw==
X-Forwarded-Encrypted: i=1; AL+hErGt1IoCxeJqrBR3Vb+nR6e9F97/iVRV1YNfeNohT9Xcm/eVijcbqEBig59CphWJYEoHvwEGTBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5SKMyPpqWszIgtZlBA5+4QmovxLeydlSvA2GNcUiRz6yaAehw
	t0u8nb7/zmcLUXFW0rLJvE3VW/haX9vHKDTURXRuBmvR6Vx88T82r9Jrll3yZbWDPzmHQCp//Hs
	L6KpuaSt9nV+h+Barg21i8DOm/xFAbgsdcDsUonORuSGTw09ArCmf4P/mqLGPU2iIMWB5XwaHLQ
	fYjpCj2niwBeiyDjXw2mT3kO4Yp1BbE33W0TdEUA2JUW+7ecqBcO+RlrTaqwVRdEvgaCZuNu4WS
	fwH6nAGyCM=
X-Gm-Gg: AZFdTZc9/pzIYqQlJvh7EbzY7Wg3yk1yMvvHRJxigzL3jY5vcGNwELvLzNbZ6lgvVot
	OFmmnS/uoWGr9G3FHUsRXKoH63Y0658FWfMEEGYvyRGIEDEmW3QEKjEpjmgE9DGcawuIH+FoWhW
	bRSr1BWKCo3muIEj0BpkV/bHbnsx10a3XI9t80wOdxTq23KleiI7cI7y1cZFokjt6V6byA8+PTP
	5NeH0XUnCxLAxKnbAhqBgApvCHN1e9+5+TURx1opuW5MsmWTN97gb2acZQpbfOSIMdYb25rPp1k
	JLd+REudGWAn1E7RtudJjBLr+mwWWJOxbwQL4QXxuWQEfDwU3+Vr9maS6UnjYNyPFav9Kvt022E
	hR2xvbY30iXqL+IOsABzswA9qISu/qz33j70/fKx8MIxz9kOj6CWBSH2IBqFXU6zva4htqMtMu+
	xSfx7ijqt0vJYhldAaLIdt4mFuTDB8PQglzgmPuflAeGidqLex
X-Received: by 2002:a05:6820:1516:b0:6ff:3c22:3053 with SMTP id 006d021491bc7-73ac5fbeddamr11146060eaf.51.1798291404544;
        Sat, 26 Dec 2026 05:23:24 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-72e66d8d564sm555199eaf.13.2026.12.26.05.23.23
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 26 Dec 2026 05:23:24 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbf7ced1a2so2368361a91.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 05:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798291403; x=1798896203; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meiKSvNnoiLp5xWcQtY8vQm2l4CrzUQ1fSaRPyoU98Q=;
        b=XsluI1lFYya2SNVtoXcv4Z5sNTvJwVg5jHwXEDMFGaPFPLawtsJwWN0vLMiZJFw5J6
         RgglSVHjiKUSpFo+ar5rqywo2398OcVP22iav52XaowS8jl/jHDbuaSv/ye6zPII9/Ij
         YZSyo36s0s09kF0kx6A2ncbwFXcYV6X2duyYk=
X-Forwarded-Encrypted: i=1; AL+hErGozBKdDAWUuMmHjnb2kD4rtNsN5YjXyLs1jHw2n9/eRtGhsma1Bjy8WRN5PDr/naJDQBjaLEQ=@vger.kernel.org
X-Received: by 2002:a17:90a:e7ce:b0:3bb:ae46:1297 with SMTP id 98e67ed59e1d1-3bbbb7c1e84mr10878651a91.54.1798291402659;
        Sat, 26 Dec 2026 05:23:22 -0800 (PST)
X-Received: by 2002:a17:90a:e7ce:b0:3bb:ae46:1297 with SMTP id
 98e67ed59e1d1-3bbbb7c1e84mr10878631a91.54.1798291402256; Sat, 26 Dec 2026
 05:23:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222081921.2190218-2-pavan.chebbi@broadcom.com> <179827434838.179043.3391299294752796952@kernel.org>
In-Reply-To: <179827434838.179043.3391299294752796952@kernel.org>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Sat, 26 Dec 2026 18:53:10 +0530
X-Gm-Features: Aa3M54pVdyoUQelIY9Jo22QBo5rBcfwAfspLZWdye0jV87WNTHRq2ir7t6Rfcxs
Message-ID: <CALs4sv3Rwr+N9ynWKER22PK4siwXcPaL_rXNsK6=X46X6csN3Q@mail.gmail.com>
Subject: Re: [PATCH net v3 1/4] bnxt_en: Stop DMA if a ring free times out in
 queue stop
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch, 
	andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000475952066389587d"

--000000000000475952066389587d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 2:09=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The new queue-stop handling depends on bnxt_stop_dma() to
>   quiesce DMA, but bnxt_stop_dma() returns early when=E2=80=A6
> - [Medium] bnxt_queue_stop() and bnxt_tx_queue_stop() now treat any
>   -EBUSY from HWRM_RING_FREE as a permanently stuck ring and call=E2=80=
=A6
> - [Medium] bnxt_queue_stop() and bnxt_tx_queue_stop() stop DMA only when
>   a ring-free helper returns exactly -EBUSY.
> - [Low] bnxt_en: commit message misstates where TPH TX buffers are
>   unmapped
>

These main issues are in bnxt_stop_dma() and in the close-path handling add=
ed by
commit a21be382802e ("bnxt_en: stop DMA before releasing rings the firmware
did not free"). This patch applies the same handling to queue stop. It make=
s
the same trade-off as the close path. A ring free that times out stops DMA,
at the cost of needing a rebind, rather than letting the device DMA into
freed memory.

When that commit was reviewed, we agreed that hardening these edge cases is=
 a
larger piece of work better done in net-next, and kept the fix as it was. I
think this patch can be accepted on the same grounds.

--000000000000475952066389587d
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
/HTPxpDrr4vzZL0yoc9XefyCbdiwfyFl99oBekp+1ZxXc5bZsVhRPVyEWFtCys66nqu5cU2GPT3a
ySQEHOtIKyGGgzMVvitOzO2suQkoMvu/swsftfgCY/PObdlBZhv0BD97+WwR6CQJh/YEuDDEHYCy
NDeiVtF3/jwT04bHB7lR9n+AiCSLr9wlgBHGdBFIOmT/XMX3K8fuMMGLq9PpGQEMvYa9QTkE9+zc
MddiNNh1xtCTG0+kC7KIttdXTnffisXKsX44B8ECAwEAAaOCAd0wggHZMA4GA1UdDwEB/wQEAwIF
oDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3Nl
Y3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEF
BQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1Ud
IAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIB
FiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAy
hjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJAYDVR0R
BB0wG4EZcGF2YW4uY2hlYmJpQGJyb2FkY29tLmNvbTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNV
HSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAdBgNVHQ4EFgQUxJ6fps/yOGneJRYDWUKPuLPk
miYwDQYJKoZIhvcNAQELBQADggIBAI2j2qBMKYV8SLK1ysjOOS54Lpm3geezjBYrWor/BAKGP7kT
QN61VWg3QlZqiX21KLNeBWzJH7r+zWiS8ykHApTnBlTjfNGF8ihZz7GkpBTa3xDW5rT/oLfyVQ5k
Wr2OZ268FfZPyAgHYnrfhmojupPS4c7bT9fQyep3P0sAm6TQxmhLDh/HcsloIn7w1QywGRyesbRw
CFkRbTnhhTS9Tz3pYs5kHbphHY5oF3HNdKgFPrfpF9ei6dL4LlwvQgNlRB6PhdUBL80CJ0UlY2Oz
jIAKPusiSluFH+NvwqsI8VuId34ug+B5VOM2dWXR/jY0as0Va5Fpjpn1G+jG2pzr1FQu2OHR5GAh
6Uw50Yh3H77mYK67fCzQVcHrl0qdOLSZVsz/T3qjRGjAZlIDyFRjewxLNunJl/TGtu1jk1ij7Uzh
PtF4nfZaVnWJowp/gE+Hr21BXA1nj+wBINHA0eufDHd/Y0/MLK+++i3gPTermGBIfadXUj8NGCGe
eIj4fd2b29HwMCvfX78QR4JQM9dkDoD1ZFClV17bxRPtxhwEU8DzzcGlLfKJhj8IxkLoww9hqNul
Md+LwA5kUTLPBBl9irP7Rn3jfftdK1MgrNyomyZUZSI1pisbv0Zn/ru3KD3QZLE17esvHAqCfXAZ
a2vE+o+ZbomB5XkihtQpb/DYrfjAMYICVzCCAlMCAQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UE
ChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0Eg
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCAAUFEP
/n7WHtWKNt8vAHviP0dDfcwzbdIOboZMHo38DTAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjYxMzIzMjNaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQCYd8RPSFUfOYv2OxW6pU2tgxfC63JdW01VaSp0fIzx
0CKr29YekIZPLwxrgiC+JIjgLxx9+6hkpnky2zJTQrwR8G1WIXZtDI1jdTkEYA0w0CJ6OsOoCtAo
KW9ORvlQipSpzmv/rafOtkfyV9w401ML45/EMoIyf6ZbZAlWyRtuNXZ4YDppiuDL7WE36HAQ6uw2
0rr8+EFuVJNmqDI6g6Jj26GFPfZCHd+YcvevB39BpH+q6l/idsL1wGj5TBgSgNQ6d3HTGQ21w83j
jHZUZMFnKbKVkuBcwPHBgDvqwrXEo2IFCSv1vR+ZIEiZm5UanjD/QNeZl3QI1HlJ/HQ/u3mr
--000000000000475952066389587d--
