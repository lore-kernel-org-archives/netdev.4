Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469047;
	b=UYoB7NaGhAwizdbtOpF/8/a2tCVEj0mCLl3NaZNQheOn5QWLv3ghBxXaj8sEVdD9kHgW
	 wK7o1SyoTjaSy30eaW2AmfcLj2imJySslCzWh9WoYK84m0Py/cevXVLanHnx2DvgjBz8F
	 EX+iv+OVosJTCN2hrx45LpLn00IuYifNPTgii8Rsq7dxwpGLMcjfH74IoG16hkMykV1I4
	 d5MYXUy21XBymxfan9Usql4SKuKLEfV7A5+ji6tsaPoLb9DK1pTnqljjZZABYBOKnFWWy
	 x5DU2guPCLRr8L/3qzEo6PApDSyr679dKGvfjVUequJM7Vj/4xkP7y5X1okurLghmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469047;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=unLyrImVFSd3LdkIIHMSsuKtezcgcBB37GPn94CusB4=;
	b=Om+iZvNioNAvA9RuQKKeBWckdL/BpubAcV+h6K6Q8PF+THDx2CjnLVvHYePUqcACFBkP
	 Yjujdk16B/A6Wqd3UYUwNdsAzrra1X0q2iayNp0f9rFPZZghOeuIJnJUBHAhIJLER/IFb
	 OV0K/1N9rHibxgLk0rdwDNXn4cPvagd/nWLwPBFL1rGy2lugGpn8/xDzsWI8stFUBaMMz
	 E/SyEQM2PnBGjYLEeqGzf+BjkO1rhDVeFhmuq3ld5RS46evaMPK1OAfFggW5TIco7ZHLB
	 7Tf3S2RaG/mf9P/OkekF1FnxKpb6T6UxRgl50etJDhWDMQ/MWA+r2l2AXtoAyVJWdAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="hdGs/x2Z";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1675C606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1675C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hdGs/x2Z
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso3389105a91.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:44:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469046; x=1799073846;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=unLyrImVFSd3LdkIIHMSsuKtezcgcBB37GPn94CusB4=;
        b=ufbrYRRSbJgzSTKxtYRObGnaDWTAAsTIKjxpe2vtKcNJAoVTZITBDC3FXpDiVhxC/e
         TDG8p5XsqyIw5VMUPlXAFwhxZwXpsGqSBqITSfhpaPPULa5N5CLFjR+wL1o/dQiQTBLZ
         KwNlAKZg9BAvpn1uZoRHr6kDbaDcO33bzYA07xIS/yUtMSMgyL5UUe0xBDQErpB6zFZG
         4w2ETOFaN8ZW6+0rbc8ZACZfRmZvLzYLwJKpZUE7L1NFoT1xPU4LemeVQzBxLHjRzcIK
         +o5JXU2reXCRaI2HKFKKOhKw+L4f14ah8w6WUG5eXsoSrL+XG4kNkFdqHp/yHMhad7iu
         PI7Q==
X-Forwarded-Encrypted: i=1; AL+hErEwFMD8cvhT5eDpqUW7SD5tYU//JgfGNAhKThUFYaAFrdHLqlB3W2Ll3UMHI3NgVhffhPFU690=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDUC3UTk313czYVNVPEp9gO97xXATQSx2px8JRvD2j10qqWv4M
	8o9seVuD6p3UUFtxWaQYDR+imaoVGYXDKwSnI+/tsOWuUEkLvD+9FIDqJp1A4gr/GeGh8AwmjlX
	a6l91EY9CHGM30CqjyCSlszkJsLFb9nYLYaNCko2CV89OiUqzRG3htm4QqUp1z3G97dCY4bdWrc
	n9mVQRZlWMWREywkGAe+NYJa54QRwKfv79qtIsWi6sJEYtvUndKvYDx0+nBShPQkJ0b4sBuE9hV
	/MTpY/rkdk=
X-Gm-Gg: AZFdTZcay7DYx60bfSGIsujp415QvIAAG7z6f4xa7FHl64WDFdrZ/LQgNyUL8UUqIAt
	4c45lUBSdic703b9TXar0OPn6n1vQmOUQvDuXFtS14qfXVnuSqADU9W7nUdf7lBzfR4r5pzI1Wm
	je+5DEzRceljl/qlvSlB/trboRdG0ZM6KMNogmRQkrhPO90VivDsZDpDAZy2+Iq9Mjo0MHbb3zG
	4vv4AUPAUlCJajFIFAQc7TKMP/C6G3vdRAfcFFkgPvBCNiEdmaqPWJ0D3nqJBa9LjhEXW/NaLGd
	MMIbYWQJNpb19PjbbV59v/i5Y/Ujmk+/CBZSLrmtLIOBZlJw3Hf+bVE0S4yyxe0ortO+EzL3dlA
	oR1sHVpmdvdMFYUWGOqg1eGNf/7GQUqy8bXpjImzfKAfJUJvyKLw932BMgY7dXQnLu/4pipiIKt
	wLi+HLZv6Zg/mxmaupfGPCQqgIcijyl1IAgu0iiLT+b/qCUQ==
