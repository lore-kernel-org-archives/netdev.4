Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548775;
	b=aMgbla8Dugk/u+dqagmNhbwGCmaaTgJcmilH0WdGoUJltcuFhT/4ePav6OQX8UUPtdqU
	 cZFwfeXqIofMvsVdFOwCD9I87ccP2UwZR5ND/3MwX4yDfHN1JfDnsTcuhIaayVduBiuY7
	 cAvjj7oeEAgkwOL397dLoWEkvsEjxWZV6j17ANsSIiOE/KSS0UvbURBqTGqtL1gnusnIc
	 Gt6zE9BoFP6ntzYINP98zWb45mGrV9pZtZfXBxDz7RQ8uwOICqcarewioKPXvxdA2yS61
	 jG+MkFUPQkeR9PHGetLim+wZhLw2IaoRwSDUudz8+X1YRQbKvByeN/w5PrRa8j/Kz3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548775;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=s+w+ldbMEw21wy8jXnNOWHtLUQOa5BSZp6kF33OPbH0=;
	b=MdddecUO2dOiNDP7CR5y8N5ymM/M/LYQiiPD4PQWsXqAwcgqi71o1KifdaZNMKZ19bj5
	 qmwDLmGuzu81v04Fu/jjxe2ZTOUJOZVgFG1iz1ZOjw0Tvq7ROSOLJ2NyfLY36gg/erWcC
	 xeRVwYTrHxqIP8nxahPrWBFqYc6TKMU/MsUMKgMEkl0SWDYPNM75S1Gd6b8evcnK9iABX
	 ZQkppx5+KQR39FBg0/bo3n8PzZwPjqJ38XwQzn5bKT+CMABraw5226JY6XVsBaANXf0mj
	 7g3UApMFwfHfab/QgdUhEdGXLSY6BLmw96sJCRSTD2Ur2UcZTlGIYhlAffWC9f7euSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AjWvAVTI;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9CC606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 23:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AjWvAVTI
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f554371927so196415ad.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:06:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548774; x=1798153574;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+w+ldbMEw21wy8jXnNOWHtLUQOa5BSZp6kF33OPbH0=;
        b=H4uySb5nb3bhzYFdr9tK+fF/wkIbzglyprZGjW00qCLn+YGjeHbka3dcZl69FQymDj
         pJMqJIt3nMrmsYbqykOim9t5dpPFNuA5W34nPWMalKRhoeLSrRWxWD27Du5uunDjQe81
         uOgS1nrvemhROisl2qJNfKIuJ+Q13W478Q1sdIvbH81zdHtQnIbDLqiW4xY/KWWUeexG
         INshV6c8uBa4jp4SkyOa7IQlpAyLfq/Mk+TMKFtfw6mTqy9KeiY+CM6oPhOliV/20rhw
         Eyu1cKBp46bsmoEJoAEwlFIxTn2i6/uka10747H+Gq0xVk59UDWK/2qwvtDJpG2SiDSK
         4/kA==
X-Forwarded-Encrypted: i=1; AL+hErHZmQ1P9v4RnKBbc6ksNK6my2fxAT0qmkraTjeP1qDOqW0fSsQU1zq2dqmF7AL6DZi1ehBpm4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTXsMy9GzRfvMJq2Eyo7EsVHDrm0PSXQnHyZFhxV42RzjwyR2F
	XIwB48Xl4WqzaBk1vTlMQEERo0AE0ghqSFuahXGEbCahCtGlN+CS/uSFxcxaGuCktxy5xskundJ
	RRM0aWSfa9BYoi767ccEGbivZxD6dhZ71Em0RBiqlcGdJFr11lcZpMsVT08EKPwSyfFO2a4nRO3
	AuJYlbL91hsOYZU0IA+Brb/v8XzsLFhADFTVvFpPmeQYKwylMejqQZyAxRntkmh7xfCi0E62Cll
	97QiClFYwo=
X-Gm-Gg: AZFdTZeblHiyE6pqV6SPi4Nk2SyQ27quXYLlj10Soq7uyWEpkHT+j6ZNscpeVgMGkW1
	HT5oOL/nwSCQvrNvURWwJ9be7xZsM9b7GAhYB37iClHcNfm1p9ZXX7T827f0ztUc904UGVyxYSW
	VYlHO814QumsvNikKzNzwxhubWXKu50OV1hYlOmXqaFx+BHTMYpMa4h86KpBJ49ZbB1z+juifaa
	cIqQybmKey4gY1b1AWR3MQWDjiJvlixFioXA4tjkPVKEAzgInTbNZlu8L3DXtJUrEK70apyKGW1
	nuurTNq2gxn9KaQJzw58GuxJuklcfLK0vCZf7OXsrJftMl29My5FIZiBpYNw61V4irqcqQHEWAk
	zjANGDpjF4/11Zk1MSnWgp3hTFKXlFC/sgwjjOykr7XXbUx9PBDPNnS2mLu0etogOFMDgMIFLmS
	aMgUWbST8+k7kWxnd+nKJ5ZW5FKHPFmsTLsnehMWLYNnUx0A==
