Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829178;
	b=J8cBk1203IsrSuDbxZ8jYYT4CiafZaIQPZY6SPqKWNKCsYQ9hyvmT4Drr++Q23LXJWLJ
	 XaWZ8KigfrVZIS0n02C61Sl/QWb6nd8DV3lk4AHoOGEmrDCXs8gb9CuILT3oqrbXLrHRW
	 VosF3bccCiZYYFwnWaduKNadm0dHTHDYTiu+IlRVYItKPrGxlBdP2/LZlRbjH7YDEoSd3
	 k/9e10EINs4zes8w1ez6da3eY6U4AHUMzxCHGV+HecNhAGAxfty5DTlXsdMGfs6TMi7Gn
	 TEKZEyEwmJ07gdkRTt7VP4pb70Ur+Ax0IEQ0xiZhqwxJf4J4hIun2Qi0TApFl6jrbVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829178;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=gTPTknox6ZjXfRepSthSF+eq6Q1HELWliPu3ak2/Qzk=;
	b=haGfY04S62JhcRwfRt+1VxvDjNvqqjZqeH8JzBzcUAoRpT+eEbvE05K+3OXhNjAoSlsk
	 h2xLbNhCY3F5HP/2vZENKXLrGENsjo18az4l55eNtelqIy7ZuxzYcjZUJz1/K6za9HFE2
	 KsAhM8cNzcvn56W0k7zNA5Rgpz9AWjyCQhYFMyUZhGb3Hhu0GdaK0ZTdUAdVj0d/MGV5L
	 bqqmSFjb2GAzKhcDEIvsEgIgaN6h9eg5TjfS1KgXwypM9su0owhbXpFrRGjyTEjElavYC
	 1383/8srD1SWRM68PQXlwOO9koE6eg06ayVsMKi66NAXjQqPCCaoC1fxF2tmMPuAZZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CaVRufKh;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF154606A332
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 04:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF154606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=CaVRufKh
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so2002480a91.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 20:59:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829177; x=1798433977;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gTPTknox6ZjXfRepSthSF+eq6Q1HELWliPu3ak2/Qzk=;
        b=CGLe/Y+dEJqPjGYK0DWwXb+wfYTpvaOg3pghgm4yqo+SzslwwBBaT6JSCPZ+1Usi9E
         lomNHVqerVwV6uG7G6Ac+uhJDPDLW9aLlB4ieY6DHh/jhr6srzmwq34ETk4imXOp9cti
         kgqOuUSMPJ/MGFX6uiJt1VpPq0E8UzNb7EyD8DAsaNwr9+KlKlYKA9baPo0w2o7MYU8+
         DPHRgfnGPxdo4F/vovVbnosN5QwNw2gOMAu46FNDDI4b5/4xFQ6dMrWmQLZeVGS+7oWz
         mZOoMQLni4dcHcwDbLgCFrNilu/xtco/y5r+ol70zhZ22Pdc1D+3/tr+h3Py90VJa14y
         7piA==
X-Forwarded-Encrypted: i=1; AL+hErHsPoTi2qKY2gNrhV+LeF65zMFgBhxK4Qoz/yYlNLGbK0iR8we6cquS15I8/MMmeF1GwCcAAto=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1tWJGat124EopTpDZlnY3f3Z1qaiKpH95vh77A9DG5viCNnmv
	/7omxkQo6cZhreyVc2IYu3AhTk5Yiy5J2mzEHBUuD84R5hHek0Mhps9GEuc7macvgSQucSbrfKY
	xZKFUtv0e9ZtB8Xkhp/0G8VxLDVowQ1p4Kg1dzMgeYtWxA+yqikDucA+GGeKr5O1Fy4KGeTg3kW
	5o7Dt+8V83mpNT3xNPyfmbEGVe3Zs3GnEBMUiR1lTZJRmQ08eerhNUhVKFW5388IMKH/bFdl1G1
	kpfXvNGsWs=
X-Gm-Gg: AZFdTZc3FJdlJlrXaWOjp5bmdSVm/varSQ0C2iRqevJ2fwpCT0GpgAXWYXV7Rx1aUlY
	rWm+OVGb0F6q11QO2I4POQTDYtm7JtbkDnBQWOp4+W4TWTzgZsdq5LIJGhGLvQUMGkTmGLbL4D/
	zqim+FW8dftoZkNe1wGIMR5yHic7g8rfLnaSacHneEHT0FJV2Gs2zqeJSoXIv+hMfp0sWKvJq5d
	wosGpDTtrdWE1vXUnhydu+pXrpXL1ZY++NZt+Pt1B+hk3zMvXEqH3kQz0mfXztD8YR0Ezp4RDhY
	48oSRdyN/LghrYKSSVt6ewEPu9ACVmERhOZkEnj0Lt7iptFetZCiOZ/YfyfTAuKAKV4sbTCjoxs
	uGVt9sfcULmmQEnhfu68Zj48vXIa9//jJ/Fe/i/Ut6yBm7PoeI++Vdt0mOiEO+Br+m/Ng0e16nX
	o7RJvN9A3M1YfVjJLOhNJ8tw5WJhAnOe6RnsEL05/yZns=
