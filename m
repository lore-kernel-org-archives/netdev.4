Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798903328;
	b=OdxD74205U0EWA/O83NGT22oC52j4GyAGfeBDQxOvlvHGVWxcpi+HCaxJcUo3kiNCtGy
	 ws0THZ0ke4qm2YCqD9nVb6q97lEHVJShshs6ngYXO3uTYW0V+Kx2n1dG51Nru5MqhCISx
	 KnstjPqWtCrMUtENTp/TW6hduGkDuoZ/zdFgKUCJvpv2wPfMmEC7fARkl+PCfe6ayRyi2
	 GBm/tDEfZCuUY++KMoE3h8ZJVG1MDMLzHYuSnupBcc6mOHXSLkPIQPpYd/RTceBoyakoJ
	 rZNlhZ6TLzZK9lfuiHIqCSAUmsYwKEP9YUbYFWVydJ/W3SzAOS3R116sbWxRoqVArnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903328;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=Jk9lTKQIsO1bAviRAqKmaQ9BKBxkN7sP1XMpty2lf50=;
	b=5MXtjdn1I7oX5OJi79lKc2Xe1J6GcVDYD8iNrO+6AVb/kbwg7AQo/4aOkOqQtxoCRL/w
	 fW6UxkbEsJPptXAlcOXGast50Jy2VMG9QJev/NeOasaZ1nigf9pq1v+FwsUbb0CFb70tL
	 hnBiaHK1SWOJZJ/QQKElkTzbyRrNWbSOpKpAYup4LSTiK43xmRCaQlaoBIFsBfN7H0RGC
	 doXn+mC9V1wslgcRU9DR67CrpKJXcl6zIOn8MmIHnc4GSuOwJdsbYi2g/EztIFcqiabrg
	 YwB6BixxIEd7wgY0O3UqnVfvCARbeIObMzUDoHkUwjF+HKJOWWhJ9fX/Ya8PW2OTQtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hRjXC0ZL;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2419606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 15:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2419606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hRjXC0ZL
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-ce4d73497cbso508045a12.3
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 07:22:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798903327; x=1799508127;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jk9lTKQIsO1bAviRAqKmaQ9BKBxkN7sP1XMpty2lf50=;
        b=egf70wbW0KsJstGYhWZTyANF2nBpCaje9C+DhlmhMm5Ze3bpE5iBOTlSg+moF9kxw1
         qbRoAL5xlOVNfpABAn4JwsZdLEKgUxw3vdOS5mv+gpntl1czJW8LsNOZNGUlaKzf2GTD
         xcQslrWIuKHCobwVxwLz05XuNEKHoCTEcQxJ7K5xh9gb/bmWoVwbqN6oa87TvsXBofgk
         WXutwrE4M635bTV038HkP4itzE/mXKc9rlcE6A3MK3uqT+8RjHs3j/EvS6+DESIEsqkY
         e4h44iKU3M44SDou1Y8cSnRwROfDRPLYogQtTwkty6dyqJDx8JpnIkszKCeX6DIVihv5
         Rl4g==
X-Forwarded-Encrypted: i=1; AL+hErHr3YVoLZ42L89nvj761VKpOu1kcFyRZJq/vPwicLqttfRsVHFQjwDa2qM0jWDo2zUyIygxFgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7/UamYVpEOIBQG5KahoP9RXhM5RuN0/Lc1P256tglClWeajAI
	2KmxB7jHkudfE2WsppGbmnTX3Jkhx9C/yMqfYms6qtR/kOfukW+41q23S4+psxg+oXIP7CZDxbT
	wpJVACVs2RctIWqrWxIStIP38R480vKTaMUWBTqDjSc+5sjurLkYSfFsXot9xf1qi4gPCD9Xdwl
	7KWnkruGx0SZIErBQOiJpf17yAlUTFqGf2P8CsmimY9zXxTkE3uOPtBU7Fkigf4BhoRPwhHcXhL
	SkOXGD68AvX2w==
X-Gm-Gg: AZFdTZcJP9k+VWqux0upotoqqC7BQZlfaGnKnk3o4nitGltgnzxNDLMUhdbNbfVCz2x
	bi2ZRV42QvsNzoYD0g7pShtPPS78jcBeu9de95ExOM1t/gRc4pEHo1a9Fk77wHkGMj2hc4SzHYz
	XXpwyA8hebCkLwgeN4pqJ8s2/FaaEkPa6o3kHUAE3NP0dNjlhkH8UevKNGafEcUCaCobPUkGYH6
	Un61Yx80bR/4PjEtOzY7ZHt6x0J58pvn70ycuRFKcLWPPXC/KFPTJOdEGYrRGFXW7J1vDWJG7Jz
	e1eOXt3K5DV3tSc6/6ceA1yluCn6rjmOtaH2yuQLGmc8bp0KR6cLwwMX4u71jdCPJpQvxulqDlJ
	fPhZlDnCScvTuVDoQnRJOTA73eKvQYbIrf2siFyaggedbEQKnLWYCq3f7gmtrzqiOpWwEiZ34Ij
	EejpAsLL2Y89UNIDT9wzI0CXpCBSXp4zJwHECqRKR4kl0H0g==