X-Received: by 2002:a17:902:ec89:b0:2f1:e4fa:6383 with SMTP id d9443c01a7336-2f548ca9dfemr22700275ad.28.1797548774381;
        Thu, 17 Dec 2026 15:06:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f5095e2f16sm4533875ad.5.2026.12.17.15.06.13
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 15:06:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5613042970so153538766b.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797548772; x=1798153572; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+w+ldbMEw21wy8jXnNOWHtLUQOa5BSZp6kF33OPbH0=;
        b=AjWvAVTIxMcBPhuRJ8YDlkCFw2LN46m4S7tdy6AbYAv6KaN5IeJ1KUfOEhxf6zbPLb
         APJ92VKzfhC8B+uSeP6bShfQ0IaPHWVqUL/a9mHcidQqSodcCG6gPJULLSEnBdub2a7d
         xTb9zAtxK1LdoTH+J6o7bKOkTKoLoYoh8CmW4=
X-Forwarded-Encrypted: i=1; AL+hErHtc/ESnv4HSUlETjRRkH4aN37zEv0wFoSrY5DAfGGmTTUBBw05Sewrl/yowjy7ZJRj/pmA/Fw=@vger.kernel.org
X-Received: by 2002:a05:6402:550e:b0:6c9:ad16:72ee with SMTP id 4fb4d7f45d1cf-6ccb071750cmr70461a12.35.1797548772590;
        Thu, 17 Dec 2026 15:06:12 -0800 (PST)
X-Received: by 2002:a05:6402:550e:b0:6c9:ad16:72ee with SMTP id
 4fb4d7f45d1cf-6ccb071750cmr70455a12.35.1797548772275; Thu, 17 Dec 2026
 15:06:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214113203.3711275-2-michael.chan@broadcom.com> <179751803871.3147.6506626238408375212@kernel.org>
In-Reply-To: <179751803871.3147.6506626238408375212@kernel.org>
From: Michael Chan <michael.chan@broadcom.com>
Date: Thu, 17 Dec 2026 15:06:00 -0800
X-Gm-Features: Aa3M54oUqARE4e4U39dN_J3wQoOdYeIFCmV7xXG9aqNiq7qx18JeWYeaApBKysM
Message-ID: <CACKFLi=OsarRuJHoKKq=fbtmc-zY0+8nUABNM=w4Wv_LKv3Hiw@mail.gmail.com>
Subject: Re: [PATCH net-next v7 01/13] bnxt_en: Fix lockless read of
 bp->irq_tbl in bnxt_ulp_start()
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, 
	pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000001224cf0662dc70a5"

--0000000000001224cf0662dc70a5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:34=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 1

This series has grown a lot since v3 with 7 patches to 13 now.  To
keep it from growing unbounded, I will defer all pre-existing issues
not made worse by this series to future patches.

> - [High] The patch adds a long-lived 'stay stopped' state and names 'a
>   ULP driver reload' as a way out of it.

Before this patch, the same path could dereference a NULL bp->irq_tbl
without locks.  Now ULP will stay stopped instead of crashing.  You
are right that the ULP reload path has issues and I can drop the
reload claim in the commit message.  A future patch will address the
reload issue.

> - [Medium] irq_tbl_lock in bnxt_fill_msix_vecs() only makes the snapshot
>   of the vector numbers in edev->msix_entries consistent.

Agreed.  This patch only fixes the potential NULL bp->irq_tbl crash.
The ULP can still reference potentially stale vectors, which is a
pre-existing issue not made worse by this patch.  I can update the
commit message to make this more clear.

--0000000000001224cf0662dc70a5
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCB8BuoJ
M9CdIa2vQ3tYq0FoIgbhKeycfyxLu7QlantbHzAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMTcyMzA2MTJaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQCASqYRv81t39CEDU4WCffIhBpg+fOMiJ020aaChTFF
GaBQJG7+PrbHP1ZfBSwsWdwMrRvTdu7N0YGnEYh1/5OxK3kZpZXd4Wopzz1HAMSnOguN49RRdHmp
L56ztaBRLnfyqorZq05trfOWPP3uQ4F6eqaO5YwHqyb5kMqjeGEi0HTWd1jXb/+M1eQbHYpwx5B9
NerqX320W1V2yOnFC6cIUtnNmVyAZ+Y+Kb3npcSI/O7+1u9/FiPZxfujK/pxThGcWvqZM0PNuhwU
FQIX5cry554JYKEf6shvv0IwxUpIedTW/vxnn9aPQU6UHPCH2VpG2yitGk8b941P58/9qft1
--0000000000001224cf0662dc70a5--