X-Received: by 2002:a17:90b:2684:b0:3b9:2b58:e5d7 with SMTP id 98e67ed59e1d1-3b9b6964dfbmr4280313a91.47.1797829176935;
        Sun, 20 Dec 2026 20:59:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b99fcc3ad6sm1931458a91.4.2026.12.20.20.59.36
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 20:59:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so2870996a91.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 20:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797829175; x=1798433975; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTPTknox6ZjXfRepSthSF+eq6Q1HELWliPu3ak2/Qzk=;
        b=CaVRufKhUuqNtcdt/Xa8r2lC8kY6H43fu6AECFf33dEwBZMv0PIN8gIiGulEnTa7Uv
         T4GZhAkvo/KyyLjhcWA9HzM309ebaeKpx8Oo6DDpfy2go9wpKfdKQDN9+PWC96L69Ejq
         R/3AjjS09l0QcAyrZPMpxHE0zXwmz4ZX8ghrs=
X-Forwarded-Encrypted: i=1; AL+hErFwCpP03/1oVkAWrcJLzoR5QRbe91Wn2/oOEX3RmRBMX5esi439dk9mUmGvvj26tb6MkYq9DuQ=@vger.kernel.org
X-Received: by 2002:a17:90b:4c0d:b0:3bb:8e7d:6137 with SMTP id 98e67ed59e1d1-3bb8e7d62a5mr938813a91.20.1797829174937;
        Sun, 20 Dec 2026 20:59:34 -0800 (PST)
X-Received: by 2002:a17:90b:4c0d:b0:3bb:8e7d:6137 with SMTP id
 98e67ed59e1d1-3bb8e7d62a5mr938800a91.20.1797829174476; Sun, 20 Dec 2026
 20:59:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215083039.1804054-2-pavan.chebbi@broadcom.com> <179767020141.3147.14466049034881164767@kernel.org>
In-Reply-To: <179767020141.3147.14466049034881164767@kernel.org>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Mon, 21 Dec 2026 10:29:21 +0530
X-Gm-Features: Aa3M54oE4XAwL19jN8FOmZcsQRzQX5D9UzPLfft1avNO06QZofjtNfbYUwcSxBA
Message-ID: <CALs4sv3x+K1mAVPLp85Ob2-pRVghLuEhapBAHw9rUFpFbeswVw@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] bnxt_en: Unwind queue start instead of closing
 the device
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch, 
	andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000005c730006631db912"

--0000000000005c730006631db912
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:20=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 2 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] This patch adds a new error policy: release the new queue,
>   return an error and let the core restart the saved queue.

Valid, however the restore always re-armed the provider pool. bnxt_queue_st=
op()
has copied rxr->page_pool into qmem since 2d694c27d32e.  What changes is th=
at
the restore now succeeds instead of hitting netif_close() or
napi_enable_locked().
rxq->mp_params is already cleared by then, so the driver cannot tell a prov=
ider
close from an ordinary restart. I think this belongs in the core error
path rather than
bnxt.

> - [Medium] bnxt_en: deferred reset retains zcrx page_pool past
>   io_zcrx_unmap_areas()

Will post a v3 adds bnxt_free_one_rx_ring_skbs() to the double failure
branch, so all
netmems are back in the pool before ndo_queue_start() returns, i.e. before =
the
provider unmaps.  The pool itself stays installed until the reset, which is=
 the
window the next comment covers.

> - [Medium] bnxt_en: subsequent queue restarts program INVALID_HW_RING_ID
>   into RSS tables

v3 will also break out of the bnxt_tph_update() loop on the first
failed restart, which
covers this.  Restarts from other callers before the reset runs are left to=
 the
reset, as blocking them would break memory provider close.

v3 will also add a patch ahead of this one to stop DMA when a ring free in
bnxt_queue_stop() returns -EBUSY, which is a new thing after a21be382802e.

pw-bot: cr

--0000000000005c730006631db912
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCB9EPb5
RFnc/BnZPyHbPNwSAwmNLB25NzgHbSCceumiCzAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjEwNDU5MzVaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQA004qDj3iukUgrm7lsYO2BUA0G55nCeGMpomtFeXaK
JalGBGk20IZ402xAgKsYPSMufwsLJdhHv/klSUXpLDFt+ELE7PDM4DGhsoNnu0fqN7oND1KUCakg
DKlMYaeHuxPejdDT07J5Su4K9PvztJCXg8PEmlEl19M8jLWuzT9bLvYMMXDvezwn+aVtApkiunXQ
aGH5mOEWsSNNYtN7m1R6GvsQzlSP8STT80NZD5Y6k2dY2HwlwlPKT0yVtGLpdkfTeXmckD2WETVt
LjFumsvV6wA6frvMmWPXd2t9taBduoKS3xZcT0Eyt7P2zkgsaBM6W17agU0jkdP7bjoUpzv4
--0000000000005c730006631db912--
