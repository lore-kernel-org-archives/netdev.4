Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152601;
	b=slQu1NPil8zV+a1kc3M0gTqtejnI7us2BtBzBnMSUJKeqHvEJkaJcvTJR539A2Rv5Vpj
	 L8qT4fv+gV3DAfGuv/BhTBKQTWOlupoV3TjgBJVEQ9ZVLNEATeQWFUSk8Yy3ADiYJUifY
	 4IM3b/HnrTqeuLAObQyxCLFDnJButxed9gy8FkZZSIUGH7MNeCrT4s1crVwT8f7CWf/ph
	 +21o8RICXU/zSiJJMW9Zu4FB2xx0IhtQfdvGS7/Y+ZEwUj7iUewWkePlr5KeIVof5WYE9
	 xSzwBvNcbSehB31pNVanWcbIyBRcWWAEgbsD8q/KHlhLWu2qcs3BXv6solxTqtQa/Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152601;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=gVX14hKudahI29pvkFT9N2OAWe5wJGaFWiGn0iTUuPQ=;
	b=TGZRKBpocl0d9bQz/REogy59mudOUprGTes1MgSN5Z23Ns0PU1qQ0jRZB6F0Ub1nILDk
	 GDKb+AvXRnviGgERj7Yomt8UoLxgw7qKBil9DptnS5+Ke/0fBDhbTxDUijo6NUss7AzsB
	 0ma5ZgogSde4A/055EwlWX3PtWDplMtNelyh2+ATosSd3YjvBmOEfsucL/ep6EjVQk2iH
	 buZt7oo7qTHovmOgUVkvsYwTmvergN4lsSlvJ+1U9ovU45t/xFesQmulU71bdqnDA9dsz
	 DRYTbHJvb2g20hovTf82hrdv2WKITopBHJAj/OngjomchQhw6McJeXRvh8tOpRUTvyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="ME/f5Ow4";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059F0606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ME/f5Ow4
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b413997581so8368530a91.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 11:16:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152600; x=1796757400;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVX14hKudahI29pvkFT9N2OAWe5wJGaFWiGn0iTUuPQ=;
        b=DAPtjubYH53u+CoiJ/MTZBiuVGT9vP5bugKXYaaHkpYJW+xeOejmhRFtfxi9COXPHj
         XbibC2juH9xQsKpdYX1vVITxFP2j/lmuUn7hbrVMO4MUNZ8GFdgxj2ImN7S4vLgjpmaW
         mt323CHMBiwWfrmnYoSSmiFipGUJAu87OvcFu8KMkSA/lTHAIz/rWNyEUVkuJ28x77op
         u6HtoRNK99o2875hyH7I6iXrvVVkgLOTkcA7Eb/StPJC8cmSaVb1IXptdBDDHmZorqeG
         J7yD6sL9Zjami4BxsP37/+Qs+uojNXZgb3kwWVWG4jeuRi+em0yj9LC+0ixw9D1lymS0
         kFyA==
X-Forwarded-Encrypted: i=1; AL+hErEI+tmaLNbNtwjFeYr353WzQRmC55QtY134CfMD7WRrC2M/zHxyMn74jjpLEIe2+sa4mtIn6UU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+7/VJ9Gzvia3GOghCA10XIZvKj/fxlCSLmG9+oK4dLiR7nY0g
	5mEZ33/yf+fV5mcM6m6mmm8k688G7m6azYDPyTxa1VCbQotfCERc14XhldNQstDlKmXmYiDBvY4
	okbupkgjQhl5HOZF63WieApt+8GtfZwqK0KAruhrkulQOTI4g3f1JxQMr3XwdRUikKrv3AMEHZt
	NU/SFZM2/c+mdtV14ixgX4Mnc5G7viWEnQbVKl0imVuJ36fK3EY4OYLD6ouCCT0N7iAyNs4cayR
	F/pGXaixnI=
X-Gm-Gg: AZFdTZeXK+WM+Zr9EvoALBWm1K+eJ01WDEsAs1ydLCkAGgRJqcstiyD+1U2x5JhuxVs
	XM6O9MUf+Ak8VKoFqTQfiro/pAGntJNnVTTr0gFW8ujjHcEnQOCCvM7t+ib7qMPm2bvoV/yW8l7
	o0zFSNeItKh7jO/uutiW1PhC41AIEw6pCotLcsfQGPp7vydUiG9AwWmLR8vLVUNTbwy2T44ZuFC
	DqaXZigcwBqoi39QifPZwmks+o/Dv/WHtH1LAOSVLcKhxWAdr+Hgg9SZ25MP6Hyj6QHUsT1PsW8
	uxpwXH/kwLliFu/482U8F1qXSEE6KwpyZLFXbjZ5E4Au4PpRBj1LSdR2Dx6z5gzxDevfX1qDfGq
	ZbeSv2U8yw2y8eP6XilVvhKkRBoNMU1/QpJdfnpWp/bFY03SV22I9PqRuGxGl7TwXVyG0ALwebq
	8rSskpSPvlcsRA5mcxKxTQ3YLAyxz5x8lvmj1bLA==
