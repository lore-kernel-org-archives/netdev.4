Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293214;
	b=fYtBRgvCg6541k6Ys13p5olw6f08geHGm9gpfZirY3xqYMpIb4J5mKDUMjDMXzHAbHll
	 ZbwXq3oE/3dDN220cvFUA6bv/tLX1HnN+fuV0HeqyrFrV9IGP6oZwfV8oY6ffnY516IZb
	 eKWSPbU97Cz0d6yzIukztWUxq0dvNIs+t9q5cfB/t3rEgnrL5lvotINMrmayObssAejTZ
	 w56HxOkhfb9MrI+Hnu5z1yeRsNNHFO8bfoB/1b8cfhZrd1sUPx/kIvC+MoSTA8n4IPp5p
	 3yYWl5C/0ZMwAigs9ymmVeYXQMq51W3DoYbI2ytz0VTyqES3/F+JNkw3EdEVI07Uj4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293214;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=SavA/On+6hMQ5neIxW/R5aMYGTZg7APPI4rKopAYoI4=;
	b=v/AwkGIncpy56uvgeEL/InjCak/764ZEyLcHyJTWYsYLTQL7TYr8h/wKLrg2CHBAbf3J
	 rR7E6enSImqNUmDfkfq2PM7JZHjI031N26PHRBSpnksy6pZO9iXvk6U3+4wI+PJltrRfQ
	 /lKs8modBPUNOIk3drgzyt9LgvplW5M7HMqBgnWmIz2pRRjZSthJ05Zi55eqwsHk/ufAI
	 0Vqddzlfx6b/Ju/dtAx0IAh6txHuJ9HpLb0SeR+SSaQ1bugBjFoLgyg8DXRLm8ZRFRArO
	 Md3HOqONvD6dnGv4MjMggIVyY7vqCZghkQwQOBl5qxTTeI3tI3JM8a+pQA5w8vacjfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NMK9chuW;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121A1606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 13:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 121A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NMK9chuW
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so1283350a91.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 05:53:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293213; x=1798898013;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SavA/On+6hMQ5neIxW/R5aMYGTZg7APPI4rKopAYoI4=;
        b=xypxIvRtHIW6oVN1FkS4mx3rE+VMhswe/Ah4rRXIvg269oqS0qf90WT0OeaePW4PBw
         BZstCXkfb9EwrmZftBgYrTjflhPoWKHQyrFWuaowl8MUFei3xOVPrpZ1Teq+CIOX70+J
         Ae9CuQAfF2SZ1qLR8GJARwDKYHxyzr9rRSfE841uZcqrROmgRxGOwGLpXcHkDyPZ4ImY
         qA4/zLnxLKLm45E3YfkgEnLr0o93B4F2UJJudt2jNMGuYNmDRpYZWiOjjDS1V4Hs0LWF
         Kp667d3Z0WZpHPJdIeTz6ld/TCVrwWaW8FEFKrzLPIKomiTypz90M41SgC7aDQjoo37j
         hbcw==
X-Forwarded-Encrypted: i=1; AL+hErFiSPEmJbgUvtsqTMnVxVBbPF40M1U/RWaw1qsuNm6hV9r4FfeVY/rVzHJAJFI0cbu3Pn1k0gk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOMAeKSFEIaRV5GhqQPPBKq0kbRHxdxZZf8v+BeAzJ8YlssWy1
	bvb9FJbkKGcIfkotY9nyFUA96qqgxcJLTCfJrxdQY4yM0hSEXCW/23wL64PJYWxu4VQlo2Pxsbm
	JlAsORBl3OFII1+8cFghLxu3KuqADAKJLB8K2GtkBjHAjmXd5mlxFr947KCYc95bEtfxQAtffQj
	C7igqI/O4JJvs+BKNfzc6skHZC9usZlESSKl0fy0wCQzLYQhb80War0YB70aZeokrmVVSba95p7
	3kFKn4r2Zg=
X-Gm-Gg: AZFdTZfBIqr2cFLaQoEU86tiVgY/7pMITJaKnP+BfJeDkMUUOXqxTQiSp9X5NpW8jbl
	XT1R3k8pCJsL9dsjsRM/OGIBBxM/Kzwan2fru7rRlePIdDbCheo0TvfUbvlEtfw69HqIMI95XYU
	5Fj4IlDBasC3147kjwRAu5e461MeF0cMqM47N9G4zqbQf/ZusRdXOjdtPE628vrmJhZuwl3z1uy
	b+/KQ9Q2ULG/ssK9GsR28KmaGmzwQd/7b7oQ1RekyxIm8cZAqbQisKp3uVml/RIMHZadhSaDrTO
	Ek5dacUE86ZpTRChWVbEWvjDt4T7QnpydtVhLa/lBdi3tdUeG0DCMPhitVfF4tTo89zLJiZs64n
	KMMJMy3aSL9oyX0KBXwnWShMAtvWwqQpgoT9XuHt9k56CRb34u9wfN42E8lArkp1kfsCEuRuEpM
	aMOU1QfMbhlGvZQBe8/XR/gbsSZfjrtWfb5/HTsD9q9rCYVIfd
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id 98e67ed59e1d1-3bbbaead447mr8595427a91.4.1798293213025;
        Sat, 26 Dec 2026 05:53:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb65770ff3sm6821447a91.3.2026.12.26.05.53.32
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 26 Dec 2026 05:53:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1a5506329so36528675ad.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 05:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798293211; x=1798898011; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SavA/On+6hMQ5neIxW/R5aMYGTZg7APPI4rKopAYoI4=;
        b=NMK9chuWQDx3nuMP+Hul9gKevPmRSsCSJYK4iTZrlxPHRCF7twfeHI9wI4SgMd8xSc
         EPm1EOEmBiNeg/jbu5T6JHlifRgxqa5JeNuB7l/xPVBqLpU2pEM56uJ2OtVWrCxXptv+
         MhRHuKfQqGPfgyosoGLdR+PYaVkvWPHem725g=
