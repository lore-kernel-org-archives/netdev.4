Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088167;
	b=vCpjzLE6PoFgs0h2NMtpHcPupJdZesyrdo9iq9xbIjP2vuWSJ6cWZNIEIwiG98um+eMv
	 DUnjjfhpnxUkwScHml5Mh5anNTpdB1oPyFmTAYWRRKiwyByT+mP8uPfnwtyl3ZNEaseQB
	 gOi2xb4w3kbF37+9WBVUHDf/Vn2Bx1uE2VJry8iwgLdEs04D6vaORYroTp7bbJVCYZdOt
	 xh3w/D1oCQIL9UT+RnPMKyxBuNkyZXIvYMDC0Vn9X050mvUDFlEMFuroy6Gy2Sl6fhUTD
	 cAvhYGuxsA8ZRp4vqyCu9lDb6/lRVVOQBEbp0W84aiWRilY2KqNjI+FJ1CSQgfi/GGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088167;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:X-DetectorID-Processed:
	 Content-Type;
	bh=A8Chj0TrcXo3kP9azIMicJqTSf0Lm4K+qb+4uLdLN6g=;
	b=Q6+7BQqKD+lI294PijDEXzi40eFGb0m0zz6EjymN6Jkx2e5Zex5S6gjfGVB64qGiXz4e
	 Xv4kbjLrg/abWywkAGESj/EG6au1wa6uEoTyf61IWT9nz/jy6vVGA+ncMNtJgZZnPIH3d
	 SoQ9aKJWjtBpC5dyRNU4fVvv4lq+zEKCP0NFaJQzaQbsRstIn5qk4VF/VlxggyU7VF+P/
	 ZgGC/q/hJzzlw/ggBzpRX6WF/lbjwymiWnRTWFG7AV6q78yjYvH4GDtoPF8XkNXyyQ0ZB
	 +Y3PN1KDjrkIfihCURoRerVQKLTh+ZWvK2tAHlLUe+WVbXwkmAmxUeCDKIUfcGhIiXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Xax8MZ0n;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D06D606A334
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 04:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D06D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Xax8MZ0n
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso1549969a91.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 20:56:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798088166; x=1798692966;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A8Chj0TrcXo3kP9azIMicJqTSf0Lm4K+qb+4uLdLN6g=;
        b=S8BDzC3z4QWPCLE/YKWAttyIh0mLkjLDpjX6C9e7CX1n4I5wKbkr8dqZM9LOCskbCC
         q09kH79WQ2Sq+aNSjPXtDBPbJV7SjHywTuhbdtnJ2IgdBhqK3wN0mdj4Gc2JOtbx9ofN
         h1Nu01vB4W94YAcQmWwZKKg97k57uIzMjKZuI57NVnsdHfSKohRWE0ywucuaJQ1UgUZr
         X3zvSgySCZPSTkxTSQGNUmgNZK+uHU1B5XyXpK4nTPNNBbhC4QuZkKPr6Y0dIibGlqlE
         Xf4y9AgAngliAoRb7CCyOgGbMJqxGm53upgR5miz8OxHX8vGCXpT6c7+kDca9PAvvRqB
         iTiQ==
X-Forwarded-Encrypted: i=1; AL+hErE0xcFcxeC6/iI2wgTFrJDTixCml3ZsfVOopuNiE7NupuiyaJ/ra3r+gWQB25L5jLTnr7xxdMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEra0mllk0vHpWp8Bu3T5hCrCUGe9qJcMjQriZibXbucwcFAYhG
	+vEmV38s+sBYm+ZU/qYFJqhBriBCWollWbnS8BxySdELXAMGJmpn0xACXnKezmpTKOmOaFivFk5
	/oX8sB/SyrAeMuFF3x1d9UKPh0rvQP9Noi4IXXJ9igImLRhL0YXD9Tg5L4hSS0Oj7haFb32oqDl
	zzPDhzVRpD0TSpKfsoPe3LZvOpHHaAwl9jARSz+h6DgqfIwR/4/4fboMw4O4Cv5Y+GacRcvMqSO
	wslIUX0sxQ=
X-Gm-Gg: AZFdTZfmbdwoLU6iLAOV6hABLSpfHP+wElf9VMvaYH/5BuEykhO52sFPgtRnk2Y7bjh
	lkOtmqoIfnWv4N6FUCh88tnGdzBJLFptim8ParaCF6zYkmqWHaseQP0Gpi6SzP1RSADEMXuyMjG
	Uej0lgvQReUT7j/AUDEDd1eYf0pUvnveBWE45lMNt5Q0ab+EEvf4ZrDF+05+2PjQZCoDMrokNf9
	ryE5TErNnCSM+gseQ2mKpLx1IHyyAjgRX3ZEpg3ICPDDzYxxuvbrFxbw+bq8euyeK6wWclbBZ5R
	LZZ2BVO4OK4CbZ0LMG2ELNt63NWRUoYECdUyTvV5EsdXl1d+RMMI/BDhxNRbhAHpO9ZuoXN4jb3
	TVf/rU4L38NczreXg8cmb9FbBbpuM65Npap27WJuH9LWgq272ogk8rUw+8LstJYvyj8ghqQkkRb
	Ii8P+aKxp6t7I8BqiqmOhRjKAbGDDEhI0S1NBvKSYMKN/+1ByN