X-Received: by 2002:a17:90b:4a48:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b41c987b44mr35136205a91.47.1796152599853;
        Tue, 01 Dec 2026 11:16:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b40625d66bsm24095811a91.4.2026.12.01.11.16.39
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 11:16:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c50549f6cf1so880976366b.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 11:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796152598; x=1796757398; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gVX14hKudahI29pvkFT9N2OAWe5wJGaFWiGn0iTUuPQ=;
        b=ME/f5Ow4plWiAZ+YOAIMs3LU/x0KDhJBW7bdBBaLTU8BiRR35Qf9GNafhROcENCGT0
         FuoaIiiEBdQoxiWrHm/jEpHujXiNVYUUn2cN9bB1TtPtnH1cANQCNwKbBF098G3m04DX
         sJfQADRs8jM+zGOcyfpJT+hW+fpf21jTtuy+U=
X-Forwarded-Encrypted: i=1; AL+hErFc99LNSGsYDhNhJUNPwnq1n7XPsBLcD126he4r6RB5Emwikbb+6Vu31xTceNC5BvYYwdud1DU=@vger.kernel.org
X-Received: by 2002:a17:907:c491:b0:c25:91bc:ff55 with SMTP id a640c23a62f3a-c513ab0c6b4mr2987014966b.23.1796152597880;
        Tue, 01 Dec 2026 11:16:37 -0800 (PST)
X-Received: by 2002:a17:907:c491:b0:c25:91bc:ff55 with SMTP id
 a640c23a62f3a-c513ab0c6b4mr2987013766b.23.1796152597531; Tue, 01 Dec 2026
 11:16:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201030158.28732-1-narcisav.kernel@gmail.com>
In-Reply-To: <20261201030158.28732-1-narcisav.kernel@gmail.com>
From: Michael Chan <michael.chan@broadcom.com>
Date: Tue, 1 Dec 2026 11:16:25 -0800
X-Gm-Features: Aa3M54oPoDWYVIk48LM8l42miPSgu0UoDSNgDT-yF1fvBu6jQjhuI3X9RMz_7yA
Message-ID: <CACKFLindy+9g6Wc-8PEkno1R9vYiN4iv_EyY_U3VqNUF8T0img@mail.gmail.com>
Subject: Re: [PATCH net v2] eth: bnxt: split TX buffers that don't fit in a
 single BD
To: Narcisa Vasile <narcisav.kernel@gmail.com>
Cc: Pavan Chebbi <pavan.chebbi@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Coco Li <lixiaoyan@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000093f3f60661975d39"

--00000000000093f3f60661975d39
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:02=E2=80=AFPM Narcisa Vasile
<narcisav.kernel@gmail.com> wrote:
>
> The TX BD length field is 16 bits wide. Since BIG TCP raised
> tso_max_size to GSO_MAX_SIZE, skbs can exceed 64KB.
> A single frag can be 64KB or larger, e.g. with MSG_ZEROCOPY from a huge
> page or in the case of a frag filling a whole 64KB page on arm64.
>
> The driver silently truncates the length of these oversized buffers.
> For example, a 65536 byte frag becomes a zero length BD, so the NIC sends
> malformed LSO packets or stalls the TX queue.
>
> Split these buffers over multiple BDs, at the largest 4KB multiple that
> fits a BD (0xF000), so that a 64KB frag (e.g. a full page on 64KB-page
> systems) becomes 60KB + 4KB rather than ending with a 1-byte BD.
>
> Splitting can add up to 8 BDs to a GSO_MAX_SIZE skb. Raise the minimum
> TX ring size (BNXT_MIN_TX_DESC_CNT) and the point at which the TX queue
> is stopped, so that a packet of the largest size always fits. With
> MAX_SKB_FRAGS at 17, the minimum TX ring size grows from 19 to 27 BDs.
>
> With CONFIG_MAX_SKB_FRAGS raised above the default, an skb can need more
> data BDs than a packet can have, either because splitting added BDs or
> because it has more than TX_MAX_FRAGS frags. Clear the GSO features of
> such skbs in bnxt_features_check() so the stack segments them, instead
> of dropping or linearizing them in bnxt_start_xmit().
>
> Found by enabling BIG TCP on a Broadcom NIC host.
> Tested on x86_64 with the tso.py selftest and with tcp_mmap sending
> MSG_ZEROCOPY BIG TCP traffic with frags larger than 64KB.
>
> Fixes: b6488b161ab2 ("bnxt: Use generic HBH removal helper in tx path")
> Signed-off-by: Narcisa Vasile <narcisav.kernel@gmail.com>
> ---
> v2:
> - Remove the check in bnxt_start_xmit() for skbs needing more
>   than TX_MAX_FRAGS data BDs, as it can't trigger (Michael)

Thanks.
Reviewed-by: Michael Chan <michael.chan@broadcom.com>

--00000000000093f3f60661975d39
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCCFsXNX
eOppWkGmptjG0KfatqXx+x4zuXA4EuQkVF6bFjAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMDExOTE2MzhaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQAS2x9ejULvVanoExKo1BHuzZJbaII070xy0jbZLPF8
l39wKor55lT/gX+TD00TBS1xOvjbkjdTGIo5604scG+Qq0cNsv9r7iFJ1p8rTzEUzEOldjOxA9Gq
XOKKjFe5kQy/LQjx+HmC/DSNXLUsl1Oeh7qsflL+EGv4kf4q/aVzWMDk8LnaJnV1SA9I23eClgSm
gADHQ8D4l3IVHoozaZdKBx1+GiYV3Ec+e6dHMu1DZx5AleWxA06CEOuOvw8EUrJH+Hyw7MjNYyr+
TMTCV6FRZc0Jb+J+1z7y7WVuTui2vbANXMchuOGBxtG96sC3c2nAWj34HdHAZ5Odbt6iviiY
--00000000000093f3f60661975d39--
