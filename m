Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755671;
	b=RwsVnZa00MwgXDR2nepQ3FCMfafUh4FRkOCG8mhRfzyuuryzlhTsrVhfaLqP/+odXxxC
	 wXsXCmJqEV2sdy1Kl4en+0pAStXRrlvTVt5W/M5n7P/Jq/BcLN2pK3yHU2JDYvNfVSrNq
	 TTYbVNszVWnDVid9Vdui8oRuCJcU6s3dZfqrutTaNF0cLOcuEoswEeOoRaFBjbK23Fbh4
	 ksUJoz9DhdL8pG1GhCT4Dus5bDEMzzQBu6JnHlifE6t+hl2snDZKC28J9GIzwajsW3fjk
	 95bI90awAwi/Zaeb+CvRJi4q4WmjqrFoCVRDiQVahw50lUf8/lToZY+6KeVt2jJCaDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755671;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=GitpryIrYEtaAj9Bqs2C9nAE7RnSPtUBY30P4183EQc=;
	b=5ihsaadhoI1J1jgk7m14ltG5QNQDVfwTG3iSCGerQJKsxJ+7KlnwJvYt3cm9slXGMcpg
	 3x/YnSJSDlNUeMLnklzMX+85xBW897nDYmhwW9mUNCKCdgXcORnVvCYNwsa13JiOeTgrf
	 no2RRvujoZTTVcvbQL+G/E3trY5IMn7qWHpGfyUxJPcENe/aNJyJEus5ezKy4HgPzly7s
	 QP4HT/r5T246sYgdnDn7M0b+z3XqjalLNlduGBMhBTOhUEA+iiXw8c141qfkhTh5jOKyd
	 CwI551RXlVmhTfVfCa9igv13R5grUm6eTTL+dr5hrUNz1cdlSK/cmdUnDXj0UJ4orCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=f5Rci7wP;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4D3606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=f5Rci7wP
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso404152a91.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:34:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755670; x=1798360470;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GitpryIrYEtaAj9Bqs2C9nAE7RnSPtUBY30P4183EQc=;
        b=ANBfk3tLzXYwSYBJ/R2X/BEpn8Rkz2/ZTMmL5r6MDUHHUpkA51WXvqhIHk/f9wOSuf
         xw5c2rWGhqbDuZL0XkcBaeZVZpTFyKFa1bC5siJXTpHxWXSIHhkL5lI6nTiyXDN1YUuf
         8ag5upcs6x0TCYNoaVGUngmkA/H5/gOh6VKvOLT0GyGcfXob68tRx2RLhRJf7wy+I5TL
         1SFMimvTpE0abZNnyqfqiYgd99QtKwE5vT6xw+2Ssa9BS7W8dkfqpztILGHbT1VwOuaD
         AT4A1Xng2s05WcnfGHBzZT8ks5XF3o+kGNkqn9+9ctOcQBhjKIktXpMH6Pd+LvdL+29o
         FpLA==
X-Forwarded-Encrypted: i=1; AL+hErGyViS/xgxUMBaEoLw44u7j3i2RlIiKGH/KOqypsjWapx/yuzSdlT3SaqxY8+FbwRdEcE2k5iU=@vger.kernel.org
X-Gm-Message-State: AB4q+uETWqBwFC+8nFEHnalQ0QeeLyp9XtvQJbQ9GpX1ocK/RTDGGZ2S
	O3r0/LfP7VpS5PL7BhSFQJHvXd7gvgjsO4QAtlR95+/GkyekS6cbAPKZ+m0n9ZhY0btmLmfN1Wq
	PmKp5whZQF+dyFgJ14krFaAOrMTjOPOo/jcuJM7D2HGdUWvcBSnyKRW3pYFvXTaVNg2Kg+EfUx3
	4/MdLWt5t1lyeZTo3zOG3JdSzAlC/jEyyM9ekeVkST49LmNY7NjVeCZEZAjZTHS1x4sqnRoQOCQ
	y/z/+Z5csE=
X-Gm-Gg: AZFdTZe0ZnCWwiqVf6xgBR0uIDpMdsLtIlsXuIXM/5qstyyqyrGvPMuKgxxHm6diT9p
	9CATnGPtlZJqPIFy16Hfl2UH2p+qdVJOtkMhE1HYiEB1P+5XbP3W2xFerV2mz1zl0LUAN4dumiw
	EWSPlMOALe6u//Xsi4DPcxnDTV+L+GieqW94Ou8Z0nARREn+xeIIS3zBXkn2LYJFjXEVVHb654u
	LtwA80n2XMEMI79yMxAWWVc0kIp2QxLZ3w9SsOLgQEGqpCBSYlr7l9VTARv74q7th6G7MmSKsl7
	3Cl8UaUmQRZnSGD2Vfi6SJnCLgsi9E5he9zU03Lp/+E/3qdAN0wO7tNhiZ3xornKH63vGqLhWtu
	f8i3slQlddizfYvapZapfB5F8ffUZ9U1ehuXUvN0MUSxwkh8vg4tFPSHSTC28KVD9Ce215XQ5hk
	0vPWYn4ftPi6q19xllimgGYcPvlCU2WEUgEkYWVDeQhOvGqA==
