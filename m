Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890562;
	b=mM3bMp9bW798w8rm9oX1lm8lZlNXqxa6fLW+c6afAIQDOwu6auu1R+iAJV/GoNaZmRcH
	 Fxgqvggu0zz8fLNHugSMdedsdOW4cdPUuWDLFDVw/dOnKVnoLCgZ/OGfdS8Z/6FmVT5JA
	 HU23qrsw1A7BqVfA0fRSlE5A+JRI48ooetCTFY5o+hgGlFrgdBKlSHDt58W42ORXhI9jq
	 agOi87V2fTcGQE1jMK2pbljfBiye+emrkmBc+UA3igzqoSPend0m1DEA0+h5W52sdRi4n
	 8IIWTAa4JRVBUct/8bS4iMMhpk1NJCTcr5B0fcqecf/lUUL7wNRrhCfWV9TyYffAfuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890562;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 X-DetectorID-Processed:Content-Type;
	bh=C2UESqriUQxylAOJsNBX+hz4FNYubF7ViYGdYroYUSw=;
	b=Qxy+A4t6IMgXIq5LuQDrqv0MXOim7r6BSaQBuOu7GA9pGtnMxkZFFQc+N0NBnKWRP+P5
	 ATQYSWOSH1J3e6y+nn8CCtLUF6DtbBAlwzZsBFlfrKEFMLcCoV34g+tU1J5iGlIjsBknx
	 NDgx+tWsySpj2dsRL+wgLenGt0jLwoZvUcFjPhGbI8d7LWlxO8P9guLZrw882XUypADtn
	 6PxSDzm0yZWfR5RXJDZ0d4qLqZ8yTKG2kM1ZFYh8ttwd1bvB/YyfBh6jJ2LZ269TFWN7g
	 WELDTtbw96VQPskcBIRclFnInvBRdR+ICfXBaZd9QLPaFT+nC6NiOTt/5RuGLd4I7ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=buqn+HOW;
	arc=none smtp.remote-ip=74.125.224.98
