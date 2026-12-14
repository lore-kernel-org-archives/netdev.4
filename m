Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246726;
	b=MdaSlCeIRzIa8cxJLwQmdFjAEBht+t5TrjLgZAEuGY2jh2iBTxEI/yMolH3p/QA7QSg9
	 PsJhiknjjZ/HfWf2juiH0Z958GSWvCUW/KL0Rw6rW0ZsBIpqqLa+iutDZxcn8WB32jM6V
	 rx5vsPQWPIA2+YydTwtjNry/h1B2hiMS8uUKDlOMnoRWokZvZY2Swlbdbnd2XKkGQ+mNY
	 pUka9oclOZ/LfEN58KG85+aHvpzqk/9rNNYToriP03w560aF3LsBm3fh/2L05r2bwK43s
	 ZAWoaWxsD6UlmY8XMEvFmkMuloYJszd3mOfYQELxmb8wvqT8OkA2x+ssYTOuoRkx7PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246726;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=FlfWoEo9JkkdK+rDWEP6fZ4k3rHtE9cYmNkBw3O5zxs=;
	b=5NkFaUPnEYOtC1KQGx6sih1zmbnFIr3tLZN5jjDWDPaSTpi5P9J0g92tohEMW9upge9W
	 DFrgQzCRJerjxgX8MPGwIQKnk0TFJgNrra575cBONXeSmgfHVLJQJ66lLr3zpeOEOijyd
	 UF55aiPP/JrHTpLTh1r+LL8zq3LwD3fo4e+iI/FZaGcVlQgeRIJu7iTU47ddseAITqzaI
	 k6uYSD+q86dyE6j9MohkypebMyRCn9jbkRivx5ZajJZLnALoWhBLUASh15Ig+pkjYR53+
	 Dmh5ZtexoehPhY8TBLSO3DuX6N8l6u5p3A2Nqc35dsNJGQS9Pzbv2h9V5xs422BZAbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NgkFecPX;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C9F606A691
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C9F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NgkFecPX
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-3874cf7625cso3593660eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:12:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246725; x=1797851525;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FlfWoEo9JkkdK+rDWEP6fZ4k3rHtE9cYmNkBw3O5zxs=;
        b=I/SGJ97jlAI3VZneYQnfpb5MxJGBIFvaOoQZu9xpe/JkwAA1iJlVDEX0reNZIwikpJ
         CUrYiNMbPto8vYR3NOpkvgjdczr8vEI5m444DuEy5udCGzlwVzErVQQuP6WFFF1qax3m
         Xegba28F4B/pUcHv1Olg0cpTB126zEEjyx6yZd7hmdXrO5S4WFrqv1FbDYU3YvY/p8a9
         GIZ/UnVQjZWE+Yn2T9KBwtxiSrc046Q/9d7+2PTFYOJKix8JPcXrmm4EOVCNhz1SB/Wd
         0yhzeKLUeGSNt4IupLoB8BPWBQLLqH9OPeQvYhBTKG7cWFhD1w9SiX/6QO4EVtUsVZpK
         iheQ==
X-Forwarded-Encrypted: i=1; AL+hErGnjhJ/tniYkFINJ8ErioimUzyhNDyRPnlj7oFnApM9CIEfb3IkC/7Est51lVnB8ZMfcu9ruKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXOP8diOvrK3m/LuSlBMllw8ZapU51+tGdC5CRdZY8MRV8tbZ/
	ZojCsblIJFSaRZxrRDpLcMeFb6TTJe/sAXI61n6PKQyK1/+NwJIOFIxAdGGYx60WEzKftma3arE
	Zyu2fHUEfcPKwHZqdV+xmZ0r32XQmKB4V5v69vRquozl7AjvHGMWgU1RkKlM15RtIUWOeIVb8rS
	2o6J4B3aPtOs73TjnQSmg3HUfXWZfI+W66fuQi/dZs6A2C4HlUssr6sZp54ujjXkcczv6mLyM0d
	PYNlR9Q7/I=
X-Gm-Gg: AZFdTZd8lM8U+3PHS+I754+AZ9yNSZh7VP1XdGXTRM/zg4+xhALB/QzeZzP8gO0nxrN
	hB65OT13dht9C2jFVMB9FIQ7qIV5Ll/88v1C8m1aK1SZNWO6bRU5Qi8F1TkF0xykEXhN6xqI5l+
	fWq4l9NcLmgoeGBcKx3bZqtFWxd3j7k2EhiawrZ7Ei3jnTb79tM/ALLQF90KLdhVMg/0ExTk0us
	1ebDa/02wF8HfrJ1GgOwS4E0+/HOtglDqAaICIoh5zNnAuaA7B+1HTrepvQplxq8eksr5yWe2Rt
	4N7ogYMdAa+1nI9SHRVD9Zzuy+wN1scvtPUnc9unlYv3OkQqje7Y3oaux9u9Pekk0JietS5VctN
	LaQFuzmPqtLprlXabbU36SHD/OPMbvIjs0LHKaG6K4rM2qbtQ7CKSgjMN6WPdtE+tvKijLozmdD
	0xZFkjbXNxoqBRRJ+ogA1Flg7OWxhMuAP/uqg=
