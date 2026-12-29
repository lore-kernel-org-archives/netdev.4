Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529488;
	b=mKoXsAxZ+cE6S5voqLxcuSBSoJ13H/fxrQUDLO9ZhDAv7BIAGMKs67GispKGFgSi8Mml
	 fR0yF7mJV+3B6vENawyvWTxaZA5PRix1eoOgGsoIK+JpAEhNGIrgypOsNR/lf91VSAoz1
	 qguDl8BsEpRBAY6dfyoibidNWMYjUzKZA/1XoSNk1ZA/8eEnK6+kq+DZLbtD4oiR+BxTV
	 o6akwbO0OuD1rujTMUrwarn28DN+crRQYuAbrL0JPXahfBAfsnO1X43Z9TbL+G6h8QQz7
	 tVpfY4ueOJWWTtkcBwY93DpFqAMv0j85MAXxhcEkSAUW2JSmt0cvxRtzRaRviebzvTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529488;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=UsVT/RSOZa5hPlVFmZx4g2IiC3XMVjaktRLTPR9VPn8=;
	b=eHutvdc5kWxqzcP1MyPZEco7Yk8XmekA0rpYNN7brMAgjmkFZs8hrojJbLnWrw8uhYMR
	 AxIu8oOK7kg8ibwsZsVjf9m0oAQFOkJyzwOpmW/1FmF1XvqQuvc7BwnONwtSCqeA3S007
	 zZLZ2BcDsYuOi0Vq0WfFtA3DdE14fGUft9J0zMF7NhKzrMsOJuHGn0Bel6K1snLVtopk/
	 RnEMqZrYEoBIzEdsypb9KhSqXXKGQk9aXXZ+haIT0eyWJ5eLT9HQZTPtigf+60o26kFL2
	 2NW81r8238D4Z0Hm5W4z5oAWTM5cX74ZLCD2/ResIhTIOPazQvU/A6Yek+AelsPrW/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MJ0Hz4+Y;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF2F606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MJ0Hz4+Y
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so3889967a91.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:31:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798529487; x=1799134287;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UsVT/RSOZa5hPlVFmZx4g2IiC3XMVjaktRLTPR9VPn8=;
        b=YiuldVfqt0PjkimIppOZdmrhMVrozjs/p37SD8mQgc8ZthvVROeieY5Dn58iny3JIE
         eokVQMhKDuerHYsYca63Mpj5cJWw42awoHHKa4y4X6YtnlV3nn/osxiRETCmcdvcqGWS
         ljPi9/BesspIZLrLGhpCgbZQrKex8LrHKu7/ZgKncS5Y95JpZ3fHf4O97xWCqhv8top0
         NIqlt1QXvRrcx4g02fUUS2NeBVrn8YYtnrt/1/50U8x9s2vUXnrh8vxwKYgCit1R9jy1
         C1kh00NNJhCgqB6cRlszYsyDfdGCmntKR4FaVpqsqsCnKa5RiM+Mb2Pkw9LIp728ErDl
         JVqw==
X-Forwarded-Encrypted: i=1; AL+hErFJ3Yj0XniOfBe2bcGm2S3tMpIatN9OhEtdZZSXSEsrt/mUJ1HPr03X6itDTVjImG71stLhpm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBO/lHp+xB9ZRM1H6YX6tGBC+5LMjmVV1WAdwasbisCIHN1axV
	nw1ILcHWbnrq8z+AqFRAWebFQ7yWIeLIFuhrIUL24Vr6PgkzlSRaxzzdfXNrwdRTVxPkVBVI1wV
	BK6nkwLFbCo3QipnUC8K0MrmaTfPwpfPzCPjPEK5KkYKACmTiRKhCHiBN2Gz8/7gZOTV5VP5DzT
	CXfmIUYu1r/zCgdP7gu+hlI/ib9PwcwtLej1gY6ejXRLBRPX4MkiKkjtzwWJ1Y299IzcGhYrZ+r
	2rHy3eF5bg=
X-Gm-Gg: AZFdTZcgE+i76X212qWJIThNz9tsv57NKZefLeXPOK8P9k8VXRMg7NqcSAp0sza87oQ
	eak/+1bfeTuws8leGFJiiB0BjoAByHxDdSaCKwFi9Ze52zcwgTHTHZT6DSl10hhA7FkerBsktYl
	L8iAkSDT6Pf1yOEMRkSSU1UAqfkIT4vhi2gucJ6/doy8GbCIrtrfWwY6beIHpCWpk2OOVxfU4Mr
	gZUy5d06tBBYkcdHQp4QxuKf/lZPagN8Ce1vv4avDT+vpR+S8yEDgjJLVvYQ3DcbHnOIl72m9Zs
	t+M/jrVxIpMVA0O8sJdrrqOM1hufGkwTyhtK4mYCnATZrfZ63pj3ZrZLFZe59tRxZ03Us2Fu9YC
	qVKL4wHb+kKZfRqw5VOIQeL2vGL09xq57bnSQC3eZsqOMQEZRNvmHe9ZsukgSxksuFDcfoS32u7
	mViPZlPqfYJf91tOKjKwxEGkOgGJDBDZxILKBAxKj8DafPkz8R
