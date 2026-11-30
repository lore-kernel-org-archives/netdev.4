Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069868;
	b=YvexgxIl4quIeXolcMmZO1/zEw9gIL7u9+5NDRujQ4fHJGXfG1IfppzmU5UfofUc5A7V
	 E9VmZgKpOGbKeE6EZHpSBvn9EHcObnhBi52yNzUrBIqK7HAqQHZhASbKD/NFry6qDIy43
	 w9o0sOSnn0bbGqQnSxwSWmfbSJDN2tswNAHhPU5mSu8DJarwaUYf5ZbTX5tqG+c9BNZF2
	 xOO2liaLspGnBev8okrrjFOKPkr0UiLEnT1XU3LA7l5wwK5JZ0Picn1TPf5nePclZup5z
	 FLA5bIihE5C4wPMxxBjAX2DrAGZfxbUXlQDDXptv4DoTb+3mrpxshIXHDBm5kImE6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069868;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=au8KuD3804O06GT6+P6nXK/PXblJ2JAcKN2vJ/qy0J4=;
	b=g/t8ZNUoC/S2zv60A2dS4edo47l+xBLZcrqjOZTCC2c8murGPiNaMY18ujEnG7YBX8u1
	 K0uKW0yQcLlsFdrnQU8JiZtO5jw7D67GAwAp5QR7bQmVrgcQ/sCQxaMQLx3+9gqLDvmlo
	 NKn2gOu3YlitPtactZCwdCcjGnxSXM2XJetWV0XmQT7JV+ISxvmLkERjKBmmOdHl6ppph
	 HYKJDVU+DyK4yJMDv/JSnsSaJoJvBUOW7sqqCTA+BB794URvkxoyInAH0KwbCVSumyibQ
	 kR5L9C3uenhrhjR49IljC0D2zK8jI5YVaKCoIDth33cktDttHowwBl1PtMmVg2DK2mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Eyfv9d8K;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D26606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 20:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D26606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Eyfv9d8K
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-386d1859e1cso5011653eec.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 12:17:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069867; x=1796674667;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=au8KuD3804O06GT6+P6nXK/PXblJ2JAcKN2vJ/qy0J4=;
        b=X32eB1fm2eVX+cHFkEftKApAhsAFXF1Z6nJevlKvjg8kQL+CbxD7UVv/KjkiJnmoMR
         i5oyN9mvIInEemR977Ou2sjs6lpcv5g0e9t+HpjwR8wRjmPxe8CbSTdOt7bx9XZNEqD7
         PfnpLSUXJMId0A9NJmXQRxw1azsN0ZeCVB4a9dcZ1QcFk6cmF8YBirgFYTf2AlDVlZV2
         /xiu3e2xuAIOeoKlxNqQF/726yIX5o49Ll3bOEbRvOJEqzj0Wh0BdfU9sQneu2b2cs2K
         7K0VlzzZg8NU6Ki/N5KOTiZs72QekmWP3qt0VX1COZx3aWE8jMAZeuAchZ1gT8d/LB5d
         mK3Q==
X-Forwarded-Encrypted: i=1; AL+hErF4umBuWvF8266AzjQXwww2N7xHCvKsrzgG5t8bn33AxcxGAOGzM9txZrE9IhnQ4v8x9LpjPbA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aRGfrEMWvu22naUweKC+efYjga4FZUTA8Xe3tthBrzcnXKcWL
	oK7CqzcqHFYxI906a7FrDLRv+fff8FOq0qrTIa2yW3DrKZUOt5VbRGuUydZ1CcB12IuZ7ci3F/O
	l19NlMJ/O/BWV8fXRYqw81FO7BhcxA4uIa2Lz5AONCLHSHE9RKOURvMW1GIMml5ltZZxyXGUqDy
	w9iRwcwGgZhR3FAW6HEw+t2jbNREFFGZhXodA+lry6pXN1oCCOIsQWSegiLnfd5e8ZBuehhWaWl
	AcXS6rVA0M=
X-Gm-Gg: AZFdTZfTGmVMe++VIKTeREX3anWPG4zJpmXB40IeG72nhuvPsBYLJ3Y85KC97ud5xj0
	PPr86eW7JBZWdwstuZ6NL/BrdtV0n/0/guvg1qocLcJ905EuUtx9zt/Nz2ekMxYq2+TsmJzHfZR
	GKtrxIXtHVfk7BFUmCEeWyfx/COtjxV6i/zN/H2Mah4kr7nxTkukk/uTLfqUpREIfJHMGADRr/t
	NXsXN6ICJs0ZxdEbgzjv9skmImS1XCVVfpFAIsFUODVInqPvbpVDs1bNmYy8JlF+a/cZvk++VmX
	WqNvTQ+seI+R3ZRAkBVwTlpkqgQZd5f8iE1Y3ET3FR5BqQ4cj62EIZ9IW0WVXQKkKLxQnQvxeZi
	m3Bv8q5REXO0ux/QBQWv6zoPOqCbQkzVCvAjaAlCAsRGs3bH6UnQHydn3WvkilMsGiwXGgX1Heb
	sDXwAzKJ2y/r1zvdotnFZF/vWXsHQKu1dpZkKUuw==
