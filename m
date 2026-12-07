Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672759;
	b=opiDQ8ZfciVWZlugMzwjOuwOJTCc8kp3UKmUl8DlvId0rNyKJwFzFE8i1FJwFsEJ+rer
	 /PZ3HEL7ZOjiODV3s2PDdTmSEvxDqg0qyyFH0Czrjby1avbHnRgmK1mXR3tHvgLK58f67
	 vY3i+/+KZYfs6xlPDbMBicnYe1UguCqC4bHUEYFV1NayAUu0J5BXoCXknKJNugQMm/150
	 DSAlxNQf9id/Ljx9l66RLipuyfbnbL5rbmlzzbLeqA1Pj6vDjSoeJRYVp98vt4EJ4LreE
	 opBZf/986iohuHFywjMtnOOlVW7Augq2EfbQM5zbPmqCz6ayMf94evDh0W9NYDM2f8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672759;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:X-DetectorID-Processed:
	 Content-Type;
	bh=EJQzQc2viojBOE00yWs4rOIcbvIBrBtJ9jvMIC4g8QM=;
	b=YA5/D81RFCbXKuoI90FsXnuYHvElCE3ojN1QpFJQ2MlgVImxm37WYx274FuCLqCHShIf
	 aCdLqc8QPpiSBofvLuIbFyybsIdmKhTLetvAcYjpLWv92IR6u077QwcyJrmJlGwVsBCtq
	 WNuKBd7aukBVki4SJgd0HVm97Ze4QuCKYE9cQbuaE+LfL6A3Fzfhs7+bpA7ZfGFqmBCnP
	 qYd3kLoZbAsEp7b8WrsVX0ugrowiL7aCvppb1EzfLfv3LQIAyWLH7+Bn176hcQjYMEVWU
	 9THzP1/GldwI+6+5iOn5iBQtIKgUctVW6R60Dss4eOIPcmf88pRIU8WzzUWhlD7vNKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="TkDeA/WL";
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F70B606A31C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F70B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TkDeA/WL
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso313658a91.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:45:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672759; x=1797277559;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EJQzQc2viojBOE00yWs4rOIcbvIBrBtJ9jvMIC4g8QM=;
        b=In8rw+ik3paux/UPe9Dc+WqO5JP2YcPEtLFJK/ImdB+c1CgfQ7oinP5nvmK8NIvcZy
         fJSZWfAUl2bOfhODGXEIUZephgrfaBNN3Zo613d4JVM1o/QsVmXQRe6ZQ9z1P1xtXUVP
         CYdolIVdI7ZZFrxRjs8v2xkvvPiJFU23JzDOdattrS6RkGjnenn40uHThfyOYtFgQ14c
         /Sx6yeOP+y+YElVaXhgA+hTO2R8uSxaC7bmi8XaVH7tc4a7ktGPYCYPBfhtWWR2zq4hH
         vkTypZIWXSYIaANf1QmfV+sbcVUj8psKiAsdqTU7AbIkBiioklLTkDIMqWnPmDzGYwZK
         9CfA==
X-Forwarded-Encrypted: i=1; AL+hErHMIouDNBrAIv3D5IIku9x/3WokngRrj8J2xREpTzILlC+Q5R4ie2w4ibw9/E8FZFwdGriZpaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUWNvQoC5pVOjr9gLWH98eeBroBh4J9bbFp1zRy22w1GV7TvIk
	2Qr6eNREOhpPXFbWMOh7A1667WDuIpV5UMqhwDVddoT7zpKyodavFARFI6XuTpo5mkrh8YZmgb3
	6b/9b3QQdo+hsWvTb1ih5lUrP3QCLQsrs2rz82ihNLYhMsECyL/4SbD43xGCja1yWfdobDRfpVV
	Mg+AyW51aXq26TD7eB7h8GCt1TJsZflpvmHsSBML3X6/ZIk+3ZW2gJMsRkM5tZHpY/Qx0DOMZ03
	xQe724xcmQ=
