Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757683;
	b=2nj4yG5nB52Xs2LSdpCRxid5Oppd5Bar6757tPjdSEVcLmI1/vu3APctAfEgw4hqhS5L
	 KbB1rOFF+d6FjcAy/tmRcIPEuSc+m/4rHYpViAI+act14zIJrx9E88wIWcvesWaG8oeLt
	 ZmfGlH5EC1bL3byQybbSUZCJuUAs0RSwt827NYgVipzHuU1Gj1sf4tuEV55Y6XcldECH1
	 jPZLyzW43B/Uxmm66AS+NbhncSCkPseIPrvIO99EXUGThuZzS0He5jQfPTqby5Y7b69GI
	 ax8r+MAfSvoHW8JvmpugOOqQ128nEleWbf3LLnZsbIsx7cYA/j5eZSx1IbwGgYvTkxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757683;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=f9mqdeg9WSE7af8Zql90wfX66NV7SyWZoR27Y3aTFcI=;
	b=pLy6meCvCzdUfnnMXD4uW3VNLP6UWTmIHSOVkZPqGz/9yn8qn8FuGOtjobE5+YxJp2np
	 hV8XAINr5AR88YiPXGPin9RnllzKMycLS6ZxPOAEQSUsxrZxfjXo9llA1wyRiFBk3WpNA
	 Ciix4cOGgwdTUw8B7x/s8a+cOfdOhfjVrFC+oYSI9YCAqaEg87URODDF35aQFu29Tp8tp
	 eGQnR/uTW4LCr63PoH/mzO33WRWjACQW6h7hNRnSiaL5AKIoaSa7Nznbi9hy8GV7l4BQM
	 CUNqZGVDnbJKmAPCNleUuvJOvxZYj58b+6SWyuAIFn3/tD2GW42cbFRPfcW0FItzWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cbajREcE;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15499606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15499606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cbajREcE
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso1581569a91.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:08:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757682; x=1798362482;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f9mqdeg9WSE7af8Zql90wfX66NV7SyWZoR27Y3aTFcI=;
        b=qUrQ5/QlCbPOUVrA6gz/tL2SXwQa81Ifa96NqWu6A7QPXh0VkRLtIZvmHHC6n10tly
         uIhhEgYva1Y2z8fQiTUY0pnaGq6F8gFAUaagF7gkhxoFNHqPstU/rymLbvxkcSToxfD8
         6tsWwYIvKeRLmxwgAPphrmFF3qeimuY1iuwGyja8f+aaUq7a/Fly2ep8AhW8IjpVqxGd
         0nULNRh+ZcXzfxp5X24IaOwaHzI5lOBWaC0QH0T9NEmSvHAIRWgjrO/qB4GL5AL7p+Bq
         kqAzDd5cF0EVe3CS6ywWIzJZMP3KQq0u+T7mSRbxPnZiYpAkAXlnPgMPznClPWB55wrj
         XTWg==
X-Forwarded-Encrypted: i=1; AL+hErHUtPUlW993SceUnoG71HDUbMHt313B+tpwEWpmJNeB+t2Ko7zHfGoRxsq4jAzMK2O5mpg0zSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq4e2bLgaFNmD2nbcrrCKLAnKC1tT/S5df39pCSRf0zjscRf9L
	q8yGlrVdtPHIb1XiDMeELqWwXmbaI7LM8lPcYUDC8oGmyke9f+SNTXjQw4t6Ym7oWIJ24zLeFlv
	7lHdBhclE20KGhCvmVIzx/oT9JahmLp7ItThxHZHx2AfhHUB1+Ze291wT0NV5mwX/c/Y5qpPWL5
	FRMzFmBhu5+8piRkWXxCdtnGyh+oDUgT6GUDsO73YayIzd1H7VVrYAyaqtiGxTIbOmmnFj5rKzO
	a/GzMnrSgo=
X-Gm-Gg: AZFdTZeEB1NjInavkwyXJorvBHQ9dHVsS6VAQteQf5khptw8p+aSwShQ67A5l6go/0C
	/1AV3bm7DoilhD5pTb1tbBu7CIoyIqeYd5Wr4EYcM6/ICyPHQcFE1OyZXhVkJoxNe//hle7RwW0
	B8+wRJr23A/XDmauanNy4+Ersp+1vL6TlE2cjGpTEK06oLm7zqBHIfvB/nl58kVzcScXNoeCc/U
	1iDbrGjd+fMvg4/up7f8WMQTp53qoWYaOotXSO+3PR2sOHMxYB2nFYMFq59T5x20iAbQrzVwhyl
	6nTiJ4jv3KEREnhj+vYU3RehVcAMDpxl7BBNfY8kPjG+JBbD9GJEHhfI5ULYrTbhDOzNg2vxPrq
	K29aA3rOsUAyZSaDyZAA+r7n25HChzPNIb/phL6+bhPh+XZ3hmrle3e4b3lwBD/5YpB43YYFN8l
	SgJvyFY+mDBmSWzSDxA6HdCVDu/G56TPwVeF4e4+st4l/kEvcR