X-Received: by 2002:a17:90b:560b:b0:3bc:bbf:8ecf with SMTP id 98e67ed59e1d1-3bc0bbf9a1amr792349a91.44.1798088166305;
        Wed, 23 Dec 2026 20:56:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c7bc52b1sm9059190a91.4.2026.12.23.20.56.05
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 20:56:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2504af745so2218087b3a.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 20:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798088164; x=1798692964; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8Chj0TrcXo3kP9azIMicJqTSf0Lm4K+qb+4uLdLN6g=;
        b=Xax8MZ0n6wq2RGWaz+T0X8vTJa39/qzOuG8j1eaiyfNXx/mYhjrjsOd2iW+XHgm0Oe
         8hpqTqDdhxvRj3UrcdeBpckP1DmcyXZPDd9DAwvkj0SLc8fHJDtFg/fD7+eYvPT8p7F9
         4aOWZ+8qUa4iavDDXZvzps5wjqcycBDF/pPek=
X-Forwarded-Encrypted: i=1; AL+hErFYL7RQ3XFQhbU5g6QbLw1HNsVyPKsWbLdlbUdAXkmuj4Ui1RwbBhzEyPgLjTq8UTREFWmsY1U=@vger.kernel.org
X-Received: by 2002:a05:6a00:9507:b0:8e0:d2ac:6ecd with SMTP id d2e1a72fcca58-8f274dd33e6mr7325032b3a.15.1798088164503;
        Wed, 23 Dec 2026 20:56:04 -0800 (PST)
X-Received: by 2002:a05:6a00:9507:b0:8e0:d2ac:6ecd with SMTP id
 d2e1a72fcca58-8f274dd33e6mr7325019b3a.15.1798088164092; Wed, 23 Dec 2026
 20:56:04 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222081921.2190218-1-pavan.chebbi@broadcom.com>
 <20261222081921.2190218-4-pavan.chebbi@broadcom.com> <aywaiDvG3CNFRVt8@devvm20253.cco0.facebook.com>
In-Reply-To: <aywaiDvG3CNFRVt8@devvm20253.cco0.facebook.com>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Thu, 24 Dec 2026 10:25:52 +0530
X-Gm-Features: Aa3M54qPCOkFKvUdKn4sRWT28pQWZetNVDMxgxpczdxdWBtPLzfcD-VV7XnGoCQ
Message-ID: <CALs4sv22G=tvtCQveCLwSYNts+wbe6h7W5Y7jH-Nr3fbNBD=Xw@mail.gmail.com>
Subject: Re: [PATCH net v3 3/4] bnxt_en: Propagate MRU update errors in queue
 stop and start
To: Joe Damato <joe@dama.to>, Pavan Chebbi <pavan.chebbi@broadcom.com>, michael.chan@broadcom.com, 
	kuba@kernel.org, andrew+netdev@lunn.ch, andrew.gospodarek@broadcom.com, 
	davem@davemloft.net, edumazet@kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000057eb9806635a06c2"

--00000000000057eb9806635a06c2
Content-Type: text/plain; charset="UTF-8"

> > The cached MRU of the first VNIC can stay non-zero, either because its
> > clamp failed or because the queue is not in its RSS table and the clamp
> > skips it. NAPI then still sees the VNIC as active and may schedule the
> > DIM work after queue stop has cancelled it. Cancel the work again once
> > NAPI is disabled, and mark the accesses to the cached MRU, which NAPI
> > reads without a lock, including the store in bnxt_hwrm_vnic_cfg().
>
> i feel like it would be helpful (for me at least) for the commit message to
> explain what's up the data race annotations included in the patch. seems like
> an important piece of this patch and (unless i missed something) i don't feel
> like it's mentioned in the commit message.
>

Yes, these races were found by Sashiko. NAPI reads the cached MRU of the first
VNIC through bnxt_vnic_is_active() without the instance lock, while
queue stop/start
and bnxt_hwrm_vnic_cfg() write it. I will add more details in the commit log.

<-->

> > +     for (i = 0; i < bp->nr_vnics; i++) {
> > +             rc = bnxt_set_vnic_mru_p5(bp, &bp->vnic_info[i], mru, rxr_id);
> > +             err = err ?: rc;
> > +             /* Stop at the first error when programming, as the caller
> > +              * unwinds the queue. Keep clamping after an error, as the
> > +              * queue is released either way.
> > +              */
>
> if the fw times out (idk if the timeout is propagated up through
> bnxt_set_vnic_mru_p5's return?) does it make sense to keep attempting to
> clamp?
>
> i guess the case i am asking about is: if the FW is hung and a clamp times
> out, then all of the following clamps will each hang one by one.
>
> not sure if the logic should check for the specific error codes (if they are
> even available?) before continuing to clamp.

Yeah.. actually there is no much use continuing to clamp here after
any error, as I
schedule a reset anyway. I can as well stop at the first error, just
like when programming the MRU.
Let me make that change. Will be back with v4

pw-bot: cr

--00000000000057eb9806635a06c2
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCCN3bLI
Pibj+7QLP3q3BSGQTJs1kmVDfKCxzqMX9LXkjzAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjQwNDU2MDRaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQAx/fIo4VVcZ+QE3WkNLhQXT3KLW2swyuql+2THm9Mz
hNsFZvXmRPSXKC1PsShX2o3Jzw3OhiGiZ+7LiVyMPADe45V2bQMzCAWFBQSyidVdDpe98ZpNaHdS
XSyljtg6w7PNtOazmLB9U1CuD4/eRGfewxUD8C26JX6HCOAN9Ft2ivWHY0KLAvNMCQ70t6PAPzbX
lh/qIx2E+/Jg+gowicJ0EZdUr7jeC/FEKeeGXHQWkXdpbbmnFM1XklrzYiWpQNGPpAFOtLPSkujr
oTAGKKGoCyFoc1tJKsqi/NX6TqmNHAs4xXcW7tJwr3bOV9pqvrpGk+x2NXCMt2YwgpGNb9rm
--00000000000057eb9806635a06c2--