X-Received: by 2002:a17:90b:2804:b0:3bb:e342:9753 with SMTP id 98e67ed59e1d1-3bbe3429b84mr14301924a91.33.1798529487043;
        Mon, 28 Dec 2026 23:31:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c8beb564sm21202241a91.2.2026.12.28.23.31.26
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 23:31:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso7827259b3a.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798529485; x=1799134285; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UsVT/RSOZa5hPlVFmZx4g2IiC3XMVjaktRLTPR9VPn8=;
        b=MJ0Hz4+YjkVrDPlhL9gMEYdprimd/IooWEcUD7prUMESnw+ziELHPJtISYqSz5sMby
         +uHy4+hDC/keb/O3i1zLsL9MsiEUbYNh89kG4cOsXwUr4hRP0CZRH3yAUdfsSJ4YR9d5
         8uZGj7r+bk3FXsVl5wP6gHU48eMFh1KPy5sMo=
X-Forwarded-Encrypted: i=1; AL+hErGh0rA8EHpiuNpHif0bYv76odNv+AJmf5L9+pXmDUYdoOFIoLV2TmJ215/QTCakdVr1lV6kWvU=@vger.kernel.org
X-Received: by 2002:a05:6a00:430b:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8f274e393fcmr16563060b3a.46.1798529485211;
        Mon, 28 Dec 2026 23:31:25 -0800 (PST)
X-Received: by 2002:a05:6a00:430b:b0:8e1:bab1:bb7 with SMTP id
 d2e1a72fcca58-8f274e393fcmr16563051b3a.46.1798529484806; Mon, 28 Dec 2026
 23:31:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225054647.2304552-2-pavan.chebbi@broadcom.com> <179852427233.2435140.18349612548017427030@kernel.org>
In-Reply-To: <179852427233.2435140.18349612548017427030@kernel.org>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Tue, 29 Dec 2026 13:01:13 +0530
X-Gm-Features: Aa3M54ppIfUqSV4-saOV-Ch3RhhkDWWY9MUEiBTWRSKySpREsmTJHuGl7v_0SvQ
Message-ID: <CALs4sv1TPh7L+_uVE8xESZTdN9N5ndciVArYg98rCUy4E9TKMg@mail.gmail.com>
Subject: Re: [PATCH net v4 1/4] bnxt_en: Stop DMA if a ring free times out in
 queue stop
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch, 
	andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000001b40920663c0c76a"

--0000000000001b40920663c0c76a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:34=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 4 =C2=B7 Medium: 0 (1) =C2=B7 Low: 1 (1)
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>

Most of the findings on v4 are outside the changes made since v3. Many are
pre-existing, carried over from earlier reviews, or repeated across the
patches, and several are about intermediate commits where a later patch in
the series already fixes the issue.
I've answered each below and also for the remaining patches. But kept the
pushback consistent with the v3 version.

However, there are a couple of valid new comments like the patch
order, the commit
message and comment wording, and one Fixes tag.

I will send a v5 for that.

> New issues:
> - [High] At the target commit only: after bnxt_queue_stop() stops DMA it
>   still returns 0, so netdev_rx_queue_reconfig() calls=E2=80=A6

Ok, yes. v5 will put "bnxt_en: Unwind queue start instead of closing the
device" before this patch, so the netif_close() path is gone by the time
DMA can be stopped here.

> - [High] The new checks in bnxt_queue_stop() and bnxt_tx_queue_stop() act
>   only on -EBUSY.

As in the earlier review, this follows the close-path handling from commit
a21be382802e ("bnxt_en: stop DMA before releasing rings the firmware did
not free"), which also stops DMA only on -EBUSY. Changing that belongs in
a follow-up for both paths.

> - [High] At the target commit only: once DMA is stopped,
>   bnxt_queue_start() always reaches err_reset and calls netif_close()=E2=
=80=A6

Same as the first one, will be fixed by the reorder in v5.

> - [Low] Two statements in the commit message do not match the code being
>   patched.

Will be fixed in v5.

>
> Confirmed issues, not fixed yet:
> - [High] The DMA stop added to bnxt_queue_stop() and bnxt_tx_queue_stop()
>   does nothing when a firmware fatal condition or a pending firmware=E2=
=80=A6

Same as the -EBUSY one. These come from bnxt_stop_dma() and apply equally
to the close path. As discussed when that commit was reviewed, hardening
them is a larger piece of work..

>
> Pre-existing issues:
> - [Medium] This problem wasn't introduced by this patch, but
>   bnxt_resume() calls pci_set_master() without checking=E2=80=A6

this is pre-existing since commit a21be382802e and is not changed
by this series.

pw-bot: cr

> - [Low] This problem wasn't introduced by this patch, but the comment in
>   bnxt_queue_stop() says NAPI is disabled after freeing the rings=E2=80=
=A6

--0000000000001b40920663c0c76a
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCBQ7YPT
hrlBobOp2kEW4YoQ1znW4vbwODt+HTeDEkjdtDAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjkwNzMxMjVaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBMmHn4iaUVCus/WYcKbdYyJ8RfJ3Uuz5nOuaNkqjMz
wf5rCckX6Fm46tYw8LsoGYJdH/BqAhuUwixMY6xrAVBXMNBVm8Txx13T/X1DBbf6MybEsQB5V4hi
H7JtKN59VxoRhjPNTL6V1hDuR56vUj36DE8qygaZlRQaRFqvTHplU6uQaJFUaRaFL3Y69w1arpRw
RUy+32S+fqIeLHgyxH97T1lXOyDQ509Onruhi88duZPc7pLOhCl9lApC9EEHwonolsSl1v85S+2L
Vt5Mb+X8kbw2OqVrS6/koOI76p2GwUQ9ALkZIU6NbVvBCV5AeIGE7lU8MVwr6/QdZ3HFpTN7
--0000000000001b40920663c0c76a--