X-Gm-Gg: AZFdTZecz22sXk9joe0QHqrnTafpoDxwMmb4t0jypz332qaQJAiVDqqqU9r6s7Jiv/a
	v0wKYgKZGdOLSwuwLqMkgsJW+X/EtwN+JDa3EbzxPhP8VDaWJ+rOmmsVhIZqaLEN/1C7RsM+dic
	W6H63eK3XvkmmdoaMQee9DP9JoB3U6QlG4q1StdcWTs8XJb8Wrbz2MH66L6kf2zw7uQZiuB9b6/
	xLRvPvlvngbmUv8Iek91YU+6RsOevvduF3q9Rv38sqzaF1+T875JUgcRww7yYWSEOxRTaW7/K4K
	Q4AYu2EolCoiPWEI51OEVRtyMIPMrXRYoYFUAttz50scuUO4UXqZizP8TeR1PpRrynQz9Y2s74c
	oqJEXE9aAukU4XInhjYzPYfS+2nyPj9xDph6X/w7ybZyOfZsUzLORDugqhPLFx2JdKSE9VFcQLj
	NFOezPLOlN9EHuR+jtNDCUctzjVu3L1URI5u0=
X-Received: by 2002:a17:90b:224e:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b5e063ebadmr10864328a91.34.1796672758525;
        Mon, 07 Dec 2026 11:45:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84f169f25sm5609a91.0.2026.12.07.11.45.57
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:45:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6ba810fb848so2888980a12.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796672756; x=1797277556; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EJQzQc2viojBOE00yWs4rOIcbvIBrBtJ9jvMIC4g8QM=;
        b=TkDeA/WLkRzZSW114uWytMizaXhu8BsTJkZdlIY56zlrf+uiIhlMqzTje+qmsKKW0d
         KhAJ2P/IPSmMoX63pp1OOPm7Q2ui/knZCsLzVQontLJGS8vgw+dtG5zTizZz9Xw1OdTY
         h4gdEudZJJaGahNbgLDxuCG1a8f7h0//S2FmQ=
X-Forwarded-Encrypted: i=1; AL+hErHF2+A93Tc+mx4DVw68VkrBviUmJqGUPj1TVPuehqXpP0ajRHNKPNyiQYNaFY2FempXlEMGHs8=@vger.kernel.org
X-Received: by 2002:a05:6402:4445:b0:6ba:85f6:9b4b with SMTP id 4fb4d7f45d1cf-6bcc125d15fmr7130580a12.41.1796672756631;
        Mon, 07 Dec 2026 11:45:56 -0800 (PST)
X-Received: by 2002:a05:6402:4445:b0:6ba:85f6:9b4b with SMTP id
 4fb4d7f45d1cf-6bcc125d15fmr7130572a12.41.1796672756193; Mon, 07 Dec 2026
 11:45:56 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204200334.2294555-1-joe@dama.to> <179650142046.3148.16138117899076184982@kernel.org>
 <axb7NUUCq8cjf/BG@devvm20253.cco0.facebook.com>
In-Reply-To: <axb7NUUCq8cjf/BG@devvm20253.cco0.facebook.com>
From: Michael Chan <michael.chan@broadcom.com>
Date: Mon, 7 Dec 2026 11:45:43 -0800
X-Gm-Features: Aa3M54o-3J1HdIgOIovuQmewBCRg59cGCmC8qXz17DJj1AHTOc6t4OvP_9_Y4XE
Message-ID: <CACKFLi=kCau+yvw9aSoEwyCYbbDG9bgCKSWRnJPSEAujg-ZxHA@mail.gmail.com>
Subject: Re: [PATCH net] bnxt_en: Fix NIC lockup caused by stale NQ consumer index
To: Joe Damato <joe@dama.to>, netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, 
	michael.chan@broadcom.com, pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000073855406621079c0"

