Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670146;
	b=Az76y7qepYAv2IGG1k8qD3hYvfHRXEuwQ483hNcfctpIvhvk4iZjKH79+aWmOv43kEfX
	 YBowjA9Rp9ULb42Rm1Va9UpWxzFHoXpjySVw9thIgaDoPQ1O1ls9xnTOKHL3IVfIQeUhT
	 u5lkyg/hINVX8iV/NAdFUyq9eZdHOilArFLGQtHM+ro6n7pL68Sd/+8IIfeyAhNZdgrbn
	 e8Uq52fwNQHNtrcnGxouXwAIu1KVJXTbRlUfNfAV4lwQUaRjX7M/tSGDwCjmkRUeAZoMx
	 WklGYgOLdXNyLCbMV06sx7HwkzBBGB+iTbbjPvd/z3xFl3IosD5wP6sbrbXZKHZiVaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670146;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:X-DetectorID-Processed:
	 Content-Type;
	bh=2EJaOeKlQ+wy/OlNSHsu3Ng4kkQrviYfCAOLCbmcDPg=;
	b=N0nNNHVS5UQ+uGKN1qNAkYlSedNJ6VgZC8QJXaiPc6V+igRppQJUYJD42aSPQpNdjVuW
	 Syq8VCktHvTx+FNJLwHyjS2o09RHVaAk1sLqhGqqOeo83Pj0fm1y+HKdr7R6MpCPG1fBF
	 uU7SXIJZxt5myAERJ90F6gDD1ykFgde7sDw6HGE9cLNMx9Oz7swt7Y0p8GEKWW2yFWcAi
	 nXPuvPUeGQqObtBaTtV+ldjCJGtqqLJGfLrerJKMeiuq7QsgehXZANO3YhVlsP43RcKZV
	 Tiiu/CQtzLZpxXTI/aVE4Y053wDRsXDqDF8G8pNKCJiBmv+2X7nWZD2+yZR2iof+8qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OptBMdim;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7440606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7440606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OptBMdim
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1685777b3a.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:02:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670145; x=1797274945;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2EJaOeKlQ+wy/OlNSHsu3Ng4kkQrviYfCAOLCbmcDPg=;
        b=zL36NSg3NA9z08DcCxouI4lC16AMc/Yq5HRlEKK73TI+up1kWiGVfg3tXmUU4AI6ut
         WMvfSIgaEF85ABcJrM5zLEDZvfuUrV8BcPzTr79vNnIBUOYdmRYweeDWHNWoyAowMTKQ
         LEBbzE0eP1Ep98zYimhFkXsiwQh1sBs1E4pBoU8pGNT4Uirvvzl3qRh58HEKs8yc2FBa
         k+/1tv0IgLE1KzlSeUA+mXqfIxZHM6nmo9lcXuyr671er2uGcsCW8upSm/gEX85To9cU
         laAGjAg/BS2ogx1mRBLLAb92EN04/V/rrJUiY+iZjknIzniTVcyYZuvD8aiOknDF0zFS
         IJTg==
X-Forwarded-Encrypted: i=1; AL+hErFxYRb13Ns6i6PxwPMmPchFhFjw79pR+vLEVSsACTh38NzgwVAN0vRQSyxWux95+2SdjVTEmBM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtA26AflN6rswvozAlcwZmeP0hIg9BTHdc8Yardca+TqBGx8Ce
	BO0HS4U5GJBO0Lk3vQMLlF7ZyaqPsi0eC0UIImlaGX3ahFyXctDzDBQcdvGcYT1pC1wjw/ZKq70
	aQ5FFgNuo7oqt/FxO0gVqjVUX4XDpPNCcZUN2X1KP6JkHHSVCn3BG8TZgHT6ebG6ug5Mek/xuX/
	QweXHKCCWLTtQD3gVJ5+1PGGWHImERwpyrqLVWPpB/oWj9yQwS64/qzAfr5wijBnE0/6n10rGYc
	v2pq/pgcJ4=
X-Gm-Gg: AZFdTZeYe1FjJpM+pIhZAFp2uLkP07bQfpaFXAhqCAIqoZdoGTKU3X7ascOGEjhLpLi
	ixbwTtSASgPQriTrYhiKPD+IGCyvBbqpN9wV/HPBut5ziem/N9rMaiLI64wa2xuO7WQCY1WZ91f
	JkLpDTOAaNW8ymRR21tq10ZxedGQUnTM0blVnNolp8ggFD/TxC4oAsLK5h3SU/kpiEhdcnK7yH8
	xNC4HSGYV1z5pFRufqX5tF3cpuo33FNhPnWMFme5pHow8K74Hz2CQClOqFgllZT4ijCV3V+KG68
	Usn0CynHGDbwEs72UjiCFNevOTMCS5uSPckSdbHJOkU9P5guiYgjj/ezvVOUzQHYJOvqO4+1bIs
	KmcQt9c72THzpISfNQPW45oJEiJNFZuHDHPfsGX3GULOuLIYsE662gF6tTcqpV42mW2vsCIdPm9
	Y/pkM1Ie9j1mFObkTpdkU5ysSDkR7f1C5t6/c=
