Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246181;
	b=b2oxDGCpUTpKcbeQj7t7SbE+ISEMfDCjw3PayjEc1A02fWg1Oz232IH+UF90sxqv0cG1
	 PkAWSLacszMV7rIXQx9/I+YVtlBlQxXx4MFsebzUtr8p5Qd09e8J9pkoIPZ1ARE2HZuaR
	 tXktZBiPwM1WNTs+HjcOumu41s1vMWIeYggIw99yOheKBwHYywbptbt5TfHaSDHIuupFu
	 5Xt7+sFOUJgkbDmazA8AGkisAZhUMAvHGwCBTLwarOmEPPaN6hAAIQLsD8qNuyo/ah3fI
	 wox0k2TPbgoRdYPvjhfDw3UvXR2JiT7Wh9ij/AHoTV3SNeYd5Rvsfa4NetV6Ne9Gm1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246181;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=hAW3r758V9sVwsdsA+NCGyLt4wpea17rvQBZi72CL8M=;
	b=ul7oRnhvab8MwamImKCX5fGSJyhJ+37GOtAmBSbw+/sMn+ujjRH/58gXlnmG9T9pIbSZ
	 6ubvAX1t3Lh7/fYXA7Uzg5q84aRmaQxQoPdiOhJLdXHrqStCsJDhP1WjOvFDlQt3Az+JK
	 71BXH+rCzgeSQjzOSthVS6QbcPIpplj36P++ROumtuk+8fSTdPRJgHA8NNiwDsz8Fgc/F
	 5eQ79M9xYNGSPGmATj4ynhI6//ahs9Jn2VAZjI4UPso3NWwsDZ97nXZ9VQG+PFqPCGuih
	 up3F3+CDLDfl+4gr+XhH0NKimcacAPmRw5sSXOU4fzQbVwgX2Tdn7iOVcgcNwYshxlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bV3lPzyc;
	arc=none smtp.remote-ip=209.85.128.227
