Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530619;
	b=4T9p9i6FYPb+ACu7LHOg3nnpTrmMU84GB6nHxSr6CbABoPKMaGtIj2v9oQTDGoKBPFLV
	 K++mOjWvsyNIRup5+a41vwbWqisr66mldVA9YjucR8xLMTbtGwYQKKsrm6p0qGfwxjYq+
	 g7MvsUq/dZFBj07r1glr6z+BSH/1PdZWUu0MUHQoZepMiEVbSqPjNBHL9rprQiP7h2mct
	 2ZuBUAvAv2o2tohOp98wQXC46b7zNgSX5AIsRrOFtJlZlaaG8khJHhrFcbfXuBMXch9ip
	 j8M6t6VlQ/niTNv4Go42U6cRLSWPPCPau6HxDxigcwZJdHjwJwVK8MWxXycCgcaQAIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530619;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=GVeNoMDXnmGGaWFJOREAuuLIt2boKDTFandVqVEDem8=;
	b=UzLrvEywCG0OIYQ0H0dZkf+ggIpnqb5ncybfkC4pURsvUb7UsAdy3S26uOOA+/IIMd0+
	 ujbkWeD+6du76bPzWruWGDOOYDkjPHcRXokvi5i+mM/5JLb8S2ek75A7biik9RrQ3sY9C
	 brC6/G6oCStkBh1hAjrChC70fdORLYgGrkPDUW41tinIo856A7c9O52HpLYOVoU3OwJlQ
	 5zRvMc9JP7G6C81LYGP+l1I+cjPbNgkGDggda1gl9lDL5Wz5C2enX6MDvdgUlQSYcUjHl
	 JsPnUbBCKvyhkr6Ip6rSemarJNw3CTRr+q6JsP6pVV/eirKh367dO9tqH/u3hcZSNJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OzwcAuHh;
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7618E606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7618E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OzwcAuHh
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so2510395b3a.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:50:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798530619; x=1799135419;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GVeNoMDXnmGGaWFJOREAuuLIt2boKDTFandVqVEDem8=;
        b=xADvKt6YvBbt2W+CguhgQ0dInm0vWJd6dCGBWJ5m1p3CnU6iycTeWKYaL/amlcXApI
         ZWoBss1b9C4Ttqq2XUcKE88X8jNHYVSGgdxwF0D1d2PbHszeaJ3g6n85LqrRxtY+iguE
         trkVfVF02rwkeIHQbtQ1VWnfMc76K+Le5w0pFmiaB4SXjG01qqJ2oD7/N/8GnJO2ZDo+
         AhRDBjoySsYd41eA3OBl71+8Ma4zG4ZSrSxUgDcw4apmfPML7dxFnkyo3IQYkR+5xEYV
         6FXxITjOZPgxuXUACEdoLEnU8EwLOAxJuqSJiF2mnAJYCxy8vd8wun3VeZNW43JjGy5d
         4/AQ==
X-Forwarded-Encrypted: i=1; AL+hErEUJf4EZkcGkH6nGlWPdr9DANxLpaztEP+/t/1SCy4dZ2hHM4ouJeaPHllObaX2nSDUWp9V5OM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP1iZvOVwR24flBy4wcbE/M5S5xIKSLkrvzYokjY5dm1jQEzae
	KxDjK3freb1qNr9o1JJxM4QOWAMlNYA5ffRt7LuYcVlJ/rtT/hiO02LW4xWW9JkUZsYagDh6F2i
	89nSPvLR8mxXf/wK3I1N1IsDuHiRztwkXNZR85xUmwLpRBVwrKY51ZYCxonTziCI46z77Ibc2Iy
	5gtuiZyFjpYJACS6O14MkfPNqTHMinO2sXH39MyVnYpajo/tMXwMNRMfukIOt8sa4EUqShj4s3y
	9Ba2KEa4k0=
X-Gm-Gg: AZFdTZd9x/OENoSXTYcOUSMZYCZTR936JoU4MmUOrzL3hz48NaWxOYo8phV1j03SMr3
	RV9x6ubORcJUsUwUdhjAfTfqv1ukOf95JxRA1U1YAuGgnc97BtyePq5xFuae8g2sux1iwAs25ZC
	O/R5ErlFZ3vF7xQ2PqIf1IWgeg8Jwp66kgMHF9XCufJFUR3AMMp5Xf+vcHijWZgsqii7QKhk3hm
	TgqNAyPqYafyR3VulqGu/SlFNigSPav/chPUqVdiloc5M/EzkykOg+HQuS03Q0XhGKPwV7QFA8Y
	sJJJQpHLYd8w0uJZ6Uw+QjHKV9jRJBn42H0djK24lsPv3nmhdHVmE4MwooZgsOpcqVRsxUb8sK/
	KbvtHiw7NMnMZOUzJQeh2hQ69d9ygSvaSYqlSbJnFIinlp4t+KbVLBdM4ZU+rgRVnq7eIyPQBVN
	PetXxTevEA4nSeQYM7T5Kj07CA97XGndPibbP1r8X8yZEdMg==
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr16047539a91.19.1798530618393;
        Mon, 28 Dec 2026 23:50:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bcd0e982ccsm33584a91.3.2026.12.28.23.50.18
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 23:50:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so3796221a12.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798530617; x=1799135417; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GVeNoMDXnmGGaWFJOREAuuLIt2boKDTFandVqVEDem8=;
        b=OzwcAuHhvWfWBrOSbJkltMyNp7VwhlkWaf3rjlPd1tVO2BoFTXQwU/5eUbKt9KpX9m
         Uv8rYkRwwlvS2IjvrVS7xygDZFx3HBbYtfbOVP2RSIFvNrJqLxep48PgByqo+/X8XfyH
         GUYxxHwMic2wpRVwxON+0vASjK3YN5MhNW9JE=
