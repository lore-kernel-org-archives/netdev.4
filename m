Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549228;
	b=bWwSWWcMgFBLPoWK9wWd33BgGfAPjf+H1rsn+FyD5R74+ARHFvc1+pXb6bR1k5Kafk5K
	 BndinqxqgfOPr2v1jCTDMkWrbmVjrggMl6LU8DQgUurLKb1Gwn/mJLNIZ+Z1U2vumrlls
	 jFtHwD9e1tLNr7jOUyGhjn4IKBQ20c82A2NWqB00T41ICfHa1z5P9lzsPUyso1zz24Xjc
	 3cjeCBduLzOERiY3pEsV9vlxkgX5weBdwxuIi9kbae3vCHMDbVlKz7niKk2+96O0L8Z1X
	 u4TEcgHL0j8+vk+HUn3DF4Wrkq7M6IFud40PHw7RnE8L0HgEBB/WsctmahsH/Z7saJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549228;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=AX96dRWqw4G6AYukD0IKXAsVJe9a4Z6BNSNiM9TTFnA=;
	b=vnqdSDC+hbdGWT3WKRmDePuuskmxhDLxBap1xOMe6cf2BzFTJ0kDLg6hpZwnywr8vkL2
	 naZVBQ8WSGuJQVKqT3H8341nWiNqXVXGT8L+crtx8peCovhxCa7xzYfsFr9/Rj8bNf/TY
	 7oIwXCYvZyXcbJX3v5sIzZspGdF+NiB3Czf/fUeGb7zG1RdupHNsz94kV7h2JuudARaOI
	 Nyhp/KUD/EhNYiZD6kKRePd0lF8hduulrjTsu5j5Gqq8tgCTgIu5STwkUXiIAQnSxPLkt
	 XAYNl9JsVhBMnQpbuXw/vq7xFHVgm4qiCalo3bikZY8ruBhCk3YXjNXhAiNvzu3kGYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="F/6hdRnC";
	arc=none smtp.remote-ip=209.85.161.100
