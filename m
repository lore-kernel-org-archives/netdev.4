Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062323;
	b=QozXViPFxTqXLjJQd8t/p7UI1ce476eMA4b8yzYNM/k6/KA9D2Bzigo6KGFDa9jV6OKw
	 30KYID2GMDnGH4YbLt/YbZkYBpoSko9lt/J3vZbGqtdh4n8N8eWFVzOtDqQx3p2kqW6OH
	 KODemy4Y6iunleR2sVcKpqn2+M1Mf2yTCWctDzISIyyJKL1HteAZZKXFtkdk+DmvHEGr4
	 m/HeMGWOewKVF2eB26zBYSEf9Nu0sUa1qwFhc5EXmQMlMlmWmLslNqWDijaS7I5i3jBZq
	 506FWKbLoKHmE5z+8j76KT/sytmxKH0bPCCLPx2ZV4CBfr9z1v5gJpeotseaO02/kaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062323;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:X-DetectorID-Processed:
	 Content-Type;
	bh=2/SdtN8ibfG8HcikBDLO9Xg1N8w52hu4EjLStcMnSO8=;
	b=HRF5NZvX1k78AtADe5O0t5qpZW6Y4T5TA9bsmy+HVx2MsDu4v7lN1kBh6m73aipn6geW
	 ometOu9oe8/d7mFfeiOlvIO9xKu0tcMClRUAhcsJRNbGfFYU2K0llfPkd89uqz79GQHP4
	 Ha1dqt4kdtqe5l0gsw3ejQstBFSahdFzOCXX7YlYDWHjzjaEWg7sPBQUsP5odP4AY91pa
	 QBR/7eSDR4AJuTIIXr4GCoefD1mEX5hJibozUWC9iFb/veCLgRqbPOEOckFOB2aXhmc/9
	 sgXsyt5Vr3+7mtBFwEjtJmE6XkG5KK0e51jcu2QW3WoMx7Bks7W699IB8IEeHrdEvMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="axSM6/GW";
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7225C606A32E
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7225C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=axSM6/GW
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso6623026a91.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:12:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062323; x=1796667123;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2/SdtN8ibfG8HcikBDLO9Xg1N8w52hu4EjLStcMnSO8=;
        b=CumMvg6iD2lnAWN9iCC5drxPMNCMBS1hr7j5wyiPMssFmBbBa7QpvunA/LLE+qiEQi
         rHjc0rUfPQC7SGq1IytyNq3NmAZlla5dIJeT2hQPODU6QEom2bXCfFFomXwZ6TkMK6X3
         EzdanFrva2QT4piY3JjjI2QlT37wPA5NNpcAl1I15YdnUlhpQfIclhTkhWosEhoKBjSG
         91gcslmx3NjYAnr30jzxopgR9x1b7UGgzogDsVkcnuiYzq6m/7xujGQew/pv9R9NKTxl
         Fbcs06n49FHGWO+CKYk6/Z7sn47ZtsnDeaFwyQnmnb0BHYsZ09/eYXU07D16JzHbv9mw
         pZWw==
X-Forwarded-Encrypted: i=1; AL+hErFj5GM4pPUjrO0SyKQ5X2W368ywox/7ZnNST/DVB9QII1fBl3PM21P3P1BmUXmpbcXiv53SpR0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TgxCmHj/TYIqKw47EZlwF5BF2vao4M9zxNgv37hwpIAtO1Gir
	RHW4i3JERyvVBUrt2WWW8gbVVTA3ho/rnRNU0ZM+05mFEm8691cfBpwXdmOhGtWbHVgI8nbGAIO
	n8wAxscyeBNUElf3gkduQc0FGQFSaqK7QEwXK22gaD9Mw4b4c+eB1XPKiUr/yLWXP6rzSSfe6x6
	7ci698ey01sDVQcBvBhbgXvn3/RTVadbUBl2HNdlGgOzRYhpAdfimGUD3xYv3vd7M6sjcNmmjgT
	Ly00yrREuE=
X-Gm-Gg: AZFdTZfoi7iOVmZu8AZl0qPwtZHSVPo3SYjjfHfWAf4nMBt5cUI91WscEPktzhR8tne
	b5YEZb05WYFpzLOtkVIIjCLxvgEHG6ml48IXWW0i2WeSxDcLHcsns6feHWNi/rXcR27vaWCj+NF
	d8W7XrMJQ6/ZrqMoVQpepM3nkuW4MD36z1+tjbI8Fh5VRRMyVd4OwFpKA/tSmoRY53Z235q6QdI
	HxTQjj9UwDufQq4JhALLLD7dGalLLIO3ouQ4HxfjxpzrX8NHTmm7dVeYgzjBOP5giA+mXjcE4dp
	iyYP5HiTYEVYlU4WgER6npFdqoYE37NpTv11AaTg4+t6nVW0DIw9nszkFcQS7m3gql4NNckIlfS
	QhqtfbJwvC089sdXBYDANMiqB+B0LA1mDV+gmO0PQ1gMO4odSDxKMJSxqztkIUU0av0/RJStwf7
	QgvkRvFbc1j9XorwV7S2ZEMwmkEoP552tyQXKyDQ==
