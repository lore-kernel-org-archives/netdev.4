Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304841;
	b=XJTDiM1JwMhdXJzgwwXoLEBDgaxAAosO8v4myMrymljMFTHJ+LT7iqteXgQxPEKrTO8p
	 Kv05Hrw4yiQ4UANhUtEu6pnIo/kjHQDlArf/vk3MKh36B0fllR8LPHly4ETvJD8Z9Wi++
	 IG92FM0H6iAgoNNrMnNXS4vBEQuGbzhd5sm/0zBAOTLbevo8veUv2Z1BOxhKDhTy6rGGO
	 AsAbXyzdm0pkLpzAqvozAfgQ0Wrnd+nYjoTBM5u4J1fpBA/Kjr41/bi65DRhtLwTljBzo
	 M1Lsh+GPlfoRVaBkHdrwaKN0nXfGBdJxOm5/1YEDvT2qAJ5E+mklmA3NwLMAmR2aS4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304841;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=5WKCQcDushwtpzoRuZUX4hzh0/cmcG25q3FJEs1UoFw=;
	b=wOqV0ChcnkvIQE8ERkwfFg19CvtsbxvzHr9u6DTrohMeEJ4jV5aoL0ecxWtsU0q/a3EZ
	 A7vwd29YH7gf4uFs3yuz16yQKYnrsJn6ApWmmdDAVwgbndHrcZOYfcrY2Dqz383bxBDuF
	 CD5gm34CFNC3iSgH1qrzqei6G+SnYjlI2hVw9KE1H5ev/bAZD9+LjsZtFtICybJ+dFvBE
	 Ttj1Ob6PKc+YZYBhJWr2SRgJKG7BBPT+JAHvMZ+OL2s3vL1PRmKaBpcxQ/kWuGUM0p0CB
	 RaHG9ySoTu9cOOCto3nE+0vh+7K/WPxXiJwtbnVGu83ILeAPlA8BYZqa47frnQlKGew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Lh+Go0zC;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 417E9606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 13:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 417E9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Lh+Go0zC
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so5429558a91.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 05:34:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304840; x=1796909640;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5WKCQcDushwtpzoRuZUX4hzh0/cmcG25q3FJEs1UoFw=;
        b=mdslYtbFdzXjbQfyCqSPs2KAUZJg0R56vYs1WA6xFkBZVZdiAiPN2RA6XJrGeXU8up
         yw3G7Np/enbg8SkoUeqAeOy3ZlBE/1qXNFkVQsUQove+OUNgPYHs3h5h64NSbqEO7Mjr
         1WBZgfPFVjM0DI9H7CHKDeklIl1VrhPSsmJ/Qu6BlcTyPCKssyvrVTzTR96BQNeP07q7
         tMsxtFu7TdN51FvbQ1b2T9ktcqo4fUXbUtooVyDZAnOku2BsJ0Fqmij5MVEQncvHln79
         lQ7HE9gQg7QVqe8IoyftmGQoq5Ui+j/70wzIZDHs97s1BAOCBWPS9PM8JOilGHt0VLgd
         Th+Q==
X-Forwarded-Encrypted: i=1; AL+hErE5jU9iHRCwQBN8IhT9rM1PETic29vFjyk8nSbE/CgG3qiA/O3EMXjrXqH6sm1dqb1lHx3gXaY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Rv/uNf57zxW8xS9UD9MOVwscorYmCvSkdRK5aIZ4Hq0mWafVp
	rAHdADnz05epYY9+P5syAJ+eTNOzhN7nr9bJCZ+Ol22gYpBBVFT+sV9vdOG1NqpixF4+6z3HNkx
	w+Yrsgc+xXzwjdg5KkK4nXnL5c+DJ8OTxLgHvs3DD78Rio3N8eOaE3Zyp9LUzmij7Ms/qyKiXQv
	mKnsuoqhrc3smri7mUoLmEyPB9AbZcaYPMTg6dq/VuZ0aWcH+UWAlaAipjupkyrZ09KL1dSZdsn
	Wi/9HjCB/M=
X-Gm-Gg: AZFdTZe1N6y9EkFfemUPk4zLyp3XuWKxm39SXmNsTKMKgnpNlGuTGmHcm4CyR5BRziS
	d/eaqBvdoY7GTu/fe0Wmq6E9Mi8sIENuFI9LefTWL+AUhx5NZsN1hdpn+dgx8Um3gZ7ozib9qOy
	nsVvlrqETasW9mhmrSfN3sZ49abGr24wHvxRLt/iZ+ij7jhAKjImvpLSCFLI7EdIYYxEQ5nyOEt
	6kcZ4tNjSXlYTPOMku8IzDsmiZumSdTALw+SLRBa5hMjQ0PJUuJiOLz/TYwubfUTXVWykPl5NzB
	aHjCoWifqZBXFDqqwT97F3i2r3zXDjj9znVoLVB6x1e/EYtGFqAoQAogqtcDxqKUViAFFxMUGT/
	Emn8RuZ5PcPXgYpXCEVm39Ixe5njnVhnY/cnh3m1RcDHpycIDg4GrxPEb9GY9QU/fnPKyXePrYv
	EBN9g0SdAUFgX8w5jOrAU+Z7jGJ+5qpGcIBCKgqw==