X-Received: by 2002:a17:90b:5590:b0:3bb:761f:5051 with SMTP id 98e67ed59e1d1-3bbbaeb7afdmr17601738a91.4.1798469046088;
        Mon, 28 Dec 2026 06:44:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c9340f6bsm18742166a91.3.2026.12.28.06.44.05
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:44:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so1797508a91.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798469044; x=1799073844; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=unLyrImVFSd3LdkIIHMSsuKtezcgcBB37GPn94CusB4=;
        b=hdGs/x2ZrLsTpQ8oIeSvNXjJc4Qpq0OTCscwqIOoPOfP8AHpscufPsjvvd5PRt2L3Q
         KTvhnYfLRp4Z3xXjryD+58BDJ/qQMEar+0yNExqc9Stxl4vaf7Gz04IG5AS4gojGI6yt
         GIF9NlvY5Xu40yyiV4cFLFUqVb4r6SfV3Y3mE=
X-Forwarded-Encrypted: i=1; AL+hErHciKniezeH7QiaCZw+8WwpZw8F2Gpb1r9AhZdayrJh2EaQrW92IM11Kfn/CXR+pgqoLn0TVDk=@vger.kernel.org
X-Received: by 2002:a17:90b:3c83:b0:3bb:ac94:3435 with SMTP id 98e67ed59e1d1-3bbbb4404d1mr15902807a91.15.1798469044553;
        Mon, 28 Dec 2026 06:44:04 -0800 (PST)
X-Received: by 2002:a17:90b:3c83:b0:3bb:ac94:3435 with SMTP id
 98e67ed59e1d1-3bbbb4404d1mr15902794a91.15.1798469044112; Mon, 28 Dec 2026
 06:44:04 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-perf-bnxt-hoist-synchronize-net-v1-1-e432500e5f73@gmail.com>
In-Reply-To: <20261227-perf-bnxt-hoist-synchronize-net-v1-1-e432500e5f73@gmail.com>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Mon, 28 Dec 2026 20:13:52 +0530
X-Gm-Features: Aa3M54rjR9P37004c2wPSguKxxeQ2uiBFXTb1LnHTqGWpZxLslazdfA1Kn1uFyI
Message-ID: <CALs4sv2Rpd3QLsGAAb3LBAHKmVWPnBGA26eADFdS9q4v80TdXA@mail.gmail.com>
Subject: Re: [PATCH net-next] bnxt_en: Hoist synchronize_net() out of Tx ring
 loops in bnxt_tx_queue_stop/start()
To: proshkapro25@gmail.com
Cc: Michael Chan <michael.chan@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000008fc20f0663b2b4fe"

--0000000000008fc20f0663b2b4fe
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 8:44=E2=80=AFPM Egor Demkin via B4 Relay
<devnull+proshkapro25.gmail.com@kernel.org> wrote:
>
> From: Egor Demkin <proshkapro25@gmail.com>
>
> Both bnxt_tx_queue_stop() and bnxt_tx_queue_start() iterate over all Tx
> rings associated with a NAPI via `bnxt_for_each_napi_tx()` and call
> synchronize_net() on every iteration after updating `txr->dev_state`.
>
> When multiple Tx rings share a NAPI (e.g. multiple traffic classes /
> CoS queues), this triggers up to BNXT_MAX_TXR_PER_NAPI sequential RCU
> grace periods per stop and per start instead of one.
>
> Follow the same pattern already used in bnxt_tx_disable() and
> bnxt_tx_enable(): update `txr->dev_state` for all Tx rings on the NAPI
> first, wait for a single synchronize_net() grace period when at least
> one Tx ring is present, and then stop/free or start the queues.
>
> Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
> Signed-off-by: Egor Demkin <proshkapro25@gmail.com>
> ---
> Testing & Tooling Disclosure (Documentation/process/generated-content.rst=
):
> - Detected via a Python static scan for synchronize_net() calls inside
>   loops, followed by AI-assisted code review and patch drafting
>   (Gemini), against commit a79543c10b20.
> - Compile-tested on x86_64 with `make W=3D1 drivers/net/ethernet/broadcom=
/bnxt/bnxt.o`
>   (0 new warnings) and checked with `scripts/checkpatch.pl --strict` (0 i=
ssues).
> - Not runtime-tested on bnxt hardware.
> ---
>  drivers/net/ethernet/broadcom/bnxt/bnxt.c | 53 ++++++++++++++++++-------=
------
>  1 file changed, 31 insertions(+), 22 deletions(-)
>

The patch LGTM but net-next is closed right now. Not sure you wanted
to send to net. But it does look like net-next material to me.
If resending when the next opens, you may want to drop the Fixes..
Thanks

--0000000000008fc20f0663b2b4fe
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCDq/z6b
X2WKB7JjstU4a4EA/yE+cLf9SgX1vHf2Yh5XyzAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjgxNDQ0MDRaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQAy3boYLz1+zy8dZbs5fkSTpVPNPr5Tm3mh7iFHV/Ba
87g3A7LYZNTs4f6reeN+rVeOhtlpTjsKXL0Jby3W0k8/3o3TtV5iof2WDsJS7JInVvFtT9tJXu8c
Y35eqVgIyI/DizC2UyxoDVTQlKIk2iJLyP1ImTyTbseWZre/xkkAsHTDgmgOpvUU6cw57f7iaoJH
qLedNp+kMr6k01eLvL6wQz0K+jM2cwrZCj/QqsubQ2vvhzkPAgKSuuvVfA4endC8+YRYsj/Dz7ad
HNDWQS1PKBxcfmaPMvie6CRlbn0iiljjYukC6b6wGzD2IVfrArK430RNJFMFEodAGA+JCRZu
--0000000000008fc20f0663b2b4fe--