Received: from mail-oo1-f100.google.com (mail-oo1-f100.google.com [209.85.161.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 852FA606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 23:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 852FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F/6hdRnC
Received: by mail-oo1-f100.google.com with SMTP id 006d021491bc7-71ad099391dso726794eaf.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:13:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549225; x=1798154025;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AX96dRWqw4G6AYukD0IKXAsVJe9a4Z6BNSNiM9TTFnA=;
        b=0fzenKMphARgltNrPXiGOQsb2uoMojoQBWx8KURnF4eDAIxpIKLLQVfoUMjKjz4pzU
         kQ0eG/MHh+v6zyP/5cbZA1P4xWSznZmSW2Zt3uRFPfZegaK98O0P8ExEq2NI38ZV3t3Q
         OywLmADszRWFQgerHNsfEmZEKM55oGFy8h4M0cd0rqbs61PX3aUHJvl7ueC9sxLm0ctB
         mDMMtQvCipFQmiLkY4ALvLu9pn3q8d1wybMGTfOS132CHylCQdBGgMQfqSbfrrEr9J6w
         AUJtkQoHQLQ9/fTlQ/GSZMTo6H1RolvtXB7tECGMxO0b7DxOakxD10xq5ZL8wWeFYyqh
         o9PQ==
X-Forwarded-Encrypted: i=1; AL+hErG/6ayedAFrWH/Pz46JVgA7kxRRGphoXsJJpW/fo/bJOHvf4nUjEsMwWwFN0w4yBiDxn/ntUww=@vger.kernel.org
X-Gm-Message-State: AB4q+uFid8mlhswmicQlo9+6MxY66A4+Uf4vyIodWynQTD2qQrOJ5GJ5
	veWCmsAkBC0bhnWEnjOqoDBiHtNzeKeEe8aDQdwhM0OnSShcXWiCS3LM2rmolj2GpBvylGAlmen
	LYF4g8aQCIXJRuioWDszsPtJv8bFzVvopQjJSrdtee+D4gY4V5yt6YvLIQh1DAuzB2fQWVZviqa
	r2EKrxw/o5g3s3Ic9m+VEB5mf8LOuaDrdqYfLgQAw8I1mID1cfF4tNGc4q2hRr7idQSMKcCi47e
	zCAZ7OjB1A=
X-Gm-Gg: AZFdTZfY8/1F/N5TyJ+nVUphjfSSp2p+kQL9ebBLb3u0GwwGTpMhfD+ShsBe2xu5hb6
	npjO/0u4Yx9NIk0OXF2zvy/kl1MUKzcBG7byQl2dtdYAmT9CeLYgt3GOs2j2y1Oete5S1JWCWrL
	Dq3RWIx5wXww/uHCkL9Xw/w00X7nL4sL9WNCdzYv5tUh2SSAFxBeXqKVScC8N7uXXR7acGZFYJB
	Ed0cF/AJU8XWTdpnHcg9OAHDIIA0Cib2pSCBJjUgMMC57I65WMlKQZXEqv5Pm41+aD5rCpzicMb
	bJAF7rX6FdsuS0mZidQJnJfgC/DEmGICVi5Bj79fyx3QiN9XEOiQ1JMzfsPaGyNlYUYz92eqBMN
	4Q8M+CQgNqxUc5UXYOXwIZ5ggAbQ3HcdiBtTpTKK9Vl0UxbjmXSN4fTGu0TcuaHHvSrbHGNY76/
	170+1t1mj9/uznElSTcqHy50A1Yj1rj4fVi6MDB+klG4vJfQ==
X-Received: by 2002:a05:6820:f135:b0:71c:5630:6084 with SMTP id 006d021491bc7-725d5425cb4mr1975273eaf.58.1797549225399;
        Thu, 17 Dec 2026 15:13:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-71dfa285960sm306527eaf.12.2026.12.17.15.13.44
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 15:13:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c55867a4809so140727966b.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797549223; x=1798154023; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AX96dRWqw4G6AYukD0IKXAsVJe9a4Z6BNSNiM9TTFnA=;
        b=F/6hdRnCTedY61taK49PiFQlhBbwNM62UzT17E+bgQoYrr2w7N2K1Pz0ASAq/x/XkX
         oQtfQRwB9rSHToIYPK8h0X5pLP1C9vlBMk0IYWCH+cOTS8pKGd2EVY3ZehM8E6tIKA9T
         xckWtGjVAhjv6O19kr21jJAlUX1/V+ohpoK3M=
X-Forwarded-Encrypted: i=1; AL+hErF2BePLJvS9ea8sLVIQngVaIVGJ19hAzVzZzGt1QIVDGmaw6Nrm+hGhmk/TQ4P7yThwFNRy5Dc=@vger.kernel.org
X-Received: by 2002:a17:907:da6:b0:c50:f0fe:438a with SMTP id a640c23a62f3a-c56a356a95cmr248597066b.8.1797549223711;
        Thu, 17 Dec 2026 15:13:43 -0800 (PST)
X-Received: by 2002:a17:907:da6:b0:c50:f0fe:438a with SMTP id
 a640c23a62f3a-c56a356a95cmr248594866b.8.1797549223336; Thu, 17 Dec 2026
 15:13:43 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214113203.3711275-3-michael.chan@broadcom.com> <179751803984.3147.2287249687915201322@kernel.org>
In-Reply-To: <179751803984.3147.2287249687915201322@kernel.org>
From: Michael Chan <michael.chan@broadcom.com>
Date: Thu, 17 Dec 2026 15:13:31 -0800
X-Gm-Features: Aa3M54qN7S5XARdCZfemMyvLe2f45euLkUM1vMKEQwIUL3kb2LQbPttEpHnt_20
Message-ID: <CACKFLi=o3=nFdZ28FWqP6BMcLbwsDK0dJqoSn0-QaGuOb-7t4w@mail.gmail.com>
Subject: Re: [PATCH net-next v7 02/13] bnxt_en: Clear bp->total_irqs when
 disabling IRQs
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, 
	pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000f5b8830662dc8aa5"

--000000000000f5b8830662dc8aa5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:34=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:

> [Severity: High]
>
> The commit message says irq_tbl_size is added "to prevent OOB
> bp->irq_tbl[] array access in case MSI-X capabilities change during
> re-init". The new bound only seems to be enforced here in
> bnxt_change_msix().
>
> Can bnxt_fill_msix_vecs() in bnxt_ulp.c still read past the end of
> bp->irq_tbl[]?

Yes, but the issue existed before this series.  I can update the
commit message to reflect that.  The separate fix will be deferred.

--000000000000f5b8830662dc8aa5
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCDkJmy9
jClKeQikzR/TslYPprUou+YpTrdDcPXqhH9UrzAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMTcyMzEzNDNaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQALrcdzQqX1LHXK9gppmSOQYs4o9pDLFBttp2sqrIJJ
BSKpeT2OS27py8bcb35JBDPXZkRGyPBUtgSbPTUFHgfuJZr6KyR+OIAw/4SsyBNakPOJ8UxLw7AP
j/0tmQc0Ve6YNrajbKyqOfFNWgBNYaPSgAL886P9Lar62VUwMgDyk1CsbNlhM9PtG32VQYx4z2sd
XI8rz5cVPtXiJfoCraN423NhU1Wg1CF4hJwnoUJUd6S66eR3sVqcSgxtuNUW3p0NuAoG8hzj5n49
AP3KjkZDJVQa9KcPCgRgV3tWkROPQMHxNGt0plIiW+nOMA7fpzwBgDqJk5Ntsvvz2R6kYDf1
--000000000000f5b8830662dc8aa5--
