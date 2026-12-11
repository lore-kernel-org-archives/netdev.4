Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948573;
	b=I1VRixxFg44OBp6IZ/WVurltoCj3Sz5q4BZU6C8EJkBGGtongRoVGiThalG6U8SJUgbl
	 ziICPClfhSCBl31hj1/a7rBng+fJyEa/kdOJzGFb5n93KJPNC+Q/DIk7ISaCsBGe9SZqX
	 ZKUqEO0G0e4APfwGnpEiD8usut2PD3+soojbd8CQlQGqdNFI4G6QpkzphtDmU1GoMBK/A
	 PSAVLDX7SUPtj0Uz1nunVrSjyDfQmvVqwQbOEPb3wEGCgcQ29OjmUq9BbSVgkYoO5Totm
	 BRCLiwfEIc+sBgu7hB7lsw/A6du3T3K4dmEmvd8SePxAX2JzvWlOJcHBetMiS00cwvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948573;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=PRQ/QuCx8CpNleWrcA05lnbbGjd5kAZ9Xcn0qW54VTU=;
	b=NaNiL2bmQYFwDzNru3jHX1CCQ31BNnnXOJxadnhhvZgPmaEtcp+XjhRFkN+G5nYsV/8L
	 LJHkLuhsbMXdqaiF4EFNDKzEdKXQSoV/CavUcJUx+u+0nIii33GUQSjzz5u+QjFr7dn6X
	 M6PbgRqDSfkjOTZIO3mVZeMwjhepo98rjMGuDN7k5rDwypUSjp0vcgOAdL6s1pXQbhfV3
	 RIw/3AL7SgeFe6X7czhKJmGpYZ2XcNQJYyGQiiR/K5ePgvorvvtNg8TzraXExyxeDEYOV
	 /9zbvccuTeC+0/nE/srWEmor1MjYIpvBwn/HgLxMi/ZgTWcgmE4+J80iiFRbri6Y1yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=It2EyaSK;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A27606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=It2EyaSK
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so190350a91.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:22:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948573; x=1797553373;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRQ/QuCx8CpNleWrcA05lnbbGjd5kAZ9Xcn0qW54VTU=;
        b=n+zD5RP1rOf+tx6tlETG9y0SKlifaBt3IbXcFgha3jRbs94AsqL1v2DY6UEUdBVV5Z
         7NF/2jMI5JURgpSxqGnx8vBaG7nocWGuDxlRFVCj/P/9frC9REsa9RO20NIkC5UT1g03
         2Cd1xx1oJYfCSToBK5IjBtOqC3W24pvGJYGB2jJglla2LXxhZKNlX6nc71GRjP0Ne5TR
         tDMPUzuzR1xi+xSoMLRGLLncwQjh48rDxVTuquYuj7F3ZV9qmsfe+Qh0eWM76wwKuv3P
         59ye+0h2QyBE4T9ew6yHDq2crIdJ69vd48DKylnhs78Hsm6gCE/xpJxT6/1fH2mj8i/J
         EepA==
X-Forwarded-Encrypted: i=1; AL+hErHnnEO+b8RgIJAsrZUpBYy+E87VprzJcgsm7JZZO7QBR+Z8eo5RqrFhML8jDuDk5eg1kyWFHvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uETU2SDmDAV8iRIoEKDuL0we198RfcfQOCE19ga2jqfqimtXe+m
	emhXjYDA6N0dHgZdRpv8mJDKK0QIka6quHn8ePHzGWe1763U9TEZAUtx7dklV1bFZUzbGsd/C3u
	/LbXEIMc/4ZUiI45egiymlOe4i5GJiDy8Uy6NsB4/QmP2XZCVPzfU8OUt2chjJVm+Hdf3DypVo5
	CkQObYRbXfrFkB1Pgz5kJFPFS/KcaG+Q+jXxOZAKikCWU+O8w/0jS+Z1cyHL7IuhsWuYvYWHvlC
	YXxYTpHzAc=
X-Gm-Gg: AZFdTZcZNuSA+cTOqRVHF1YVsjP/mWN5RYaTZayWO1D0TuMuqdey1Fu7doJsl//p3TW
	NiOfMy4FVpVSYm151HJNVLsGAkY8z/QQuEPJmsyNZX+oxc5Ip6disKB/r6iCuZceB3jCqMLN8tl
	CcYkGZkimfPMWUterpCnUia8xkofaaur096z+WDhTGK73IxkFKB1vtF8jLNe3Y7Udch8KmrzH+t
	2Mn5pMg5++pqHPZKUXzND9pcunf2qRVybwLrVrk5LYzJeZpIwMYPO6lZL3/Z4q8ztB9eulc5YIQ
	sjyaykUoo/Tu+5XFKhfsqkSs+WUJfJtO/YVnxS4UnRomqq2aFsCVhwzdDIh9zqOUuOCzPe2s4BN
	vi5tXGIIyMPdMxhTVIt9BsjXDf4loXqTqxxWseXeGFfLqZN2h4booBtZV66aho20Kv1D/QO+5gv
	+2ybDC84tPpa4p9vZi8NnXP1KSUAaGfWaMcFU=