X-Received: by 2002:a05:693c:25cc:b0:369:f17d:efb with SMTP id 5a478bee46e88-384b3e77699mr47714300eec.10.1796069866739;
        Mon, 30 Nov 2026 12:17:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38567da4fc9sm5424533eec.26.2026.11.30.12.17.46
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 12:17:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c521ac612bfso73245466b.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 12:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796069865; x=1796674665; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=au8KuD3804O06GT6+P6nXK/PXblJ2JAcKN2vJ/qy0J4=;
        b=Eyfv9d8K4Fg4zipK7HMfqSZCfKgXmZYYJixt15y9iV4Gdb6AqQ7A37FiezGxNP47/G
         Sscgy0MvyEA8Z2yJgmqLttDvCRVB2YS6IZRoCC4mAM5S3L/X6kb2n1BJmETmXWgKCFvo
         96+2NdD/JLNqdE5LMnrlP3Py2UJF1UIXWlHZQ=
X-Forwarded-Encrypted: i=1; AL+hErHkfykzdSy69rq8XL6OIqqURFiO/brZ2b+kveezxyad+fneJm606y2r1X+0xBX0BrBbwcPMmEU=@vger.kernel.org
X-Received: by 2002:a17:907:1043:b0:c42:3a77:80e5 with SMTP id a640c23a62f3a-c513ab1812dmr2083410466b.29.1796069864863;
        Mon, 30 Nov 2026 12:17:44 -0800 (PST)
X-Received: by 2002:a17:907:1043:b0:c42:3a77:80e5 with SMTP id
 a640c23a62f3a-c513ab1812dmr2083409366b.29.1796069864451; Mon, 30 Nov 2026
 12:17:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126182520.3301627-1-usama.arif@linux.dev>
In-Reply-To: <20261126182520.3301627-1-usama.arif@linux.dev>
From: Michael Chan <michael.chan@broadcom.com>
Date: Mon, 30 Nov 2026 12:17:32 -0800
X-Gm-Features: Aa3M54q0lb3M57BzqDJjBX4Jn1q0xMuyvBxBj5mTk1g81TqqldT7X-pSh2x0PnI
Message-ID: <CACKFLi=LDkqBrtv3K8AMKATeZVT2UJAKPihAWtB0BpKf2n_Ajg@mail.gmail.com>
Subject: Re: [PATCH v2] eth: bnxt: fix the agg page pool recycle ring size
To: Usama Arif <usama.arif@linux.dev>
Cc: pavan.chebbi@broadcom.com, kuba@kernel.org, asml.silence@gmail.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, bjorn@kernel.org, netdev@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000004e81c60661841a31"

--0000000000004e81c60661841a31
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 10:25=E2=80=AFAM Usama Arif <usama.arif@linux.dev> =
wrote:
>
> Commit f7dbedba6312 ("eth: bnxt: take page size into account for page
> pool recycling rings") sized the recycle ring of the agg page pool in
> pages, dividing the agg ring size by the number of agg buffers per page.
> Commit c55bf90a2112 ("eth: bnxt: adjust the fill level of agg queues
> with larger buffers") changed the divisor to rx_page_size /
> BNXT_RX_PAGE_SIZE, which is wrong in two cases:
>
> - On 64K-page kernels rx_page_size can only be 32K, so the divisor is
>   1, although each 64K page holds two agg buffers. With 1024 RX
>   descriptors the agg ring posts 2048 buffers in 1024 pages, while the
>   recycle ring can cache 2048 pages, or 128 MiB per RX queue.
>
> - When a memory provider sets rx_page_size above PAGE_SIZE, each buffer
>   is its own allocation and the fill level is already divided by
>   rx_page_size / BNXT_RX_PAGE_SIZE. Dividing again gives a 4K kernel
>   with 16K buffers a 256-entry ring for 1024 posted buffers.
>
> Divide the fill level by the number of buffers per allocation,
> max(PAGE_SIZE, rx_page_size) / rx_page_size. Nothing changes for
> kernels with pages of 32K or less that use the default buffer size.
>
> On a 64K arm64 host with a BCM57508 (32 queues, 1024 RX descriptors), a
> TCP receiver that drained its sockets every 1.5 s left about 1.8 GiB
> less memory in the agg page pools after the fix, 64 MiB per busy queue.
> This NIC's firmware lacks the VNIC RE_FLUSH capability bnxt needs for
> the queue API, so memory providers could not be bound. Instead, a
> test-only patch forcing rx_page_size to 16K and 32K on one queue of a
> 4K kernel showed the ring going from 256 and 64 entries to 1024 and
> 512, matching the buffers posted.
>
> Fixes: c55bf90a2112 ("eth: bnxt: adjust the fill level of agg queues with=
 larger buffers")
> Suggested-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

Looks good.  Page pool now sized correctly according to the fill level
of the HW rings.  Thanks.
Reviewed-by: Michael Chan <michael.chan@broadcom.com>

--0000000000004e81c60661841a31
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCC69VKT
K2AekmIxDz3FI+AXk44yRogQl22iyFHracPzbTAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjExMzAyMDE3NDVaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQB/7o6Dywznwnv53oENyt3RkYqkOF8VzgBQTG9r+pMQ
CvOZ5RbeFFrGQqtBBukD/Ib+U7IcJRIXkHD+U2rtJmNx818bgblpQL8mmXJLDN2SuGnOkPSq/sWb
rGMITp9H0GljBv+6XMq/EXs7014Cu3gDPAUrbRNK+9F8FAVQnuexKh6VK2giPxrb+apxcqjBxHmb
jzMrXamt5/uWGtE/TutLfZyLmEzQGkcCvVM0qy0cOMMBZ+IcaUshPi7LFX3TIAJG/thXTD8X78Ye
EaYJ/FPoJdSK2vMI+bY/BShgRT/amCGoHrnTiI4aShB7YeBDVZ0Oq8y3CcOP2oUuP6hLOWbA
--0000000000004e81c60661841a31--