X-Received: by 2002:a17:90b:274c:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b9b6922367mr3145083a91.45.1797755669704;
        Sun, 20 Dec 2026 00:34:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb730ad631sm768240a91.0.2026.12.20.00.34.29
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 00:34:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5596c1c291so266631666b.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797755668; x=1798360468; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GitpryIrYEtaAj9Bqs2C9nAE7RnSPtUBY30P4183EQc=;
        b=f5Rci7wPuN5zvvQY2kcScvhNRAITuBFWV+wwwAGLQBxKgHsW1GwfEDJQW/RR5aHwfO
         pV7F1EjYFqRvZGsp/IBjnz6OVBjA7q5O4fsWgKxyuY1iFyT2hx8yA+tMG1+US5voz1Jy
         x+UDIJuneFfYRFRtmF3y43sqqa6ZVWUx/JlYA=
X-Forwarded-Encrypted: i=1; AL+hErFdQajavhvLi9HDZy5m5DYy/Vs9bEt8khaVdifjx2ZUEBz2d3UoLSKBQgzlc4Jx2wyHXIRBOgI=@vger.kernel.org
X-Received: by 2002:a17:907:7283:b0:c50:521f:13de with SMTP id a640c23a62f3a-c599c71ee08mr203331866b.35.1797755667780;
        Sun, 20 Dec 2026 00:34:27 -0800 (PST)
X-Received: by 2002:a17:907:7283:b0:c50:521f:13de with SMTP id
 a640c23a62f3a-c599c71ee08mr203330466b.35.1797755667457; Sun, 20 Dec 2026
 00:34:27 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218041645.3889945-2-michael.chan@broadcom.com> <179772804436.3147.13236060125174748692@kernel.org>
In-Reply-To: <179772804436.3147.13236060125174748692@kernel.org>
From: Michael Chan <michael.chan@broadcom.com>
Date: Sun, 20 Dec 2026 00:34:15 -0800
X-Gm-Features: Aa3M54prWm77aPrmuxCkr--5TUUCGnM-INvkd-gLM4ugbiuXmTQRHaB2r8I5tQc
Message-ID: <CACKFLimRtaWT3jzp1gH6U79LRnzKj360AeviEOzf1WZfKQHuWw@mail.gmail.com>
Subject: Re: [PATCH net-next v8 01/13] bnxt_en: Fix lockless read of
 bp->irq_tbl in bnxt_ulp_start()
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, 
	pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000fd18be06630c9b77"

--000000000000fd18be06630c9b77
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:54=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:

> [Severity: Medium]
...
> The patch seems to close only the NULL pointer form of the race between
> bnxt_ulp_start() and the irq_tbl writers. The race on the vector values
> themselves looks like it is still there.

This patch is only fixing the potential NULL pointer dereference of
bp->irq_tbl.  The race that can cause bnxt_re to potentially read
stale vectors is pre-existing.  Fixing it requires locking changes in
bnxt_re.  This is listed in the cover letter as a deferred item.

> [Severity: Medium]
...
> So the ULP is never resumed. bnxt_ulp_start() only runs again on another
> FW reset, PM/AER resume, devlink reload or BNXT_RESTART_ULP_SP_EVENT.
>
> Can this leave RoCE silently down even though the IRQ re-init succeeded?
>

Yes, RoCE will stay stopped instead of a crash when dereferencing the
NULL bp->irq_tbl.  The stopped condition is not perfect but it's
better than a crash.  This is also listed as a follow-up item in the
cover letter.

--000000000000fd18be06630c9b77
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCAiOGup
m7Jz8sUyiegUZH1jwD+5esUiXxO2tz8TI3+/WDAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjAwODM0MjhaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBKW3Cu0fKZHHqxblf35xDvSoUZpyERVowwB/vm17v0
oVKqsfuQaAAlK841kYPdg70FH0bUqWDnoMmjGX1/dgOPHS9ReiKxW0jaZJkWCbJRcfE/E5cb2sW0
LT0oJAP2wsCD0puFam5brAjPr23ypRfJaGF0/0FJw1lbALS0m8FOzGxvvtkkFFq8UETofgrBXEvg
HvGTIN+RFegNdJhBOUNJNl/Bvj7R+LHEv0kfP1E9TyioaZVSI1HdsfoUOlf56fyG0auQgagsgcWV
jF/n4Gr6ZedOLyPJmseTGOCEG0Lzb0vlyGFfCZE93fvRMzKHw57k+aliGMz1h0nao9zQVzlw
--000000000000fd18be06630c9b77--