--00000000000073855406621079c0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:30=E2=80=AFAM Joe Damato <joe@dama.to> wrote:
>
> On Sat, Dec 05, 2026 at 08:10:20PM +0000, netdev-bot+sashiko@kernel.org w=
rote:
> > [Severity: High]
> > Does this new branch also run from netpoll? If so, can it leave the NQ
> > disarmed with nothing left to re-arm it?
> >
> > poll_one_napi() in net/core/netpoll.c sets NAPI_STATE_NPSVC and calls
> > napi->poll(napi, 0) for every NAPI on dev->napi_list. That includes
> > idle ones whose NQ is armed in hardware. It never sets
> > NAPI_STATE_SCHED, and it does not schedule the NAPI afterwards.
> >
> > With budget =3D=3D 0, bnxt_poll_p5() never takes the budget exhaustion
> > break, and __bnxt_poll_work() does not set has_more_work. Suppose an NQ=
E
> > is already visible, for example a TX completion for netconsole output
> > that landed before the MSI-X fired. Then raw_cons advances, nq_moved
> > is true, the loop falls into the !NQ_CMP_VALID() path, and it calls
> > napi_complete_done(). That returns false right away because
> > NAPIF_STATE_NPSVC is set, with no reschedule and no timer.
> >
> > The new else branch then writes BNXT_DB_NQ_P5(), i.e. DBR_TYPE_NQ.
> > bnxt_disable_int() and bnxt_queue_stop() use the same doorbell, through
> > bnxt_db_nq(), to mask the NQ on P5 chips.
> >
> > When poll_one_napi() clears NPSVC and returns, the NAPI is not
> > scheduled, no deferral timer is pending, and the NQ is no longer
> > armed. RX, TX completions and, on ring 0, HWRM async events on that NQ
> > would then stall until the TX watchdog resets the device.
> >
> > Before this patch nothing was written on this path, so an armed NQ
> > stayed armed. The comment above the write also assumes the NAPI stays
> > scheduled, which is not true for netpoll.
> >
> > The legacy bnxt_poll() handles this case explicitly: it re-arms with
> > BNXT_DB_CQ_ARM() when budget is 0. Should bnxt_poll_p5() do something
> > similar? For example, it could issue BNXT_DB_NQ_ARM_P5() when budget is
> > 0. Or it could avoid calling napi_complete_done() for budget =3D=3D 0
> > altogether, as Documentation/networking/napi.rst asks.
>
> I think the above might apply for Bj=C3=B6rn's patch which was just appli=
ed [1],
> but I could be wrong (added Bj=C3=B6rn to the CC list just incase).
>
> Maybe Broadcom can help: does a P5 DBR_TYPE_NQ write cancel an interrupt
> that's pending but not yet sent?

Yes, I think Sashiko is right.  BNXT_DB_NQ_P5() will disable the NQ
interrupt.  So netpoll can leave interrupts disabled forever.

--00000000000073855406621079c0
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
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCBhjCL2
KWosBH/mc91ODfx2zL4KbGoahIwuoYeU3RxRqTAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMDcxOTQ1NTZaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQAZm5IIkIpmT3GWBPfLY8oHTLqdgRmtpELOb5+fBqUf
06ck5E/vOpddZ62R1QVGbk9wmOlivpOEt39IUBJhiZ8qavshefa0lqbvpLZ3nSzOA8ZOOG2WdqEn
l7fQkgC5C0aGSCd/YlQrf+vdigJTjGNWv1sBSr4LDN9PCA4ATBP1MfGnpoefhmzDQF/LdWD/q8gq
g2ycg8DQqq72x9aLZhFR0KL5IYAEz2GTaziut901bGGYZplM8sYVTVSdHSsb1f2ypZtFDPNYSqtM
mlOa6AVm4rKTBZf7Z3VzEw4dt0ilOphEWHPDG/nGj+HO6eT/kfM75NO0+WtzsDcTC3+PkECr
--00000000000073855406621079c0--