Received: from mail-yw1-f227.google.com (mail-yw1-f227.google.com [209.85.128.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C813F606A32E
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C813F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bV3lPzyc
Received: by mail-yw1-f227.google.com with SMTP id 00721157ae682-8b4d6981c67so21165777b3.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:03:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246180; x=1797850980;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hAW3r758V9sVwsdsA+NCGyLt4wpea17rvQBZi72CL8M=;
        b=qwUQF3t5q8AsOKH8A7px0JDE5fgUuzNjsZqE2o290UWgvQlOxP6qfZU0LtTYOD/eKe
         8mJOJJQpH+suwVWfYOvKpiHz+oyMa3li0YsFy8vNmJvSAxhRpr7C3wTTzbvrjAH+DeHw
         T9wMIo+4TI4Ip/zjk6ObnWPoo0my9PAPtEb36wmo1DE4HYCcjMi/R0jjusndvAz+IwMJ
         /JieHP7l0ll0+ySPzMg7Uy2W59p7h4puK6MIOiGd78qvl0zxCXgbKrEyik8Cvv025j9l
         8YvyOUNvRHCTMxrhhPGB47pMVkreinheTyP6LZJX52PD9nGrzNVg72ua3/rI9d+xxY2b
         k6ig==
X-Forwarded-Encrypted: i=1; AL+hErG9MnmZEU6CZTEwePrsjyLV20DdCE/h/p5MTVtgqZSrGVM4OQm5IumP3JC0yOyC+24rALrnd4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGceE9qk0gwsvayoE0G5BTLevnMnBfHUFpJpj3jSUuBFmgC5a/I
	87u/gH5TLAObb4ORDGV+hp/JPjPYYhD9WZpiDfR1l0RciRtziGnkz4SfpAGjJB8RAeUAESP+Szy
	JQ8vRqO3SuEAREsLtYs9I2form59wU5tRKt5GQIPaj5i4ZWTiB7C3/iHJFPBYjdoBhVrQjpnFBA
	FVrYW9gQBVIQQbzleLp1yx8NEOBGIPsn/E8yE1ARNMO5ghjoLqiRBN86m3lyHuyPGLLi9J1StHK
	1k9BKLnSAM=
X-Gm-Gg: AZFdTZdA0qFbfsahTa9WGtestTTg9L5r3Jet/U99U3RMS2yv7lArUHowuw7wBJ5+0M3
	8aReYCX6HEP7QQ0JTOAe0TXDaQ0UZEBcusl2bugvO14GrDgGmcKbIUV5dqzShTZgI+IdR5LVeAJ
	dVOm+u4ozTx0+rLEkdP4939Drk4hPFQBfvWGwes1lYL3MwMAPn9kYVb0lNO6aBEJNLx6dCi4R+s
	MOcVJ29LnTGZzHfIGmRPmDPZ13HXpakf15xcyGKGzelHSI5g+rNe5mANSFLjXbx/zS31+FTaWxN
	HWZ9s3Iq2gCY3klpN4PJE5h/+ny0qXFqbmEINKpNEc70VvpGO6tRMui9UVZdCFMKDeFsThxyxKI
	KpSZmM5OMAhoSb7qYtjT1Jld/8drGnSUVdfavCQly/YPFwVfCE9XyiPiIn8EieCLfVc7kHEIM6Y
	uhOLovvhsPqjxWOOxdZzT3qrOwV+X/ecj/hMc=
X-Received: by 2002:a05:690e:12c5:b0:680:4305:2583 with SMTP id 956f58d0204a3-68064514ec3mr2859768d50.43.1797246179628;
        Mon, 14 Dec 2026 03:02:59 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-6806967fb2bsm127427d50.34.2026.12.14.03.02.58
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:02:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6ba63cc6d3aso2748283a12.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797246177; x=1797850977; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAW3r758V9sVwsdsA+NCGyLt4wpea17rvQBZi72CL8M=;
        b=bV3lPzycSoiOdabGeUfzZTV4KgwODIUkUwIovZyseJLtBqEOoKmRs3b+y3i2O9c8J0
         RXm93ee5ylnjLcuCsLLShilfIDZRvNaEWe/jvuFe5g6cI7Ld4mKK0j2uJ0qzCAmDn8Hf
         pr9s4pU/F1UjxT7aU3ReVQT+YMVUjcxCVkONo=
X-Forwarded-Encrypted: i=1; AL+hErG4NKdCwzb6DLUVILsmrEyrI48Kdg5ss2lpTvIv+gc2TuvsW92IruTMtdJDrSTO9M/n0abdD0A=@vger.kernel.org
X-Received: by 2002:a05:6402:1f08:b0:6b4:86e1:cc67 with SMTP id 4fb4d7f45d1cf-6c3c5ed35cemr3059342a12.27.1797246176789;
        Mon, 14 Dec 2026 03:02:56 -0800 (PST)
X-Received: by 2002:a05:6402:1f08:b0:6b4:86e1:cc67 with SMTP id
 4fb4d7f45d1cf-6c3c5ed35cemr3059298a12.27.1797246175945; Mon, 14 Dec 2026
 03:02:55 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210003552.3501459-7-michael.chan@broadcom.com> <179695143005.3148.13505034322095718619@kernel.org>
In-Reply-To: <179695143005.3148.13505034322095718619@kernel.org>
From: Michael Chan <michael.chan@broadcom.com>
Date: Mon, 14 Dec 2026 03:02:43 -0800
X-Gm-Features: Aa3M54qyWyqFDOTeovZhVwg6MaXCJOvpvqC__oLmLi_UhnRNW9tirn6FQHr0m9I
Message-ID: <CACKFLi=9BjuheqLv603P48=xmcuT2u3ea8Jv6iRFdaTWQLS2Hw@mail.gmail.com>
Subject: Re: [PATCH net-next v6 06/10] bnxt_en: Reinit IRQ when configuring LRO/GRO/HDS
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, 
	pavan.chebbi@broadcom.com, andrew.gospodarek@broadcom.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000febf05066295fb65"

--000000000000febf05066295fb65
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:10=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:

> [Severity: High]
> This only covers BNXT_FLAG_AGG_RINGS going from clear to set. What
> happens in the other direction?
>
...
> Should irq_re_init be set whenever the agg ring state changes in
> either direction, in both bnxt_set_features() and
> bnxt_set_ringparam()? Or should __bnxt_reserve_rings() leave the ULP
> MSI-X count alone when it is called with irq_re_init false?

My next version v7 will do the latter.  I will add a new patch that
will do exactly that if irq_re_init is false so that the L2 vectors
will not move.

Note that the first option is not needed.  When BNXT_FLAG_AGG_RINGS is
cleared, the RX rings are halved while all other rings remain the
same.  FW will not refuse this request.

--000000000000febf05066295fb65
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCA9RzJo
Q/QwiVXWLS0qaWTUnsFoS1tcYrpqB74dXfGokDAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMTQxMTAyNTdaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQADBmcod70ETDzJuhlOJwyE/+LGRqMXb0laj5hbC9H9
0sLYbXoAkx4lqtGtYcAzeSZmX51fgtUk2nDVGBZlIgx2xH7K105nNdkaNIndUJBJwqbQ9jn1icoI
jgRMtocxdp+CH6nO9uNQdRhvliYOd2V65kTorHNiJNdrlK7rGoFYdD+ogD4Bd3VQ/3piJ3Omjs/t
d8htXBsf4VylRu5wrGDpmwzEr2Uqc0A/mT+T+PeA4tAvWUwO6n7TTIc1nWDM3rax1r/xdLkYMOYl
msX8a6B/0x3qYUGo0FnBIeS9w4lyrqhZxGg58lAOJt2EmmEXp+1syWLKrHKp6xd7WPeTz2Zh
--000000000000febf05066295fb65--