X-Received: by 2002:a17:90a:d2c7:b0:3b4:691:d073 with SMTP id 98e67ed59e1d1-3b9b42390b6mr3013590a91.55.1797757682136;
        Sun, 20 Dec 2026 01:08:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9afd95b1fsm2794447a91.0.2026.12.20.01.08.01
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 01:08:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5613042970so146982966b.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797757680; x=1798362480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f9mqdeg9WSE7af8Zql90wfX66NV7SyWZoR27Y3aTFcI=;
        b=cbajREcE/7o1lmv7XlLOcfAbIJQRx0y2XaFE9X9qDaRPObKKjXKNh+6oce4NP1BivR
         4AV5XiIXUW96sV1XA7SSr/hgMKvf7tQJbcl3VE6APPQBTkIvVa4qCwgbaxvA/0KJmF4t
         kFxurm1ZtRwJYj6aF+NvMLJevekxxOZb5MXew=
X-Forwarded-Encrypted: i=1; AL+hErFn219429P1xzWsndWcKPmhyhkhLA5xjxedsdAL3W9685D3UWowy4KrZ6H9q0S6kjWDthxEPGM=@vger.kernel.org
X-Received: by 2002:a05:6402:2807:b0:6c7:12f9:dd25 with SMTP id 4fb4d7f45d1cf-6ce6320d365mr1738292a12.14.1797757679987;
        Sun, 20 Dec 2026 01:07:59 -0800 (PST)
X-Received: by 2002:a05:6402:2807:b0:6c7:12f9:dd25 with SMTP id
 4fb4d7f45d1cf-6ce6320d365mr1738270a12.14.1797757679593; Sun, 20 Dec 2026
 01:07:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218041645.3889945-13-michael.chan@broadcom.com> <179772804994.3147.12803229447067041820@kernel.org>
In-Reply-To: <179772804994.3147.12803229447067041820@kernel.org>
From: Michael Chan <michael.chan@broadcom.com>
Date: Sun, 20 Dec 2026 01:07:46 -0800
X-Gm-Features: Aa3M54qGeGXzBgSKkNAm7DQyfSY4smntGZhLjrrpCz_HiQgkara_vEiF-foU9qM
Message-ID: <CACKFLi=5N7Q6TLU62rNnrLaOyijPEp5HENgMh8_i1Rc89T5-3g@mail.gmail.com>
Subject: Re: [PATCH net-next v8 12/13] bnxt_en: Fix ring accounting/validation
 when rings are constrained by FW
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, 
	pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000ed69f206630d13a2"

--000000000000ed69f206630d13a2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:54=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:

> [Severity: Medium]
>
> By this point bnxt_copy_reserved_rings() has already stored the firmware
> grant in hw_resc->resv_*. bnxt_adj_rings() can then reduce three counts
> below that grant:
>
>   - bp->tx_nr_rings, through integer division by tcs or tcs + 1
>   - bp->rx_nr_rings, through the new combined-mode clamp
>   - bp->cp_nr_rings
>
> The commit message says:
>
>     Any leftover rings after integer division are intentionally left unus=
ed
>     and stay reserved until the next reservation.
>
> On the __bnxt_open_nic() path, nothing reserves again after this. Only
> bnxt_set_dflt_rings() calls __bnxt_reserve_rings() a second time. So whil=
e
> the interface is up, the PF holds more rings in firmware than the driver
> counts show.
>
> Can this throw off the SR-IOV budget?

Yes, but the worst case is that fewer VFs can be enabled.  The fix is
kept simple for now and can be improved later.

> [Severity: High]
>
> In combined mode this clamp now applies even with no XDP program
> attached. Before this patch, a firmware shortfall that only affected TX
> left bp->rx_nr_rings alone. For example, with 8 RX granted and only 4 of
> 8 TX granted, the old code kept rx=3D8/tx=3D4, while this drops RX to 4.
>
> After this point only the default RSS table is rechecked, through
> bnxt_check_rss_tbl_lost() and bnxt_reset_dflt_rss_tbl(). Two kinds of
> stored RX index are not rechecked against the new count:
>
>   - non-default ethtool RSS context indirection tables
>   - user n-tuple filter rxq values
>

Issues regarding non-default RSS context and user n-tuple filter due
to RX ring shrinkage are deferred to a follow-on patchset as indicated
in the cover letter.

--000000000000ed69f206630d13a2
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCBnSBNa
DfTFuWrKx7Bkio5ddAOdERGwLOehZHkJFPedsTAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMjAwOTA4MDBaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBh4qFKjNXV8AZw+kHRsaNBb3EFFHwkvQQ+HV+JOhT3
e9/SPqTpEhRY215qmp/hiP1vQB7kIGY3aGyTYqRL+M/bYe+8i0vUSq1bRqrdGqKU/E24TxFwmvhS
nnXelEDI6c3kfFO4DrHpB9dgTND0C5GYKwwTspl6YQCulN94fHj08iJKBpcC54kazrpyRg7CNMsi
/SHPkFhkw6DPvoxAP/SAtOrGUGk1Harfah0f1uE9VDRb8oqeqFuseLAq9rSoS7vnLlI7aWrYkT5o
nNdpFlyRMhkStyTqGhm1HL0twgAmznVmR3DVV8jwp4Zh/MJxFC5z7Ft1S/lyBlrTKg1DwANq
--000000000000ed69f206630d13a2--