X-Forwarded-Encrypted: i=1; AL+hErGKGl4FlVXxj34vM5epCRgiwiCICtAd0BPr+oNldZT1e6NR1l/0sK9HjkM3f3FKDYX8auQGvIU=@vger.kernel.org
X-Received: by 2002:a05:6a00:4481:b0:874:705d:f63e with SMTP id d2e1a72fcca58-8f274d739ddmr15849466b3a.32.1798530616809;
        Mon, 28 Dec 2026 23:50:16 -0800 (PST)
X-Received: by 2002:a05:6a00:4481:b0:874:705d:f63e with SMTP id
 d2e1a72fcca58-8f274d739ddmr15849445b3a.32.1798530616268; Mon, 28 Dec 2026
 23:50:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225054647.2304552-5-pavan.chebbi@broadcom.com> <179852427587.2435140.13976488425485962147@kernel.org>
In-Reply-To: <179852427587.2435140.13976488425485962147@kernel.org>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Tue, 29 Dec 2026 13:20:04 +0530
X-Gm-Features: Aa3M54opEkJJiV8oP71hea8-nDIBtfv041qWsA3l396tLo5DC6D-544UA0GTvZE
Message-ID: <CALs4sv2N3ydo97aqHWWHrEQuxhacB=0AdzZyowtZqmr-e2cfxA@mail.gmail.com>
Subject: Re: [PATCH net v4 4/4] bnxt_en: Restart DIM after cancelling its work
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch, 
	andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000008dc8a50663c10a73"

--0000000000008dc8a50663c10a73
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:34=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 (1) =C2=B7 High: 1 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [High] bnxt_cancel_dim() writes dim.state =3D DIM_START_MEASURE while
>   NAPI is still enabled.

This needs hwrm_req_init() to fail for HWRM_VNIC_FREE on close, so that
fw_vnic_id stays valid. bnxt_cancel_dim() has relied on the VNIC being
freed since commit 40452969a506 ("bnxt_en: Fix DIM shutdown"), and a VNIC
left active in that case has bigger problems than DIM, as it can still
steer to rings
that are being freed. Handling that is better done separately.

> - [Medium] bnxt_cancel_dim() and bnxt_queue_stop() restart DIM by
>   resetting only dim.state.

This patch fixes DIM staying frozen after a dropped work. The coalescing
values programmed on reopen differing from profile_ix predates the series,
and DIM moves on from there as the traffic changes. v5 rewords the last
paragraph of the commit message so that it no longer says the skipped
profile is applied again.

> - [Medium] In bnxt_queue_stop(), the final cancel_work_sync() and the new
>   dim.state reset are not serialized against the tail of an outstanding=
=E2=80=A6

Same as in the review of the previous patch. bnxt_poll_p5() and
bnxt_poll() ran net_dim() after napi_complete_done() long before this
series, and changing that is better done separately.

> - [Low] bnxt_en: Fixes trailer cites wrong commit fe96d717d38e

Right, 40452969a506 already covers both places. Dropped in v5.

--0000000000008dc8a50663c10a73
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCAhB7VL
N13JreISlsaEYCPtX/10fygeceUt96sGsbAjHDAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjkwNzUwMTdaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQAALRqM7t4OXE48xcfbKhYarcM+YAM+j8SEKyF9L3Oe
MLL7KQYefeSMuoHFJmoiygNO3H3J3FlgeN5btTAJhRekaAhQSTUdxw8DTd5Ys/JJe49tvV7odBCs
AZjQKsJKzWVH9Ibzqk9U5fUwyxyCSUSf32BXFwoCT7QbKm2mZJC3nQK2aU2+ywXJUnHbvlBQ6/sD
zwXmBKVzdbwvxCKUU+1JH96j4MzTNB+UnGG0frjnJJplS0fc1Kskvk6B2on1JOpqZDd8MS3Vus1k
yCuJ8Fc1EV2oLYemDYEUEQKqgN7IY+mud1JjF/j7k/b3UFJ8yUUIikmzDxJg/6BEa7jzhH+5
--0000000000008dc8a50663c10a73--
