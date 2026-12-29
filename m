Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530021;
	b=44r/5B5FItX5rxl3esBRp2MULImxljqEtQDIO4aNp1HYhNx/koZGO2bSSG7RP2303iXG
	 z6Pbavws3TnSj4L+pGoXpayBucuwSe/g1JQBu1xFN0EadU03XhnKCxQXCT617ikSrdatj
	 ax3ragNI7w8nKF9H+IZi+ELAQw99naw5UGtBY9EMYH/oeZCornn/qVW97FF8I/e0JorTW
	 FyA3NxzRHSPQ8eP12gPZzQ3ag+L+tT4xsL2f9BxCjATovk+mxaze7unQSB5XZm6ixoVtJ
	 /VyOSk/7Xl168a+1T2YiU6TKjFMBm58/t1cLscPq3lFAToB6YRRqt9Y1gK42wGWy4CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530021;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=uzKnG0Qh6VvuFhn1EehNagS1HGFta25y5PfkpvCtxtA=;
	b=5GN9xg7jcoeGkREXZ+Sc0YceRGL0hRMnQnBWBm07XB5QMKIMVlffKkVM0tGzXHAKP8UD
	 7IwiD6yyyoz6RjsIgOFXAfAIbfX+frnbEPEMHZzfOIb41mMMKPhmuHg1VySm7G18OoWjQ
	 kvOkD4WDzD4eL7txDbjQz7QzReVyi331sPHF9MlYvctX4IWWxPw4RF0I7ZSZvv7boqsaN
	 G6aF2BSsDWgqRn00fn4Am9tqEPszLnmDVCL2kF+4GPtrsazu2+YPKDiex5dU6lSv9+JHg
	 xf2yp1VnYGPJ5rBeK1M5vaqJIGr5G+wHBmMtHX22usAVuwPNW6gh4rkw0eZ0rU+DcTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="LWKp/5qz";
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2176606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2176606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LWKp/5qz
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso2101912a91.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:40:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798530020; x=1799134820;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzKnG0Qh6VvuFhn1EehNagS1HGFta25y5PfkpvCtxtA=;
        b=x5YSEUADdYknpN2G3G1xDuqvB14eYzxMw2pvZ6SKQypII4pl9VbXBq3xYB8TNMQUwW
         EnYz6kMi0mqm6B3P2w9gOZZCf1datK5ntAleekF6w1pCtEIT9hhqHF8RJhyP9AH27OaF
         zksfKfZabfdBwSpEeS5yRjL2ohwQw8f9x1ysHI7WOtMtLdCNg+feJo45mrV3eptXlmg1
         2ti4MKXBNYWCcRE3UfAoUIZoa8mqxJJOKS9tnl0tsOOBac0+UZxEunj2kTO/F3jQcriQ
         oF/ZZ/LyA0BKJeMqKghTsbKPQ2JpM30gf8BoDmekpAdYTIi4UTnKiSM5zyQ1pHX3logh
         ck2A==
X-Forwarded-Encrypted: i=1; AL+hErGrqrgsjU6SYcAaJCmV22QExv109G0o0hkgijSI+01X/aM9s+n8Q1trYlGHIjlqeLrPKcesvoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKD/A8wirp02g6mlJj3ap9QGE1COTUoqiPI8pqeikxdszL1CD1
	io8pK8PLxC32yrMIKHhdbGuZZ7Wp1GahJATtb4WGFvRyX1wvdZoTl80xtbjv2yi0fO77XnClPUg
	hf8UaRdnCC5ZRAU2bF9b44UsaWDTRTJGrgzGVwYVFgLA9CrBPOug/PhqYeSffiQZsCj7AkoPU1n
	/jvEbMMN/t963GEvzVSeW8Qi9O/Lu+uVYHjhhCmL595zpoYqoxZytjUpYK5B9nBVYoZWwh+nazd
	EFDCsGiSiU=