X-Received: by 2002:a17:90b:4f88:b0:3be:ee49:f187 with SMTP id 98e67ed59e1d1-3beee49f439mr844217a91.34.1798903326832;
        Sat, 02 Jan 2027 07:22:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-90.dlp.protect.broadcom.com. [144.49.247.90])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bca00e775dsm12713755a91.7.2027.01.02.07.22.06
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 02 Jan 2027 07:22:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso7294944b3a.3
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 07:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798903325; x=1799508125; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jk9lTKQIsO1bAviRAqKmaQ9BKBxkN7sP1XMpty2lf50=;
        b=hRjXC0ZLkTAnegLd/IrB9DsUlHK6xmV1Miidgsa7xKoSZvJBxcfVdu6EfrPzmkcj9K
         wBktXVXWwvAIGRXpGtYI6JHNll+7ku+P0+eT0aHvXHc4MeG14EvuVgCyfhsIT1atqv43
         RqBURQaXnl5Bv8MZJAsX/zyAM0YmZEOW8a6A8=
X-Forwarded-Encrypted: i=1; AL+hErH8CNdaAVtJIEsz+dahc/8Rqbq/N7bxtGkVlLAakp2OOtcWsgrOOTvtvxrOgM2IvFBYAdomqhc=@vger.kernel.org
X-Received: by 2002:a05:6a00:1823:b0:8f2:3c88:5bce with SMTP id d2e1a72fcca58-8f274d8a367mr28414619b3a.37.1798903325214;
        Sat, 02 Jan 2027 07:22:05 -0800 (PST)
X-Received: by 2002:a05:6a00:1823:b0:8f2:3c88:5bce with SMTP id
 d2e1a72fcca58-8f274d8a367mr28414605b3a.37.1798903324733; Sat, 02 Jan 2027
 07:22:04 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229095315.2367916-3-pavan.chebbi@broadcom.com> <179879721930.2435140.949775676700239578@kernel.org>
In-Reply-To: <179879721930.2435140.949775676700239578@kernel.org>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Sat, 2 Jan 2027 20:51:53 +0530
X-Gm-Features: Aa3M54pWF4tutWAC3sF4tD-yFAey-XfaB2HWzCP_fZStDzNFwRikKy6vHqwQhOY
Message-ID: <CALs4sv3jJuJW+QErOzDuCaOkUMR+eOEjkHsb5ACvXMYWoYg9VA@mail.gmail.com>
Subject: Re: [PATCH net v5 2/4] bnxt_en: Stop DMA if a ring free times out in
 queue stop
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch, 
	andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000b53360066417d158"

--000000000000b53360066417d158
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 3:23=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (2) =C2=B7 Medium: 2 (3) =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [Medium] After bnxt_queue_stop() stops DMA it returns 0, so
>   netdev_rx_queue_reconfig() attempts to start the new queue and then=E2=
=80=A6

Yes, this is intended. A ring free timeout means the firmware is not
responding, and with DMA stopped the device stays down until the driver
is rebound, so the core's WARN reports the queue state correctly.
Before this series, the same failure in queue start ended in
netif_close() and a NULL dereference when the core restarted the saved
queue.

> - [Medium] bnxt_en: bnxt_fw_reset_task() re-enables DMA when
>   BNXT_STATE_DMA_STOPPED

This needs a ring free timeout and a firmware fatal event to race the
reset scheduled by the failed queue start. bnxt_fw_reset_task() only
sets bus mastering again after the firmware reset step, which is what
clears the rings the firmware did not free. bnxt_open() then fails on
BNXT_STATE_DMA_STOPPED, so the device stays down until the driver is
rebound, as the commit message says. Before this patch, queue stop did
not stop DMA at all. Like the pci_set_master() in bnxt_resume() noted in
the earlier review, the one in bnxt_fw_reset_task() should check
BNXT_STATE_DMA_STOPPED. I'll include both in the follow-up.

>
> Pre-existing issues:
> - [High] The new DMA-stop fallback in bnxt_queue_stop() and
>   bnxt_tx_queue_stop() does nothing when BNXT_STATE_FW_FATAL_COND or=E2=
=80=A6

Same as in the earlier reviews. This comes from bnxt_stop_dma() and
applies equally to the close path. As discussed when commit a21be382802e
was reviewed, hardening it is a larger piece of work, better done
separately in net-next.

> - [High] bnxt_queue_stop() and bnxt_tx_queue_stop() stop DMA only when a
>   ring free returns exactly -EBUSY.