X-Forwarded-Encrypted: i=1; AL+hErE/cBb8wtEwc9eJ/MGx+fF3xKF0RNUVwpo7fKgrQeqiQAiyJUj63MMQe4LktqDMTXoTaCvImyI=@vger.kernel.org
X-Received: by 2002:a17:902:d510:b0:2f7:31df:acfe with SMTP id d9443c01a7336-2f765886439mr108569425ad.10.1798293211141;
        Sat, 26 Dec 2026 05:53:31 -0800 (PST)
X-Received: by 2002:a17:902:d510:b0:2f7:31df:acfe with SMTP id
 d9443c01a7336-2f765886439mr108569225ad.10.1798293210702; Sat, 26 Dec 2026
 05:53:30 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222081921.2190218-3-pavan.chebbi@broadcom.com> <179827434952.179043.11786219984043868673@kernel.org>
In-Reply-To: <179827434952.179043.11786219984043868673@kernel.org>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Sat, 26 Dec 2026 19:23:19 +0530
X-Gm-Features: Aa3M54oGAygfSY04XhXLgSo-oAFcNHO4elUotfJgbKnn6JtXqV2qZrxQcldz_nA
Message-ID: <CALs4sv3cieNftkafmE9Z+50_3HG0dsxAsB+XSqouojr3bcJ4=Q@mail.gmail.com>
Subject: Re: [PATCH net v3 2/4] bnxt_en: Unwind queue start instead of closing
 the device
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch, 
	andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000013d46d066389c4ce"

--00000000000013d46d066389c4ce
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 2:09=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 3 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] After the saved queue fails to restart, bnxt_queue_start()
>   leaves bp->rx_ring[idx] with no hardware rings.

This is only reachable after a back-to-back double failure , which the core
already treats as unrecoverable. Before this patch, a failed ring allocatio=
n
in queue start called netif_close() without RTNL, and a failed MRU update
left the new queue running.
This patch replaces that with a reset that brings the device back.
Refusing queue restarts while the reset is pending is a larger piece of wor=
k,
as reset handling in the driver, firmware reset included, is not fully
synchronized with its other paths either. That needs a broader fix, better
done separately in net-next.

> - [Medium] bnxt_en: bnxt_queue_start() arms NQ while TPH completion rings
>   are freed

Same as above. After a double failure, NAPI is enabled again only so that
the reset can disable it. The old err_reset path also enabled NAPI and
armed the NQ before calling netif_close(). Not polling freed completion
rings until the reset runs is again a follow-up item..

> - [Medium] bnxt_en: deferring page_pool_destroy() in bnxt_queue_start()
>   causes DMA UAF

This also needs both starts to fail. The buffers are released from the ring
right away, and the pool is destroyed by the reset. Destroying it here woul=
d
need every user of rxr->page_pool, and the reset, to handle a queue without
a pool, which is more than this fix should take on.

> - [Low] The new comment in bnxt_queue_mem_free() says 'A failed start
>   zeroes the clone.

Right, only a failed restart of the saved queue zeroes it.  I can fix
the comment if
a respin is indeed needed. So unless anyone feels otherwise, I'd
request that the series be
accepted with the explanations above. Thanks

--00000000000013d46d066389c4ce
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCCNQsOo
iheB5sLoDfSDToD9dO3J1ysWDzorOOHWnRllqjAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjYxMzUzMzFaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQCApVU+5Sd7PBlyyC4chS5WSBbkqzXkOAWrN1FVFxWF
i9Z+8is8EgADzSwj4sb5Z7PBeT1zbZM72HnpRN3C7ZpUhlERBcu/VtOhF5dCNt/I0xzMA4jo+DY2
riLCC0BCIXlXgQGnih1HHK9ZqOvyME9GSIsPAxpcALQUI+cztjW5piVOjdMuw1v9WcHQCgmb1VTB
TueEllBwF2a2IDGApVtMV5iPT8C37aECxfQSEYhQN8fpDSifBlhh0/PZhWAV3d8fdIztss/dzefV
idLAV9HQ5F9NZ7flcsM0vJcUiuMP/K+1q+J1pCEQ5OgbIsXmT9lJ4yXuN75MJtycNLtvg0vz
--00000000000013d46d066389c4ce--