X-Received: by 2002:a17:90a:da87:b0:3b0:9a2e:b494 with SMTP id 98e67ed59e1d1-3b41c95b089mr41325565a91.54.1796304840051;
        Thu, 03 Dec 2026 05:34:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bb9b71sm1802721a91.5.2026.12.03.05.33.59
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:34:00 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b5d8de9619so13675794b3a.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 05:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796304838; x=1796909638; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WKCQcDushwtpzoRuZUX4hzh0/cmcG25q3FJEs1UoFw=;
        b=Lh+Go0zCG5xC2+HHmrKXKZFFsn8IWSV1bBZE+/+rqpsUIjzXXA3UwTTdq0+dTAhhmU
         h2Z677oFWV9IMdA+d98VcQ4AgEklqeGgPMsD7Wu2k/TlkeH/LpLQ66mgESEqD2Kbf6VD
         RpHcqxHOxNhhB43PhV8DYKdOKoazYgxTBLT8s=
X-Forwarded-Encrypted: i=1; AL+hErFA7O1Y7BW1VY7S8F1F/Yknf943QKJmu5Qh8XXCZ3BKButYmIxFpMDsan/fDjhf5tIuq+TvTls=@vger.kernel.org
X-Received: by 2002:a05:6300:68c7:10b0:405:9fb7:c3fb with SMTP id adf61e73a8af0-4059fb7c50dmr23966445637.38.1796304838551;
        Thu, 03 Dec 2026 05:33:58 -0800 (PST)
X-Received: by 2002:a05:6300:68c7:10b0:405:9fb7:c3fb with SMTP id
 adf61e73a8af0-4059fb7c50dmr23966415637.38.1796304838056; Thu, 03 Dec 2026
 05:33:58 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203112343.3524699-1-bjorn@kernel.org>
In-Reply-To: <20261203112343.3524699-1-bjorn@kernel.org>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Thu, 3 Dec 2026 19:03:46 +0530
X-Gm-Features: Aa3M54q-vRydphLOQClruaQjsOqb0byQSyZxwOwoLrG-raTMl0RO3eE9UafQ_3g
Message-ID: <CALs4sv09S0dhuBKYbheXMmgiF3xV7n_QZ_ayztt8EGTGpyEWuw@mail.gmail.com>
Subject: Re: [PATCH net] bnxt_en: Acknowledge the NQ before completing NAPI
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Michael Chan <michael.chan@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000d465000661bacff4"

--000000000000d465000661bacff4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:53=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> On P5 and newer chips, NAPI tells the device how far it read the NQ
> with a doorbell. Currently, a poll that finds the NQ empty does so
> only with the IRQ re-arm, after napi_complete_done() returns true. It
> returns false while busy polling or deferring IRQs, so a NAPI that
> completes without re-arming never frees the notifications it reads.
> Once the NQ is full, the device stops notifying of RX and TX
> completions. TX times out, the reset fails to free and allocate rings,
> and the device stays down.
>
> Acknowledge what was read before completing NAPI, while the poll still
> owns it. In IRQ mode the re-arm follows with the same index.
>
> Found from the console logs of a BCM57504 in real use. Normal traffic
> with deferred IRQs, e.g napi_defer_hard_irqs 100, gro_flush_timeout
> 200000, lost the device in 19 seconds at 0.1 Mpps of 1500B UDP to one
> queue. Also seen on the WIP AF_XDP series running preferred busy
> polling. Both pass with this patch.
>
> Fixes: 0fcec9854ab4 ("bnxt_en: Add new NAPI poll function for 57500 chips=
.")
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
>  drivers/net/ethernet/broadcom/bnxt/bnxt.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethe=
rnet/broadcom/bnxt/bnxt.c
> index 85ce4b2e297e..9f8ceca047f7 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -3419,7 +3419,14 @@ static int bnxt_poll_p5(struct napi_struct *napi, =
int budget)
>
>                         __bnxt_poll_cqs_done(bp, bnapi, DBR_TYPE_CQ_ARMAL=
L,
>                                              budget);
> -                       cpr->cp_raw_cons =3D raw_cons;
> +                       /* Busy polling and deferred IRQs keep the NQ dis=
armed.
> +                        * Free what was read while the NAPI is still our=
s, or
> +                        * the NQ fills up and the device stops notifying=
.
> +                        */
> +                       if (raw_cons !=3D cpr->cp_raw_cons) {
> +                               cpr->cp_raw_cons =3D raw_cons;
> +                               BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
> +                       }
>                         if (napi_complete_done(napi, work_done))
>                                 BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
>                                                   cpr->cp_raw_cons);
>
> base-commit: 7c13d5d5afb4ba2e8634fe5aa0a9f2bca235cb4b
> --
> 2.53.1
>

LGTM, thanks
Reviewed-by: Pavan Chebbi <pavan.chebbi@broadcom.com>

--000000000000d465000661bacff4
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCB2tIS/
9dgAEUgdgiLgG1vSALoZiXw0tYcTKmcsU92/MzAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMDMxMzMzNThaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQCI9wbj74QjOy0/TS0uDxUajs4eqJ2tfwob35LqHrLX
eUN2jbx6m4jdIhDpb4BxTmKdT+h11NBZvSGt68PcxlQuDrE4lh2uarYhY4anWmbjLV41mU4eRVPH
QMXPp6qGukLoXs8QqJ80CjLxWW0Yz3qgHYMlIr6a1v3lJb8OTIHJiJ3gvaf4sZhig+Obebqrnd16
Dc4PJF39fd7EnRzTEWd09cQch6a2FBuu/q5C5PFpGZ3A4X8be6V+zXlt3jrj4b95UQKjBcXB3+w4
cpTCv5aNGQfSK294r/MoMQk+MuPYqR8pUlUFAw7Azloq8th8h9tQH+Box7CKr1/S5ySkbunF
--000000000000d465000661bacff4--
