Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756758;
	b=AhXcSzUy6CwaTnMnNJNnnpDCACYRGmI+T+b045K047mswxk173leHgwTpwlxXqkxFfXJ
	 b3jVWetjNUW9kqOTLti9Q10eS7HEqh2nzBSDcQR+N/UL+f4DmRicZJWts3wzKWckBWXdY
	 6BedYbba8p83QDYaYQ32agrTkGIVf0gYbYC8qwHwidTEzMN9lxU3Zc6Z06nHDRVdQzrTa
	 L4AKWamtHvZWLhr5h5Mf2YSQr0qO9aZBaYCebM+lwLw/EGJCrGA4QkGziCzO2yq98NFs3
	 5FdUI4mvK38ndrZu50/9VT/qivEANroTslG0CmQsFaBjP2H2Z35zaKb+e6IouqnPD9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756758;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=zUICzuVGSRhyL2n99f7ztUVrcEiRdxYqhioaAb6EPgQ=;
	b=Tzuu9UIAIebbQj2B4mgk7TAhkP260XAYnfUG8AIM+SAjZnvWGRjEODJqSh9ZhbwVa7te
	 mZfewUwBTM+41S4+a2JqeG7qRM5Z13gdVLZijEcTvilZ1mAn08mmJYoXbKhswtlFQV2dJ
	 AKP1/j8ryqDQ+snfPVJZW2LW1B3xtl7ErGLRStdHloFHxLAE1C2V4fZTi4GwAFqu9IpiR
	 v5y08nv3hxPCMyjM4a+0TyCWLkJ3vI+uEZ7y+2GOnkMyygbNpfWI7L3qwHD84+Csp6K+y
	 eE0BOhT4X1mVTwmXBVdbTlJ5oBwwvKA9pjwg3FGPQVtJbsMu5Vsq5Iv55YW3rItVAgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="F/H85oR6";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BE9606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F/H85oR6
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1018319a91.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:52:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756758; x=1798361558;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUICzuVGSRhyL2n99f7ztUVrcEiRdxYqhioaAb6EPgQ=;
        b=2qlhotqJTImWPe33PS0M9kE8XpqJX6XJL8Em+rletMaGAHH2uixnr6yd4tfD+s0DyL
         e//Yk+Rs98KNh44vLici+YVqx9FRGSN9DDcpPw87Bw2EO7HU7BDm020ey49iPo3aVJuj
         mi5Mi3umj8XECvoh6pILANXkNykY04U2mFODskZTLENp8BIh5mW6L/B+OeyEwXSaQny7
         GIdTS0QTwyc6TJz6lIVC7hFbEQAfPi3kfOvO91ltS4Me9lNy1u8qj2FwfLfChAnwhSut
         yYuk6gEsApZj+rugL7EC/T5jpaFFOA5KBG+xQ6gZ7wC4JE0K57UAk8t9B0GcEqoF+S3A
         G9jg==
X-Forwarded-Encrypted: i=1; AL+hErG6j+29YGWgJdS2sqQ0RSNjzbkFf8TyxbgYIny6BHnDWhwRtUYlBesR2wAd1C5guRK46pO6wsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcQXn0Cgq2yOium0nqrXrFTWWE60JY5872waoxxo1++xVXgX6G
	+gbL3sHI+KE+/lImB+fUOSmGNTlmDhOVVsBKrKW9HpTKM0F5HMjIgyJHisproAYubPzumHiUIe9
	2D8b8mHyNeaN8zIMNZHMnV00108fKkv79FcHv/0ToHC7EdfNxCUilYBwWre+9RRfzCqGHvsm3TN
	M9agQ2P10Gc7nWO5nrAiDtS8E/KumiquCMowgFKfWoNdt62CUMdY6r5zJxMdq3j2jP8Ezdg6wK/
	egK8OemOgg=
X-Gm-Gg: AZFdTZeAWM0SeLEOTyj0v0+5RPx/9Tw8/BdU4tTfcIoh02EXtIqTMpqiCNPRW0tc0Ld
	WSvI5lzIGDErq70NPO4ca/9rCyKKCWg1BerQDfdD618j6c4wCjO6nFidhQkLtJIMJpO+BqJturM
	uLJFfQekgWlJsRl5QQhaAIvG6eENd+ZzpryRn/ABr/gCdy9Vh77djeBH5DK0a2muyBrh5YgAk73
	BsO9MnM/MrL+Z6r1YckzelpL2B7SEgrRC4tkh2l2ndJttlYwyPdeU2HFYkacE1rBonI53qqO7Z/
	CPjpa7U9wx5YRsipC/zpRzOl+3IQSLqfx6WnY2D/kVfmeOxFd5cwM7E10pj+Hqe15XVJ/NO+UuW
	fo6eXXDA5OcYHMzGwCi6QKo6wgaxu/6iGR0bEeIgwF11+lKxBAdMcOPZSZs6Pypg7zu7ZGLxNQB
	2f+zvei6IJ7XJvFdh83T7M1rCGulNdk5C5FuMfic7V/LX93Q==
