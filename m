Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798903055;
	b=DfnGB06RkhxrlD90JPMqvEtvc8TLBBkThmSyh7PnmkCgZIdUO5xUf8c0OY1FxFhGVcY+
	 YQc4duVQuJsXnQijk3Gtt4jF7Y9gNj5fccsNKPq9FRIU+9iJnAldeOUghbBEJIYOPnlro
	 U84WBgqDo627mZAPbOxJx75uD6LlK80vnQjrWTPde7JaL9xEINXlunKupwFwQrVH/pllO
	 ImkrzDf5a97fLowQM6Mo9m2xsDXH+7Bx6Xb2MADe1y7Wp2u4uM9fe7rfb/cHYVTPS8BJU
	 5vyWbhxrxoxIV9ldejwr+9YdB/WaSRK9tPuyoW9B1A7sBg9PIhdf8PVsXcBN3+OGtag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903055;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=5cymdxhZO6GLdq1CvDuYi6CVbJi+c5XPRl5o+Cr7ZQM=;
	b=SBTXXssL7NCN7C7dv1wo5uLw8dAMXQZxZ+9v+nbNN8/6wwjWb6f9vYNGvOhWjOi4ZEgC
	 LolFHR94g9tI3QSI7Lmemawi5Dwg/XocXQphEncVIfXyyINbvviCbsbWq7BKofx+ihL3z
	 nt298qLlu5FokyzV7GOv12+ixXk29JeLiL3JEJfEUsVq/C9KYExxcudUC5s9ni2LyABlk
	 vrnKSI6tTBXbIzYi5BfoecaoQTHsoriQBzji/HWB4V+8pqYdupY+Np4/HQXk/yiMomsrg
	 PQ76meTTpbXokhRCg2id+3jbdqpulGwDwrDNLdE7JXmZcYP7MrS6iMh/d7/zN89NosA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="PY4Pmrw/";
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418FC606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 15:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 418FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PY4Pmrw/
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so4351469a91.2
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 07:17:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798903054; x=1799507854;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5cymdxhZO6GLdq1CvDuYi6CVbJi+c5XPRl5o+Cr7ZQM=;
        b=i3xdHTSohNC40iFJcP2RoYu9oR9QKBz75x3SBa5EbQVAciHPV1BfHeDmjaewtihSO2
         43bUyij/nyepelMtisuOQ5KL6gjELhmHTcM3VAY/MFTQ4t3+0xQ8zet5xq2tzIfz8pym
         yyWEG1KmXb/B3WUNxKgH8Ngv1fJodi2/DQbaS4IguGR7IvgVHXEaDqHKlJnREdIgBpdL
         grqk4rCRmAg3FnOb55W/5ZRBRXgtGw2lvR12/cYuKHibGnqEYIyPyOzNaVXQRvOLXlrs
         5AwohJrxmkwi/zvxH1Xzh0FjIa76/thdfla19GLyqWIEeo60mJu/3W6zlHqul8E4Za8+
         dFFg==
X-Forwarded-Encrypted: i=1; AL+hErHaZB+zNsqqCfKEHSV/JEI1n/RS49TZryKYG90FaTeQr91u3rgy+7h3kTjA+7tmwQ/LQ+cPHmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvcXW/XXJc4XX9Tn00UK40TqNi6t6iECOXcE1rypcCvAp44z2l
	m9TrlUBZi8u6St8ncLLwBzEwLDi0+asfcrvhN9Gf2ZiIgxbiSmZkZHCtYOZbz2DGcwrp4/iRZHu
	YPeucFvJKQTvx7Dv+CQLf5l6oyBwrdiD9Hezt8NlX8JzS2h+k87p+aMqJust59wmISD4IGvGOnN
	nKDZqSjSuv7xj0UdL/YYGvRL1np6X4v1BpxS/cWESfcwhnK3ZMSDl01KByh19E/rrj/bDbecI50
	xLE1Hdgr/2ATQ==
X-Gm-Gg: AZFdTZfd7hE+rX01PSwE3zkcXb1RkYokIxVw1ChPLY643LhMI1PmnN8OPI23LOul3uY
	WLYWVzVVfRG+tV3qAIraucbEMO5zsppH9iO0jWf8b9pVsVi4WtsEiNQvz6H709H35Hd24eY0k5V
	gE7iYqPNqkgC+0biO2uVEdynfTYyYWi8itnPyaPXScMjPVbSnBEma7OdEQLjM53NtDECnL7qziw
	SA3R6n+FQKChSIOptiZvqEMOhadBwCvkm3SvIac7J9RD0oix6730Gwy7ikql+pmAPZgYnUBj3ye
	lpxAp2cCgxlGlnbth/eCaa6B6jkObX4GdniAylSKAeIB9DENavOy1sjcFINkrJrT30PZj3byBSZ
	9NX9HXe5vuFLCiDNObbPOdxxbVojqF1y1JBwSwyHhV8n4Uuxb2U0TIEByQnjDLX4DuheEHbpqqX
	pEW2BACgPW18HuXU5/kXSPDvHOKrYcCVtOBA0wJDDM2UjAtA==