X-Received: by 2002:a17:90b:4ac5:b0:3ad:b7d1:8631 with SMTP id 98e67ed59e1d1-3b41c8d95cfmr35794181a91.17.1796062322393;
        Mon, 30 Nov 2026 10:12:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4d00c6137sm14113381a91.5.2026.11.30.10.12.01
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:12:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c50713860c0so886038466b.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796062320; x=1796667120; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/SdtN8ibfG8HcikBDLO9Xg1N8w52hu4EjLStcMnSO8=;
        b=axSM6/GWOV6ATRpcG/Nl9f88YOdigJmVFGhMOA/LNxwxwRSjCgkFkSXsHFkWBbvhbP
         rk3a+YMNPSxoOaztrdolh7NFW4xr4cOIncJk5Zwc7zNN+AP9YnuZmHDuk3b4p4F5X8NV
         1g8HW6n9oBB/JMEAs2RxNZzAsH3TY1/9pSXaU=
X-Forwarded-Encrypted: i=1; AL+hErHzDm7I0QEbeLrAKDw5eO83UhGSA1vI9/k8+YjeYxrwNAkUmOVK6i3XbkCke3mPgxt5rFLXU4M=@vger.kernel.org
X-Received: by 2002:a17:906:d553:b0:c4d:906:e979 with SMTP id a640c23a62f3a-c513a420146mr2669855466b.3.1796062320410;
        Mon, 30 Nov 2026 10:12:00 -0800 (PST)
X-Received: by 2002:a17:906:d553:b0:c4d:906:e979 with SMTP id
 a640c23a62f3a-c513a420146mr2669852566b.3.1796062319952; Mon, 30 Nov 2026
 10:11:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120152830.699712-1-joe@dama.to> <awTL1hW4kH+lo8Vl@devvm20253.cco0.facebook.com>
In-Reply-To: <awTL1hW4kH+lo8Vl@devvm20253.cco0.facebook.com>
From: Michael Chan <michael.chan@broadcom.com>
Date: Mon, 30 Nov 2026 10:11:47 -0800
X-Gm-Features: Aa3M54phzN6bY-krOJ044oOaVNdRg8UPhNs-YrPzisl5HMCbhaNdd9SWMe-hK_w
Message-ID: <CACKFLik4WFi669cajW7e5d0rkLGEEZm404LVuN=6aAR_uH26oA@mail.gmail.com>
Subject: Re: [PATCH net v6 0/5] bnxt_en: Make RING FREE more robust
To: Joe Damato <joe@dama.to>, netdev@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, michael.chan@broadcom.com, pavan.chebbi@broadcom.com, 
	selvin.xavier@broadcom.com, kalesh-anakkur.purayil@broadcom.com, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000009e4e17066182581c"

--0000000000009e4e17066182581c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 3:27=E2=80=AFPM Joe Damato <joe@dama.to> wrote:

> Sashiko's review of v6 raised a few questions that depend on how the firm=
ware
> behaves.
>
> 1. Patch 2: firmware ordering for RING_FREE
>
>    When the firmware writes the RING_FREE response (valid byte set),
>    has it already stopped all DMA for that TX/RX/AGG ring? Is the
>    only thing still in flight the completions?

Yes, DMA has stopped from the associated TX/RX/AGG rings.

>
>    Also, once the firmware answers RING_FREE for a completion ring, has
>    it stopped writing to that ring?

Yes, the HWRM_DONE completion has been written to the completion ring
and should be the last entry.  The only thing is that NAPI may not be
synchronized and may not have seen the HWRM_DONE yet if we only rely
on the polling of the RING_FREE response.  But in this case, I think
the interrupt is likely broken and we've waited for the entire FW
timeout already, so we proceed ahead.
>
>    If the response can be written before the ring is quiesced, patch 2
>    is wrong and I'll change it.
>
> 2. Patch 3: abandoned waits because of FW health
>
>    hwrm_wait_must_abort() gives up when the health register reports
>    not-healthy, and patch 3 counts that RING_FREE as stuck.

I think counting it as stuck is correct.  When FW is not healthy, it
may not have processed the RING_FREE at all.