Received: from mail-yx1-f98.google.com (mail-yx1-f98.google.com [74.125.224.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF93D606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF93D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=buqn+HOW
Received: by mail-yx1-f98.google.com with SMTP id 956f58d0204a3-67da3d03263so1813791d50.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:16:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890561; x=1797495361;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C2UESqriUQxylAOJsNBX+hz4FNYubF7ViYGdYroYUSw=;
        b=KhtjVkV/YzIKNtJSZP8s3OGh2+GAt1KI2TijH93nRpf8rik+NlB3aTBDDqh3mj/sfa
         TcMA76L9PVGjmVSMNensfYfi4goXx5hziGZ5ABPwCcqXeRDrkW5SdtAIAnKRBGbMGOxA
         jNqGwUT2dPZaRp6onXqHBxQGYw43JIKXdoxLcph1SFE402tLTzJ4CVgk3q72G4yAJJLh
         alyaas5s7drnaE70YgUMScpNPLqa1QbwPeHWYSwzxXHyvhFdEqWe+5jH+jF2PAh/MTTO
         vEK0fFefF5qpXNtEz3CO99XaNRWEnsg5v4VdFKBQUcR2QB/YOK2S/W00/egQFiU8sQy7
         hufw==
X-Gm-Message-State: APuU4Z+VcaxL0IwyHMcgmCYC0drqtNFaKrSBaID2N5/d/BTozvcJGUC7
	ve/zISBl9fYpKOFpP7hgulxMZxQjvHWYiaee5/MP14c04BWHfkWvUt61+RGPWpxSvBE9DLhYn7A
	DquBCOb5UDj7z7eGnXYxyLP+d73mlH6y99US9tkOoe3A+Ji8buTlHNgKvRBVtS02qgXyRCbwxq4
	qR5zSJf/+X/xHeI/2v6CzMtSJkCXqbP0bk0+snfIJ6cohVAe9T6pe2EaNnfC4SFIjFoYwDeUiJE
	wRgPUF1Mjg=
X-Gm-Gg: AZFdTZcbuyJZtUFDeMbuD0a6HljWWSKwjLXN5OotSddH5CRfXwuH1S+oUOT1SMX0Tjw
	JiBW5GpE4rmLeIp+AaO7w2T5TnDgrZq5ZVR+GAnJM4eRTcliz0Stx69U/ZmhkcU4BSfsBaWbFn9
	BxwPa7LrxfU2j/imS2kd1aoIEgiZMjQ4hM99QkQeZ/vKM6qebT0zQ3d4lhBXP6zzU8kM/Vhnt8x
	8t7ubgbHAsbhu0546NAy/917Dvp34a+PKkuzHNy0dG7ASmbyKS3TbiEqiKTxKPtBrwn0kwmVH8j
	7jBGmPUb17BK43vmIoXikatKaXQgfKnUbqibnO+dE6DxkKYyAsDuYGPOy2Tq2MoTUQ3gBVNZA3X
	VGF/zjjp8v56JvVHIC73Bhu32MYgWrWGIKcqrzlMrzJZNvp4s/DQsiiJpXws=
X-Received: by 2002:a05:690e:130e:b0:67e:5bd:d21b with SMTP id 956f58d0204a3-6802db2c439mr2189107d50.78.1796890560627;
        Thu, 10 Dec 2026 00:16:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-6802cb0d17asm101740d50.33.2026.12.10.00.15.59
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Thu, 10 Dec 2026 00:16:00 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6ba63cc6d3aso332705a12.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796890558; x=1797495358; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C2UESqriUQxylAOJsNBX+hz4FNYubF7ViYGdYroYUSw=;
        b=buqn+HOWbj5ToKixdT3YHIILgtlC863ditOR0QJpNQtt5q0pVVCZIGMIF4WDZgNg6P
         TErNKiJ5JfMttt2EqdfeFAfodNIeoenmO8Fy1UWBU1gZqpb3L40N/mwpxEOhewMNJjrr
         Phy8ZhGFu04NhAY/MbbanNhfBa+3YjdwlvcM4=
X-Received: by 2002:a05:6402:848:b0:6b4:86e1:cc67 with SMTP id 4fb4d7f45d1cf-6be65f7c40bmr3086343a12.27.1796890558340;
        Thu, 10 Dec 2026 00:15:58 -0800 (PST)
X-Received: by 2002:a05:6402:848:b0:6b4:86e1:cc67 with SMTP id
 4fb4d7f45d1cf-6be65f7c40bmr3086333a12.27.1796890557967; Thu, 10 Dec 2026
 00:15:57 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210014021.3601002-1-joe@dama.to>
In-Reply-To: <20261210014021.3601002-1-joe@dama.to>
From: Michael Chan <michael.chan@broadcom.com>
Date: Thu, 10 Dec 2026 00:15:44 -0800
X-Gm-Features: Aa3M54oP4bBHoSHffNd37GJqapvcr_tzsFsT40Ilm7wrzr3CZJtFJvE33zWVj7Q
Message-ID: <CACKFLikz4MjOyp1u_T0mfTAAMOpOF7Mx92thvpcHTxo3MwMnxA@mail.gmail.com>
Subject: Re: [PATCH v2] bnxt_en: Re-arm the NQ after a netpoll poll
To: Joe Damato <joe@dama.to>
Cc: netdev@vger.kernel.org, Pavan Chebbi <pavan.chebbi@broadcom.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000072e0a40662432f8e"

--00000000000072e0a40662432f8e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:40=E2=80=AFPM Joe Damato <joe@dama.to> wrote:
>
> Since commit bde171e8b8ed ("bnxt_en: Acknowledge the NQ before
> completing NAPI"), a poll that consumes NQ entries writes the NQ
> doorbell without the arm bit, which disables the NQ interrupt.
> napi_complete_done() returns false under netpoll, so the NQ is not
> re-armed and nothing schedules the NAPI again, which can leave the NQ
> interrupt disabled.
>
> When the budget is 0 and the poll consumed NQ entries, write the NQ
> doorbell with the arm bit. A poll that consumes nothing still writes no
> doorbell, so netpoll does not arm an NQ that is meant to stay disarmed,
> for example during busy polling.
>
> I was unable to reproduce this on a BCM57504 (FW 238.1.138.6). This
> issue was discovered by Sashiko while reviewing a patch similar to the
> one under fixes. Inspection of the code, the Sashiko report, and a
> comment from Broadcom suggest that this is indeed a bug.
>
> With this patch applied, iperf3 and a netpoll stress test (netconsole
> under load) run on the same device without TX timeouts or stalled rings.
>
> Fixes: bde171e8b8ed ("bnxt_en: Acknowledge the NQ before completing NAPI"=
)
> Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>
> Closes: https://lore.kernel.org/netdev/179650142046.3148.1613811789907618=
4982@kernel.org/
> Link: https://lore.kernel.org/netdev/CACKFLi=3DkCau+yvw9aSoEwyCYbbDG9bgCK=
SWRnJPSEAujg-ZxHA@mail.gmail.com/
> Signed-off-by: Joe Damato <joe@dama.to>

Thanks.
Reviewed-by: Michael Chan <michael.chan@broadcom.com>

--00000000000072e0a40662432f8e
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCArHaxN
F4ScGpdRE8qZvkvHDiAZZU0FHIAPnlDM8Nb7UzAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMTAwODE1NThaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBrcJUUXz5mZnxIOM8M5UsQiBZX9N3CFV8uWJHt3sry
jeHK1zMxGkxtKoeViZppXJkeAXJRQNGtgSVIKqPa4gorrbm5FBYMnGQBbSTewm9plMsRhxjmLZ47
FeVQzON4pImJJPnRK3ZT9ZI+YLQ2yg58vBpnhXs71ThT48tYjaJwx17f4cCLcn2WmqCu2INn1Kvx
MtGcKlrwcbrWosoCxaH1AB5xoq18ofYv8PsGzkXXKMTK1NDkbSBkSh/3tLEJBAEOj/SOuLKzKm20
FP8SU6+R3KuuMj+vKf7HBrdgPYQZMzMaVygGFWl1aOCMSe8VAgI0IJXLzg50VuRRrfhnmcfi
--00000000000072e0a40662432f8e--