X-Received: by 2002:a17:90b:1c0d:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b9b41e8349mr2358506a91.30.1797756757529;
        Sun, 20 Dec 2026 00:52:37 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb79f28b78sm190539a91.2.2026.12.20.00.52.36
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 00:52:37 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6cf5b7d4795so240022a12.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797756755; x=1798361555; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zUICzuVGSRhyL2n99f7ztUVrcEiRdxYqhioaAb6EPgQ=;
        b=F/H85oR6VwZDCVHau1qLECCY3BdG4tTbe4+7n6xr/RIRH8/P2G4US/RJg++eVA0ocQ
         GHgGtfRMvOsouF/bLueJK0O6BLAqr6+CSNmgZPJcH8LxnP0PMykhFnLRlUyqpT2c3ux1
         RacOp7YZJGaO4kpaoM9+5i0i2ioAFdssWvXG0=
X-Forwarded-Encrypted: i=1; AL+hErG4tGxKxt8zAagOBb3dfMB0DwK5R71DnfTmHh4tDvUgqC9ApqANxHr46JGXuylUqb/iBPkdFeg=@vger.kernel.org
X-Received: by 2002:a05:6402:909:b0:6c7:56ba:4bae with SMTP id 4fb4d7f45d1cf-6ce641afef4mr1656952a12.29.1797756755329;
        Sun, 20 Dec 2026 00:52:35 -0800 (PST)
X-Received: by 2002:a05:6402:909:b0:6c7:56ba:4bae with SMTP id
 4fb4d7f45d1cf-6ce641afef4mr1656943a12.29.1797756754874; Sun, 20 Dec 2026
 00:52:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218041645.3889945-10-michael.chan@broadcom.com> <179772804770.3147.5145672679741929933@kernel.org>
In-Reply-To: <179772804770.3147.5145672679741929933@kernel.org>
From: Michael Chan <michael.chan@broadcom.com>
Date: Sun, 20 Dec 2026 00:52:22 -0800
X-Gm-Features: Aa3M54r1iH55WC8hbQ3V-mbke1xCs3Frvv5vn0qHuAjodJOw1Z3-itkSdgdxzu4
Message-ID: <CACKFLim4P9_Sic8q+RFr-WU4o0zYy6qnNo6udCY88rDtYmn2Pw@mail.gmail.com>
Subject: Re: [PATCH net-next v8 09/13] bnxt_en: Rebuild the default RSS table
 in the reservation path
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, 
	pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000d00e1106630cdcbf"

--000000000000d00e1106630cdcbf
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:54=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:

> [Severity: Medium]
> bnxt_set_rxfh() sets BNXT_STATE_RSS_TBL_PENDING to protect the new
> user table across the reopen. However, the reservation done by
> bnxt_open_nic() can still change that table, and nothing reports the
> change back to the caller.
>
> Case 1: __bnxt_reserve_rings() can fail to get enough HW RSS contexts
> and clear BNXT_RSS_CAP_LARGE_RSS_CTX. bnxt_get_rxfh_indir_size() then
> shrinks (for example from 512 to 64 entries) even if rx_nr_rings has
> not changed. bnxt_get_max_rss_ring() only scans the new, smaller size,
> so this check passes. The user table is silently truncated, and stale
> entries are left past the new size.

This is a pre-existing issue since this commit:

51b9d3f948b8 ("bnxt_en: Use a larger RSS indirection table on P5_PLUS chips=
")

I'd like to defer it along with other pre-existing issues.

>
> Case 2: at this commit the RX rings themselves can shrink during the
> reopen. The pending table then no longer fits, and
> bnxt_set_dflt_rss_indir_tbl() quietly replaces it with the default
> table.

Case 2 is fixed later in the series (patch 12).

--000000000000d00e1106630cdcbf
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCB4efmI
UuMnbsi6W60G3JK57JJwA3pemZQjDTuYAzwMijAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjAwODUyMzVaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBqhGrsL6R7qxdJmlTr2pQADc43uk43AfsjVAM8Ajtz
ybXsL4YUD5aZ5a4X6rLHqexSPdgr1Jdqgdi0fS+OBXRxbXzWE3uLViIUN98wbFKPjWGoIxABUX/1
WdAZuDNftGZZEKlp4nJvqpqNLbOL7NK/sx6IxGY/GHkUUYVh75pCdlT2nej0qih0j1kW/xNJYqZh
91hZuTNKE//aEB+qpUUbXuvWBiWl3VenWdfbY9144oPX7e9i0E79dilxjXKyyCOc+546IraNSbJZ
sf3C68EHqXH8VpLlFPmynjABw0oYmc4D0Y1TlcfMgE+Sv8bH7aRb8LWd2y3b67IcQ7agKvBD
--000000000000d00e1106630cdcbf--