>
>    I am going to guess no, but is there a health status that guarantees t=
he
>    firmware has discarded its ring state? If so, we could skip stopping
>    DMA in that case.
>
>    Sashiko suggests that an ifdown overlapping with a firmware reset woul=
d
>    need a rebind. That might be extremely rare and fine as-is, though.
>
> 3. Patch 5: Drop ?
>
>    Sashiko found a deadlock and RDMA restart races. I don't know what the
>    simplest fix to all of this would be.
>
>    Maybe it's better to drop patch 5 and let bnxt_re handle this in a
>    separate series?

I was hoping we could stop RDMA before disabling the device, but if it
is too complicated we can defer that.

>
> It would be really great to get the ring free failure path fixed so that =
FW
> isn't TX-ing memory the driver has released.
>
> If there's any guidance on the above that Broadcom can provide to help ge=
t
> this applied that would be very helpful.
>

Sorry for the late response.  I was on PTO last week.  Thanks.

--0000000000009e4e17066182581c
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
DPVtLUtep/P3evQuAtTQRaKedjamBcUpJ7qUhBuv/Z07LlLIlB/vfNSPWe1V+njTezc8m3VfvNEC
qEpXasPSfDgfcuUhcPR+7++oUDaTt9iqGFOjwiURxx08pL6ogSuiT41O4Xu7msabnUE6RY0O0xR5
5UGwbpC1QSmnBq7TAy8oQg/nNw4vowEh3S2lmjdHCOdR270Ygd7jet8WQKa5ia4ZK4QdkS8+5uLt
rMMRyM3QurndiZZJBipjPvEWJR/+jod8867f3n0CAwEAAaOCAd0wggHZMA4GA1UdDwEB/wQEAwIF
oDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3Nl
Y3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEF
BQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1Ud
IAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIB
FiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAy
hjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJAYDVR0R
BB0wG4EZbWljaGFlbC5jaGFuQGJyb2FkY29tLmNvbTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNV
HSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAdBgNVHQ4EFgQUJbO/Fi7RhZHYmATVQf6NlAH2
qUcwDQYJKoZIhvcNAQELBQADggIBABcLQEF8mPE9o6GHJd52vmHFsKsf8vRmdMEouFxrW+GhXXzg
2/AqqhXeeFZki82D6/5VAPkeVcgDeGZ43Bv89GHnjh/Vv0iCUGHgClZezpWdKCAXkn698xoh1+Wx
K/c/SHMqGWfBSVm1ygKAWkmzJLF/rd4vUE0pjvZVBpNSVkjXgc80dTZcs7OvoFnt14UgvjuYe+Ia
H/ux6819kbi0Tmmj5LwSZW8GXw3zcPmAyEYc0ZDCZk9QckL5yPzMlTAsy0Q+NMVpJ8onLj/mHgTk
Ev8zt1OUE8MlXZj2+wgVY+az2T8rGmqRU2iOzRlJnc86qVwuwjL9AA9v4R13Yt8zYyA7jL0NiBNP
WaOSajKBB5Z/4ZVtcvOMILD1+G+CVZX7GUWERT9NRXw/SyIEMU59lFbuvy4zxe3+RbOleCgp3pze
q8HE2p9rkOJT3MkCNLxe+ij4RytIvPQXACsZeLdfTDUnjeXCDDJ9KugVhuqMelAZc4NissPz8FOn
2NK++r5/QamlFqYRhsFxSBIvhkh2Q/hD3/zy4j17Yf/FUje5uyg03FblSBOk2WYpRpXEuCpyn5pb
bYVIzfhQJgwGfO+L8BAeZIFjO1QL3s/zzn+RBlTl4wdDzh8L9eS+QEDhMcSsqb4fFRDbsoVuRjpx
R5MunSUzk4GcmmM19m7oHhPGeKwIMYICVzCCAlMCAQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UE
ChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0Eg
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCCs9PGs
XldisbpaS+4oFUUvRH6K+spjShNaolqS40plwjAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjExMzAxODEyMDBaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBTxZfBtkABXXxAGR354OMHbG9TOs01nbb7OklV7QU7
pBGcw/jbb84eIaRavubKY8ezjdTnCEfZcWz0UorWhK+p4On+1YeWOcBUEqcZiVFFiME1NtFNnj5O
xrwda0OMaYvErPTlJ/JH3Tykp2VctbAZjFhuJE/yHrNeHeb3QDk9GAxmb2Gxtex7lEl1o3K35+Bs
mx58qv/cv5QORUH5IRue9CCKKCnUxMT8uVdFRjc7YL9VBn6yVqHNM21LQYFqbCDdSdE8V81bd53r
I6edU+Nt63RE4mrwQkKAm4LQc6ggoYtePUw8x/VEIoPa77DlqtL9JH3vjxMPKxSIj2edy5eR
--0000000000009e4e17066182581c--