X-Received: by 2002:a05:7300:4347:b0:387:43db:4d5 with SMTP id 5a478bee46e88-389fc808376mr7055269eec.2.1797246724558;
        Mon, 14 Dec 2026 03:12:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a263a69d2sm190403eec.26.2026.12.14.03.12.04
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:12:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5613042970so66338966b.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797246722; x=1797851522; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FlfWoEo9JkkdK+rDWEP6fZ4k3rHtE9cYmNkBw3O5zxs=;
        b=NgkFecPXAXleaxAOAyDxai2Vg8a0uLa2rZAWEl9+YZhnn6R4iAgsJCrdwQX6LQnSpr
         dEmETjTVgSyLy2uS3Mq/fF6zROc0J0cypVuCCf3C/DfSoqRFINiCx+FRNzGanpR2o46D
         HNxdnQV8DBKmP9wGZ6qPiiuDm4v1gFzrBB9d8=
X-Forwarded-Encrypted: i=1; AL+hErGFSWngc51nVUyL/Cdpt+t9IZmwSGo6reGrzqs9PG6MiNi5iJg8VRpL3sZzf8FJz6CR7jHmL2U=@vger.kernel.org
X-Received: by 2002:a17:907:e11c:b0:c55:f4e3:8485 with SMTP id a640c23a62f3a-c55f4e38b6bmr218886866b.24.1797246722389;
        Mon, 14 Dec 2026 03:12:02 -0800 (PST)
X-Received: by 2002:a17:907:e11c:b0:c55:f4e3:8485 with SMTP id
 a640c23a62f3a-c55f4e38b6bmr218883666b.24.1797246721194; Mon, 14 Dec 2026
 03:12:01 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210003552.3501459-11-michael.chan@broadcom.com> <179695143236.3148.5121018045055101245@kernel.org>
In-Reply-To: <179695143236.3148.5121018045055101245@kernel.org>
From: Michael Chan <michael.chan@broadcom.com>
Date: Mon, 14 Dec 2026 03:11:48 -0800
X-Gm-Features: Aa3M54o9tU6pEcRXpV82KtbtNlbDMfFTqU3ux7p7Z0axn71YjqT-faWLqyIK0cw
Message-ID: <CACKFLimTsp2HYC=GotHK6J23HtX80+xH+33vdtqaNL5d0g0X5Q@mail.gmail.com>
Subject: Re: [PATCH net-next v6 10/10] bnxt_en: Fix ring accounting/validation
 when IRQs are constrained
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, 
	pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000007b69d30662961cb5"

--0000000000007b69d30662961cb5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:10=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:

> [Severity: Medium]
> With this reset removed, nothing undoes the TC change when the open
> fails.  bnxt_setup_mq_tc() updates bp->tx_nr_rings, bp->num_tc and
> bp->cp_nr_rings, and calls netdev_set_num_tc(), all before calling
> bnxt_open_nic(bp, true, false).  It does not restore any of that if
> the open fails.  After this patch, a ring or MSI-X shortage in
> __bnxt_reserve_rings() or bnxt_adj_rings_to_irqs() just returns an
> error.  The error path in bnxt_adj_rings_to_irqs() also puts back the
> new TC-scaled ring counts.
...
> Should bnxt_setup_mq_tc() save the old num_tc and ring counts, and
> restore them (and the netdev TC state) when bnxt_open_nic() fails,
> similar to what bnxt_xdp_set() does?  Or did you intend to handle this
> somewhere else?

Yes, I will add a new patch in v7 to save and restore the rings and
bp->num_tc if the reopen fails, very much similar to bnxt_xdp_set().

--0000000000007b69d30662961cb5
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCB+YTkY
Z6u1EyK1iRzaZ+KJ/PVfKRAGILKYRmi/PwZiKzAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMTQxMTEyMDJaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQCS45JnQiQN30OLqF0rNocGKeyJMpIhVRkh0kYTxJNF
1ik3qIW2hDpQxz/TfSgUymaem18p87QA/KV5fN5JDOautOHU+8MDCYfOuJB3KMYSezYkoBxTQLON
dLeuRvVlqqKGFE4QXy7LRGS9FRuePXL9nxQ7VxxCvTL7wk6kKVd0jBrF+iUZ84/1F0T6E9pP5JuM
uW2QNRsND1mch6JaVKqEOJCBpPSrTkc+hpYIbxIPkIZ0cJysalmvqYQqYUi6R3JdN3F+r615e2km
KeBkSFqGNijTmzuUw94Una9S/fSRn/coRCvnen2p3y+r5loNUyg04cqWlGQkmC7JhcZLtBF4
--0000000000007b69d30662961cb5--