X-Received: by 2002:a17:90b:578e:b0:3a0:516d:9f88 with SMTP id 98e67ed59e1d1-3b5e064cb37mr9869776a91.26.1796670145051;
        Mon, 07 Dec 2026 11:02:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e1081f0sm102613a91.5.2026.12.07.11.02.24
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:02:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c50c9af44d6so15372266b.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796670143; x=1797274943; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2EJaOeKlQ+wy/OlNSHsu3Ng4kkQrviYfCAOLCbmcDPg=;
        b=OptBMdimy8ddTdUm5sk+fekDFTy1mF35WwY3At0g2pE4yAGYenho+VsxQeBmbhqC9U
         mKEtzZ5eMsXlthtqw/haPGydR8Rpa3LCfWFFouyuouGmKuiJ5SDbc77Bm/jKpFgkpGsC
         kKOG46piLQtHXQE/8Cf2VtrLenM8p/jVQKfEs=
X-Forwarded-Encrypted: i=1; AL+hErGP4AnSExjY9cKJI7ttAjG6ZGjIOZNtmRDNLfelsVeXFvFNR+q3wcip16At0HbrL+qxKhtlEQc=@vger.kernel.org
X-Received: by 2002:a17:907:72c1:b0:c52:1643:f81c with SMTP id a640c23a62f3a-c557675bddfmr35512366b.5.1796670143163;
        Mon, 07 Dec 2026 11:02:23 -0800 (PST)
X-Received: by 2002:a17:907:72c1:b0:c52:1643:f81c with SMTP id
 a640c23a62f3a-c557675bddfmr35510066b.5.1796670142691; Mon, 07 Dec 2026
 11:02:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204200334.2294555-1-joe@dama.to> <CACKFLikOPYrjKj1dBo=3MD0oeQcqCBu02n6=JvZ8uK4FeNfdkw@mail.gmail.com>
 <axNFstlJtPCuGzI/@devvm20253.cco0.facebook.com> <CALs4sv3ncRw0jWDe99stU_9qMMyb8Ju1cfH9YXWkpciQGoqy=g@mail.gmail.com>
 <axb5kcQ+CmZrr3EP@devvm20253.cco0.facebook.com>
In-Reply-To: <axb5kcQ+CmZrr3EP@devvm20253.cco0.facebook.com>
From: Michael Chan <michael.chan@broadcom.com>
Date: Mon, 7 Dec 2026 11:02:08 -0800
X-Gm-Features: Aa3M54qtnWxgkTetwN7KDHBqjlzQvNBKKPqfwmRZEIq8SYRqGtZQ9JGqxFyUPIQ
Message-ID: <CACKFLikgrOsgmGCkO7z3_-vTPsTvw8PEqByV-qbdcnX725ynoQ@mail.gmail.com>
Subject: Re: [PATCH net] bnxt_en: Fix NIC lockup caused by stale NQ consumer index
To: Joe Damato <joe@dama.to>, Pavan Chebbi <pavan.chebbi@broadcom.com>, 
	Michael Chan <michael.chan@broadcom.com>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000ae0c9006620fdd27"

--000000000000ae0c9006620fdd27
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:23=E2=80=AFAM Joe Damato <joe@dama.to> wrote:
>
> On Sat, Dec 05, 2026 at 08:49:42PM +0530, Pavan Chebbi wrote:
> > On Sat, Dec 5, 2026 at 4:29=E2=80=AFAM Joe Damato <joe@dama.to> wrote:
> > >
> > > On Fri, Dec 04, 2026 at 02:22:49PM -0800, Michael Chan wrote:
> > > > I will check with the HW/FW teams to understand why this is needed.
> > > > If we finish polling within budget, the completion rings should be
> > > > armed and our NQ should be big enough for any new entries without
> > > > updating the NQ doorbell.  I'll get back to you in a few days.
> > > > Thanks.
> > >
> > > Thanks for taking a look and following up internally.
> > >
> > > I agree that a single poll can't overflow the NQ. The problem is that=
 many
> > > polls in a row can skip the NQ doorbell write.
> > >
> > > With defer_hard_irqs, any poll with work_done > 0 resets the defer
> > > count, so napi_complete_done() keeps returning false under steady
> > > traffic. Busy poll always returns false. Each of those polls re-arms
> > > the CQs and consumes the new NQEs, but the consumer index the HW sees
> > > never moves.

Yes, that's correct and I have confirmed the issue internally.
Repeatedly skipping the NQ doorbell will cause the NQ to overflow.
Either Bj=C3=B6rn's patch or this patch is needed for this scenario.
Ideally, we can check how much space is left in the NQ before writing
the doorbell to reduce unnecessary doorbell writes.  But this is an
optimization that can be done later.  Thanks.

--000000000000ae0c9006620fdd27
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCCBKk76
sPAj3g6aazBzoHHR27ApZNiCGuHunUxVFG98oDAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMDcxOTAyMjNaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQAWn3XMc3QNcSK7glEy61ZBcVP7uoVpwZinpRvJVg+O
5vh/Qj/wNxVJ6gkNUhOhbN6IyiaefkllVQhnlztn9WtaruY/8mTiV+uk8hJKiFBv+ogaXiD12dz3
LaxhaAdOWLY/fDh/+K96kUvoYC0FZMBW4TQ7LXZgvMWbkAJhwl7jqHiZ3MLVhYmm2h2QTzc0Qw1s
Ev9tFGR2cJlZzomVvJ54jlbLFgFFUrDg2OoukaPnMP56E4XAp+i/D1NUfo3vU38wOrMzWp5czZ/Y
j2RVyTz7ty7OCiPTbHPJf0wcw8bqD/5Pgo3X/Aaq2qch2P9SzLg0xqiBA9KcyRuXdSLRofHT
--000000000000ae0c9006620fdd27--