X-Received: by 2002:a17:90b:39a7:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3bbbb7c8e04mr28280741a91.41.1798903054215;
        Sat, 02 Jan 2027 07:17:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-90.dlp.protect.broadcom.com. [144.49.247.90])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbed7689f8sm22905354a91.2.2027.01.02.07.17.33
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 02 Jan 2027 07:17:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so8511891a91.0
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 07:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798903053; x=1799507853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5cymdxhZO6GLdq1CvDuYi6CVbJi+c5XPRl5o+Cr7ZQM=;
        b=PY4Pmrw/w30/0pF1Xbm2ldeUc1hG9y9HyBxGWwP2BI7OFtt/0lFm9FCoMAqNQT9wdw
         +d6NBqf3/+MXS3Mi5PW4/f6CgcAqB5+q7eTcKkojvCPpTPVZ1NEChBPq+VpsZqu2IPxE
         6/7NhrAhN5hCWvqG5ZsuXqxFs9f3SfkengxJw=
X-Forwarded-Encrypted: i=1; AL+hErFyE7rHZ5yyM0pfNmspzHPP+o7OJEmHF54wTBHS2IYgh5xIik5Jh82hHUb/2jCQXYkxDHNp7EY=@vger.kernel.org
X-Received: by 2002:a17:90b:17c5:b0:3bb:f479:e25e with SMTP id 98e67ed59e1d1-3bbf479e3camr23508634a91.4.1798903052332;
        Sat, 02 Jan 2027 07:17:32 -0800 (PST)
X-Received: by 2002:a17:90b:17c5:b0:3bb:f479:e25e with SMTP id
 98e67ed59e1d1-3bbf479e3camr23508620a91.4.1798903051736; Sat, 02 Jan 2027
 07:17:31 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229095315.2367916-2-pavan.chebbi@broadcom.com> <179879721821.2435140.4491006190208080732@kernel.org>
In-Reply-To: <179879721821.2435140.4491006190208080732@kernel.org>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Sat, 2 Jan 2027 20:47:19 +0530
X-Gm-Features: Aa3M54oxJ9ZURMSnk_PggE_ZjSxbZ_SQ9cO9bhJEDlPty3AGriA-SLDaNmh4sOc
Message-ID: <CALs4sv1Cko-p-muNKToE5XZooKb1i2Rwf1rzEhMryRGKVStrAg@mail.gmail.com>
Subject: Re: [PATCH net v5 1/4] bnxt_en: Unwind queue start instead of closing
 the device
To: netdev-bot+sashiko@kernel.org
Cc: Michael Chan <michael.chan@broadcom.com>, Jakub Kicinski <kuba@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Andrew Gospodarek <andrew.gospodarek@broadcom.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Linux Netdev List <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000075eb98066417c1a4"

--00000000000075eb98066417c1a4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 3:23=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 10 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 6 =C2=B7 Medium: 4 (3) =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).

Most of the findings below are again in the error and unwind handling
around queue restart. As noted in my v4 reply, reset handling in the
driver, firmware reset included, is not fully synchronized with many of
its other error and unwind paths, and this area will keep producing
findings like these. These cases are rare, though possible in theory.
I'd rather look at how to fix them together in net-next than grow this
series further.

>
> New issues:
> - [High] bnxt_queue_stop(), which the new unwind in bnxt_queue_start()
>   relies on, discards the results of bnxt_hwrm_rx_ring_free() and=E2=80=
=A6

As noted in the review itself, this is fixed by the next patch in the
series, "bnxt_en: Stop DMA if a ring free times out in queue stop". v5
puts this patch first after the v4 review, as the other order reached
the old netif_close() path with DMA stopped. At this commit, a ring free
timeout in queue stop is ignored just as it was before the series.

> - [Medium] The failed-saved-queue branch of bnxt_queue_start() sets
>   in_reset and rx_next_cons =3D 0xffff so that NAPI will 'discard any=E2=
=80=A6

This is the same state bnxt_sched_reset_rxr() sets on any RX completion
mismatch, so the missing CMP_TYPE_RX_L2_V3_CMP case in bnxt_discard_rx()
applies equally to that path. It predates the series and can be fixed
separately. Here it is only reached after a double failure.

>
> Confirmed issues, not fixed yet:
> - [High] bnxt_set_vnic_mru_p5() ignores the return value of
>   bnxt_hwrm_vnic_update() and returns 0, so the new unwind in=E2=80=A6