X-Gm-Gg: AZFdTZd+OHH0aOi//+uHvnn3h61H2IiJm817EmNF3G4IRn1i151FdPYLEud5qcuvIde
	7VZN1/QIFPm1kc4Pi6eySG7Wjp8Ubc1bpPo2eysUccQsobTd8CLR8P7qaAHe05Fwp913bIKnf1N
	vCdwTPiEVEg2CEppMsO6Y04GY+putgHnYi3ynR9tDMCs3DHpgHG9ILQivCKZpjXrZFH7jXT2nFn
	UD2gdug/o9e/smEil5YUfudkLmXV6xbXNltoITJcYv8E01endXVcxRIDbaxnrsU3tBl4cNslA02
	+mX3G/e2ChiZFdSYHzaLqXMATGrLitf1wS+0OF7Zg8ZrGf1EL5bX7IFhTaIDGdMRRZVyTnPQlJZ
	fU9I8+Mcd9pE7fPVBLds4K38F00PtsF53RQ3mszrQyZl91zG0z+AMDeZRtTdaPjFJKQYRuTbQus
	GoP4gsUaHd70vlATxyK9IrTB9W86X3L7W9c/DW0G7oJ09n+Q==
X-Received: by 2002:a17:90b:5344:b0:3bc:97c2:463c with SMTP id 98e67ed59e1d1-3bc97c247e7mr3383917a91.36.1798530019999;
        Mon, 28 Dec 2026 23:40:19 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc7a442e6asm2273344a91.4.2026.12.28.23.40.19
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 23:40:19 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso6561860b3a.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:40:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798530018; x=1799134818; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzKnG0Qh6VvuFhn1EehNagS1HGFta25y5PfkpvCtxtA=;
        b=LWKp/5qz6alBjC2y0Pe1dggFTPjXaD+DZ34Znx4ou9t4Zda4d8GOOBuLdQIXaL+rjQ
         Duhu6EhD00x3Tuup5sZvdKdwzdqqP3F1OeOa5pCGfBsdz27kImxiAp1QSdz3mcpgVV3e
         Nu/rW+vTyG2DDeWOYvX2FNvafwJ9DUpdQ+rvI=
X-Forwarded-Encrypted: i=1; AL+hErFDaNs/KkwrmLCiCIMc9FmXh3ZmvsZ6fgrZv84QfQaJTQA3J28lXLt0QooNu0MZ+AuakubY3sg=@vger.kernel.org
X-Received: by 2002:a05:6a00:6c85:b0:8e0:cc88:c39e with SMTP id d2e1a72fcca58-8f274c64e52mr16253400b3a.10.1798530018095;
        Mon, 28 Dec 2026 23:40:18 -0800 (PST)
X-Received: by 2002:a05:6a00:6c85:b0:8e0:cc88:c39e with SMTP id
 d2e1a72fcca58-8f274c64e52mr16253382b3a.10.1798530017657; Mon, 28 Dec 2026
 23:40:17 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225054647.2304552-3-pavan.chebbi@broadcom.com> <179852427339.2435140.2087743440232502059@kernel.org>
In-Reply-To: <179852427339.2435140.2087743440232502059@kernel.org>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Tue, 29 Dec 2026 13:10:06 +0530
X-Gm-Features: Aa3M54prbHx_4m1dQPdf3x6HuuJjh17zrL_9sAuW9G7uYTfT2vAqx3vR6RU_x2A
Message-ID: <CALs4sv3J-qCYRtPh+1OZb7wk0aNjSLPyA45YEYY=0K3TAbS5yA@mail.gmail.com>
Subject: Re: [PATCH net v4 2/4] bnxt_en: Unwind queue start instead of closing
 the device
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch, 
	andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000de4af20663c0e608"

--000000000000de4af20663c0e608
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:34=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 13 potential
> issue(s) to consider.
>
> Critical: 1 =C2=B7 High: 5 =C2=B7 Medium: 4 (2) =C2=B7 Low: 3 (2)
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
> - [High] In this patch, bnxt_set_vnic_mru_p5() ignores the return value
>   of bnxt_hwrm_vnic_update() and returns 0.

As noted in the review itself, this is fixed by the next patch in the serie=
s,
"bnxt_en: Propagate MRU update errors in queue stop and start".

> - [High] After a double failure, bnxt_queue_start() re-enables NAPI with
>   in_reset =3D true and rx_next_cons =3D 0xffff so that leftover completi=
ons=E2=80=A6

This needs both the new and the saved queue to fail to start, with a TPA
backlog pending. Before this patch, a failed ring allocation in the first
start already ended in netif_close() and a NULL dereference of
bp->rx_ring when the core restarted the saved queue. As discussed in the
earlier review, hardening the window before the reset runs is a larger
piece of work, better done separately in net-next..