X-Received: by 2002:a17:90b:17cb:b0:3b8:a728:4536 with SMTP id 98e67ed59e1d1-3b8ba6dafd5mr660379a91.13.1796948572547;
        Thu, 10 Dec 2026 16:22:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8b930439fsm286170a91.2.2026.12.10.16.22.51
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:22:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6ba91bdc511so284235a12.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796948569; x=1797553369; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRQ/QuCx8CpNleWrcA05lnbbGjd5kAZ9Xcn0qW54VTU=;
        b=It2EyaSK9nOzOJG136YQage7Aw4DxsjBauN6RLpeIuJkRNXuN4n9HnbSEvPOGLdrel
         9p4qDXzaFqKaU/Z2n5qm1vpV0ZsXsY1mXbdXvVKnOYd+zrIUfVj2lw3zOrjNCPTQMD+d
         K2xA3qDx+DRMY0FB7jFm4AzbrPRxykfUEbPqw=
X-Forwarded-Encrypted: i=1; AL+hErHayFY42LNOgfljYVZ7OJXo1sYbGTsVoJuoAwxFUhQFUJ9r6U7BgDUU+r/mB2otsTEVcoJGbJk=@vger.kernel.org
X-Received: by 2002:a05:6402:1f4f:b0:6b8:8146:a115 with SMTP id 4fb4d7f45d1cf-6c168f55625mr598975a12.2.1796948569552;
        Thu, 10 Dec 2026 16:22:49 -0800 (PST)
X-Received: by 2002:a05:6402:1f4f:b0:6b8:8146:a115 with SMTP id
 4fb4d7f45d1cf-6c168f55625mr598969a12.2.1796948569201; Thu, 10 Dec 2026
 16:22:49 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210165050.3047125-1-bjorn@kernel.org>
In-Reply-To: <20261210165050.3047125-1-bjorn@kernel.org>
From: Michael Chan <michael.chan@broadcom.com>
Date: Thu, 10 Dec 2026 16:22:36 -0800
X-Gm-Features: Aa3M54qK01-_HIOF1iuDoI2Lx7C6Hx0CuiiYcT7I7Xk9E_UQ3Lt0TRKZygt-qKY
Message-ID: <CACKFLi=sjZXDFz=M+BVFqiq7WGmScT99G1JRjhXYVNxkqh7Gpw@mail.gmail.com>
Subject: Re: [PATCH net v2 0/3] bnxt_en: Fixes for queue restarts
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Pavan Chebbi <pavan.chebbi@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Stanislav Fomichev <sdf@fomichev.me>, Ajit Khaparde <ajit.khaparde@broadcom.com>, 
	Somnath Kotur <somnath.kotur@broadcom.com>, 
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, Simon Horman <horms@kernel.org>, 
	David Wei <dw@davidwei.uk>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000002e8c29066250b19b"

--0000000000002e8c29066250b19b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:51=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel=
.org> wrote:
>
> Fixes for bnxt queue restarts, which upstream does when TPH moves the
> steering tag of a queue's IRQ, see bnxt_tph_update(). Patch 1 stops a
> restart with XDP from resetting BQL of TX queue 0, which crashes in
> dql_completed(). Patch 2 stops it from allocating aggregation rings the
> device does not use, which makes firmware refuse the next ring
> reservation. Patch 3 returns the fragments of XDP_TX frames that are
> in flight when a restart frees the TX ring.
>
> The test machines have TPH enabled but no ACPI steering tags, so IRQ
> moves restart no queue. All three were reproduced on BCM57504 NICs
> with a test-only debugfs hook that restarts an RX queue the same way,
> and are fixed by this series, also with KASAN, kmemleak and lockdep.
>
> I found these while adding AF_XDP memory providers to bnxt, which
> restart queues on socket bind.
>
> Changes in v2:
> - Patch 3: free the TX completion ring, walk the TX ring and clear the
>   completion ring only after the NAPI is disabled, and free the TX ring
>   before that, while the NAPI handles its completion. This drops the
>   synchronize_net() that v1 added per TX ring. Fixes: fe96d717d38e
>   instead of a7559bc8c17c. (Sashiko)
>   Its test now runs XDP_TX at line rate from a link partner.
> - Patches 1 and 2 are unchanged.
> - v1: https://lore.kernel.org/r/20261207163704.3826223-1-bjorn@kernel.org=
/
>
> Bj=C3=B6rn T=C3=B6pel (3):
>   bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring
>   bnxt_en: Restart queues without unused AGG rings
>   bnxt_en: Return XDP_TX fragments when freeing a TX ring
>
>  drivers/net/ethernet/broadcom/bnxt/bnxt.c | 47 +++++++++++++++++++----
>  1 file changed, 40 insertions(+), 7 deletions(-)
>
>
> base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
> --
> 2.56.1
>

--0000000000002e8c29066250b19b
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCD3RHQk
xIo/NeUwVLhWKFT1Jth7BST5mFM7m9S6pss54jAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMTEwMDIyNDlaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBAxid61UMBU5PL/0Kw2CUwuN0Ev+1QMqtRApOctAoK
WV9TFBtNj1B48zra674kNonrYTx9g9xirgSVvdl0eK431VTC9tJVUwbgzS/S3kPYMbSqorbMrPbR
VQxXGO5Lw1e41TsXrUs/azoGYB1CA2anw+zBQQpltA0eB1+F3PMtGLIUGUfpebRZS9LOZS/RDKMo
qnLnqlfCDS2F5+rkXI/Nwnohj7QBjpSuUWDo/SUz267KUPhip0VV1WfwOOnB6htUlsxb1uGY5e3s
553OxJH3oFh4x73MbPj9UbAFMZOqC7+xaruVpcmTiy/nR/+BD2xuZ3k1ya0NLoAVUCE9xCIf
--0000000000002e8c29066250b19b--