As noted in the review itself, this is fixed later in the series by
"bnxt_en: Propagate MRU update errors in queue stop and start". That
patch cannot come first, as it uses the unwind added here when an MRU
update fails in queue start. At this commit, a failed update goes
unnoticed as it did before the series.

>
> Disputed issues:
> - [High] When the saved queue also fails to start, bnxt_queue_start()
>   leaves that queue with fw_ring_id =3D=3D INVALID_HW_RING_ID on an open=
=E2=80=A6

Same as in the earlier reviews. This is only reachable after a
back-to-back double failure, which the core already treats as
unrecoverable, and hardening the window before the reset runs is better
done separately in net-next.

> - [High] If the replacement queue fails to start while an io_uring zcrx
>   provider is being closed, the core restarts the saved queue, whose=E2=
=80=A6

Same as in the earlier review. Restarting the saved queue when the new
one fails is what the queue API expects from ndo_queue_start(), and
netdev_rx_queue_reconfig() does it for every driver. io_close_queue()
ignoring the error from netif_mp_close_rxq() and unmapping anyway is not
specific to bnxt. The core already WARNs when the close fails, and
devmem checks the result before unmapping.

> - [High] When the new queue fails and the saved queue is restarted,
>   bnxt_queue_start() refills the ring and resets rx_next_cons to 0, but=
=E2=80=A6

Same as in the earlier review. This is not specific to the rollback.
Every queue restart without TPH starts the new queue with
rx_next_cons =3D 0 on a completion ring that bnxt_queue_stop() did not
clear, so a successful restart has the same exposure.

> - [High] The new recovery paths in bnxt_queue_start() re-enable NAPI with
>   leftover TPA completions and a stale tpa_info->agg_count.

Same as in the earlier review. After a double failure, this needs a TPA
backlog pending, and before this patch a failed ring allocation in the
first start already ended in netif_close() and a NULL dereference of
bp->rx_ring. For the saved queue restart, agg_count can only grow from
leftover completions, the same exposure every restart without TPH has,
as above.

> - [Medium] bnxt_tph_update() now breaks out of its loop on any
>   netdev_rx_queue_restart() error.

Same as in the earlier review. A stale steering tag only affects cache
placement, not correctness, while continuing after a queue was left
without rings would program it into the VNICs. The failure is logged,
and the next affinity change retries from the first queue.

> - [Medium] In TPH mode, bnxt_queue_stop() frees the queue's RX completion
>   ring and, with shared rings, its TX completion rings.

Same as in the earlier review. The old err_reset path also enabled NAPI
and armed the NQ before calling netif_close(), and the longer window
only follows a double failure.

> - [Medium] bnxt_en: deferred page_pool_destroy() leaves unmapped zcrx
>   pool active

Same as in the earlier review. This needs both starts to fail.
Destroying the pool here would need every user of rxr->page_pool, and
the reset, to handle a queue without a pool, which is more than this fix
should take on.

>
> Pre-existing issues:
> - [Medium] This problem wasn't introduced by this patch, but
>   bnxt_queue_stop() cancels the DIM work before NAPI is disabled and=E2=
=80=A6

As noted in the review itself, both parts are fixed later in the series.

> - [Medium] This problem wasn't introduced by this patch, but
>   bnxt_queue_mem_alloc() shallow-copies the live RX ring into the clone=
=E2=80=A6

This predates the series and is not changed by it. It can be fixed
separately.

> - [Medium] This problem wasn't introduced by this patch, but
>   bnxt_tph_update() programs the new steering tag with=E2=80=A6

This predates the series. The patch only changes the continue to a
break, which leaves irq->tag as before.

--00000000000075eb98066417c1a4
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCCWCK0/
7JqhO5K4MAt5YOkNc/htENA/Tt28kzdeLYpvnjAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNzAxMDIxNTE3MzNaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBM9xn7cO2GsyLEVzUaOpvj2WjLN/L5preNWSZDJj5O
om+7ffQ+jsn2bSVwMQkYAVh+g+aZjNjNQmGdZsapJ+FETDG8uY+t6gEl1KFLfBPnL89Y37/O6Gsl
v2C0WsHAW+A1MbLVTSpKj83M4jWDD2IGdUjXJiafwCD72NNNfA3d+b7GCFVhYyJOdst77k0CXTlV
y/v5AzIzy07+nttUFe93U8s82cDDRTciW1CdB0liNTQnyZiyF39mWIM2KOsCk6F2ElLlOzxbEkXY
y2xNiF3ezEyyxSIg3aIWeAsLcXHIO7OIihh/Ie54SjyqtLO/dreuofMkyTuFJt7z3UZmsL7q
--00000000000075eb98066417c1a4--