> - [High] Without TPH, bnxt_queue_stop() neither frees nor clears the RX
>   completion ring.

This is not specific to the rollback. Every queue restart without TPH
starts the new queue with rx_next_cons =3D 0 on a completion ring that
bnxt_queue_stop() did not clear, so a successful restart has the same
exposure. Before this patch, a failed VNIC update left the new queue
running while the core restarted the old one on top of it.

> - [High] The new unwind in bnxt_queue_start() treats bnxt_queue_stop() as
>   proof that the hardware rings are released, but bnxt_queue_stop()=E2=80=
=A6

As in the review of the DMA stop patch, this follows the close-path
handling from commit a21be382802e, which also stops DMA only on -EBUSY.

> - [Medium] bnxt_tph_update() now breaks out of the loop on any
>   netdev_rx_queue_restart() error.

A stale steering tag only affects cache placement, not correctness, while
continuing after a queue was left without rings would program it into the
VNICs. Stopping at the first failure is the safer choice here.

> - [Medium] The new saved-queue block in bnxt_queue_start() first frees
>   every buffer the saved queue held.

The freed buffers go back to the same page pool, so the refill normally
gets them back, as the review also notes. A short ring is handled the same
way as in bnxt_rx_ring_reset() and on open, which use the same helpers.

> - [Medium] bnxt_en: deferred page_pool_destroy() causes zcrx DMA use-
>   after-unmap

Same as in the earlier review. This needs both starts to fail. Destroying
the pool here would need every user of rxr->page_pool, and the reset, to
handle a queue without a pool, which is more than this fix should take on.

> - [Medium] bnxt_en: queue start error paths allow doorbell writes to
>   freed CQ rings

Same as in the earlier review. The old err_reset path also enabled NAPI
and armed the NQ before calling netif_close(), and the longer window only
follows a double failure.

> - [Low] The commit message describes the old HWRM-failure path only as
>   hitting the RTNL assertion in __dev_close_many().
> - [Low] The new comment in bnxt_queue_start() says the driver will post
>   the saved queue's buffers again from index 0.

Both updated in v5.

> Confirmed issues, not fixed yet:
> - [Critical] The rollback enabled by this patch can leave a provider-
>   backed queue live after an io_uring zcrx close.

Restarting the saved queue when the new one fails is what the queue API
expects from ndo_queue_start(), and netdev_rx_queue_reconfig() does it for
every driver. io_close_queue() ignoring the error from
netif_mp_close_rxq() and unmapping anyway is not specific to bnxt. The
core already WARNs when the close fails, and devmem checks the result
before unmapping.

> - [High] When the saved queue also fails to start, bnxt_queue_start()
>   leaves its RX ring with fw_ring_id =3D=3D INVALID_HW_RING_ID until the=
=E2=80=A6

Same as in the earlier review. This is only reachable after a
back-to-back double failure, which the core already treats as
unrecoverable

> - [Low] The new comment in bnxt_queue_mem_free() says "A failed start
>   zeroes the clone" and that the driver keeps the ring memory.

Will be fixed in v5.

--000000000000de4af20663c0e608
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCBc6/y7
lybl+P9umTjuzD6NNO23AyY6Er0g2A5sT89FHzAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjkwNzQwMThaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQCCI9JYmjRJ+kn/mmyX8czvLdcXB31Qt/Qw6q1s9dBn
Cfrgi2EFKneKVDdC2y0L5MTi44RRxwckmu4DH6JH1VBwXpprBmj7hg+tkpcHfyfTnqjakjqgeXuW
9EPp4oo/dVLcTsTVtmE8JzAk5MKxYRaDh5+TtBD628W70K+yIKrQMqGh0yFJQBxBUPHOSl6hmrc0
vPMVoxr+j8lJ8us3Pyacxr/y4Jr1bkuwjOGdQKW6MCNg/2Ek5YxPjMIqNxKKGmOzEl9+Il7Mnz4G
OHDSgGNKdwoCOOWi9Te6R25oCUxBjCo27u08wmmbXxj0hA0VN+38u8Rrjw+l6i2AUpqjBRhY
--000000000000de4af20663c0e608--