Same as in the earlier reviews. This follows the close-path handling
from commit a21be382802e ("bnxt_en: stop DMA before releasing rings the
firmware did not free"), which also stops DMA only on -EBUSY. Changing
that belongs in a follow-up for both paths.

> - [Medium] This problem wasn't introduced by this patch, but
>   bnxt_queue_stop() frees the RX and AGG rings with close_path=3Dfalse.

This predates the series and is not changed by it. Queue stop has freed
the RX and AGG rings with close_path=3Dfalse since it was added in commit
2d694c27d32e. It can be looked at separately, together with the comment
noted in the earlier review.

> - [Medium] This problem wasn't introduced by this patch, but at this
>   revision bnxt_queue_stop() cancels the DIM work while NAPI is still=E2=
=80=A6

As noted in the review itself, both parts are fixed later in the series.

> - [Medium] This problem wasn't introduced by this patch, but at this
>   revision bnxt_queue_stop() ignores the results of=E2=80=A6

As noted in the review itself, this is fixed by the next patch in the serie=
s

--000000000000b53360066417d158
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
/HTPxpDrr4vzZL0yoc9XefyCbdiwfyFl99oBekp+1ZxXc5bZsVhRPVyEWFtCys66nqu5cU2GPT3a
ySQEHOtIKyGGgzMVvitOzO2suQkoMvu/swsftfgCY/PObdlBZhv0BD97+WwR6CQJh/YEuDDEHYCy
NDeiVtF3/jwT04bHB7lR9n+AiCSLr9wlgBHGdBFIOmT/XMX3K8fuMMGLq9PpGQEMvYa9QTkE9+zc
MddiNNh1xtCTG0+kC7KIttdXTnffisXKsX44B8ECAwEAAaOCAd0wggHZMA4GA1UdDwEB/wQEAwIF
oDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3Nl
Y3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEF
BQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1Ud
IAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIB
FiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAy
hjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJAYDVR0R
BB0wG4EZcGF2YW4uY2hlYmJpQGJyb2FkY29tLmNvbTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNV
HSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAdBgNVHQ4EFgQUxJ6fps/yOGneJRYDWUKPuLPk
miYwDQYJKoZIhvcNAQELBQADggIBAI2j2qBMKYV8SLK1ysjOOS54Lpm3geezjBYrWor/BAKGP7kT
QN61VWg3QlZqiX21KLNeBWzJH7r+zWiS8ykHApTnBlTjfNGF8ihZz7GkpBTa3xDW5rT/oLfyVQ5k
Wr2OZ268FfZPyAgHYnrfhmojupPS4c7bT9fQyep3P0sAm6TQxmhLDh/HcsloIn7w1QywGRyesbRw
CFkRbTnhhTS9Tz3pYs5kHbphHY5oF3HNdKgFPrfpF9ei6dL4LlwvQgNlRB6PhdUBL80CJ0UlY2Oz
jIAKPusiSluFH+NvwqsI8VuId34ug+B5VOM2dWXR/jY0as0Va5Fpjpn1G+jG2pzr1FQu2OHR5GAh
6Uw50Yh3H77mYK67fCzQVcHrl0qdOLSZVsz/T3qjRGjAZlIDyFRjewxLNunJl/TGtu1jk1ij7Uzh
PtF4nfZaVnWJowp/gE+Hr21BXA1nj+wBINHA0eufDHd/Y0/MLK+++i3gPTermGBIfadXUj8NGCGe
eIj4fd2b29HwMCvfX78QR4JQM9dkDoD1ZFClV17bxRPtxhwEU8DzzcGlLfKJhj8IxkLoww9hqNul
Md+LwA5kUTLPBBl9irP7Rn3jfftdK1MgrNyomyZUZSI1pisbv0Zn/ru3KD3QZLE17esvHAqCfXAZ
a2vE+o+ZbomB5XkihtQpb/DYrfjAMYICVzCCAlMCAQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UE
ChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0Eg
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCAOK4d8
Tq4YSxgjgPhi0IoYHWMLFHYN1PDazmT/xJ/ujDAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNzAxMDIxNTIyMDVaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQDJcwidpNYn3Jhr5MmUwKOuSfY+KH8Bzw0puuVhIUdb
KSEN/utnU4lkYEwOkQpiC/GH/SHvx6dM5Db9Aqk3vwINPrdvGB4JUN2ZJ/mXbp1HMmwZvrpR6Kch
JAfayQKyGN7QTQIylgogHt2jCBCup0r/UrsPvXajGAXGQYR79kYHq1FemX6G1LGEwdFP6EsoDFNj
UaKtGxlsMnYLCjeufq+CmY6pk7TjS4dYDV5c6yrRKUvmeR9bcmzTMYLO50N/Ti+FNvN1YOzLsSDS
wHwULV2y2iO7W/O0OqhHj1d4e9QEi/56HFytbkjrIfDWhEPQIYK/QURptUiDtzKynpIZDhUp
--000000000000b53360066417d158--
