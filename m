Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798904262;
	b=Y3o4qjWqJFFsLEsIn1Iflg0X/hKvJjMJI4S2hCXm5AYEblMOeEIQFwcHH4YmHGSFJPSA
	 zaUBvtZfzGCy2O7Db6tatoDzLx/NIhXzixMjMXgjkW9dEMfm5XVy5a8qr0lywQL5mzcaU
	 njI6uRxuckl67EiNVJBY5WNXpbl4dl2p+nnQyKLzEI9riJkDImeti+44tWdR3upuug6E6
	 WFISmqdL+iqCdltc4/80/tLWt+y470Iy+bhB3vygE8563fTe4fHzszMn6Bw+3FbciKSir
	 V0+VQhVobxUJ1/2SEGu+UMYpLCFhfleKpjdP4AOagE8jcmRVxD5IqqVondK+gzl3YBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798904262;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=QCcElBJ+2g5uxyY8EGHgPYSi7R1airgEUt3KH+boMew=;
	b=Q7OcWF2RG/4NiX0pT5TH3zse9mhy3hTDxfsPIjyyLQ5Fp7LT3dtXH96kiccnV7G4H/7s
	 H1WJ9o7rVuJX9zZqehOyNffBltncrVAHqu15yqZ73aC9tYJPJvGAENzVcinOblyWrWiUB
	 76CDKLUZcFjeSvPq7Zg6M55e86wWovcFyvP+p6dIoYJZYngbKyPDGqrTtY+QAD+eZ5+to
	 xfAfgnPleo+JF/KWsYNwOX++dVU4jr1uu9iMiCL5Vqn1UFXKTGBTuvhkrFDUU0vfylyuQ
	 OHWzF9CXthGKaYUSj4N+MJs6U1CXXbvUclxDw1nJ+8prARxejm2kVhZnLqcPhDmt1/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Se3qbhS2;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF167606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 15:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF167606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Se3qbhS2
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so4759741a91.0
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 07:37:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798904261; x=1799509061;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QCcElBJ+2g5uxyY8EGHgPYSi7R1airgEUt3KH+boMew=;
        b=rLw3BTicBgp9swT25saAaGT8oiR6AIKpk+A8uXyYEkVij7szIG1krIgMsLAjrPDe6S
         kHEEcEyFblfuCLi1LCo9b++vP/kRSqFi+42bWB9IXFMEqfkQqdJ3guLZgjPgVx+bp9ep
         KWIy80+s7UYEs5mlpz1LyW69MLPf39FEv0wRA0vCoJz7ID9FmuRF1A6rvxgZu0DPumHc
         nGO5t9/9eGXzaDXdOmZYfdAJr8y33dKPBniWG+AZMwHPJ7yNEBZFfxyesLgqfzqYS8G8
         zWFgq090ObhODFpBsjK8PtWnynvv6ld/TEphQMqA4mfPNgOB0HccLGvVQ/hBpDONeI8v
         JqvA==
X-Forwarded-Encrypted: i=1; AL+hErGyNuUKv/Zn3QPFyJaI4qvQJsl6lPFNihT0Rvt2sYDAxRBnuKW1uLsDe9d/EnEN4PcjgWt5wIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXj82HuwAGh3eqc9bR1fM3XRhouGYgC1cqG4lXOwyVFmXLuR8l
	xFgBa8/Yf5h0tLAzWEGZfssJoM4DoLTkBHeU4AP5g477p9YeChQ4AdhKnlgE9UqV4hxAF9xUqym
	d49YSvUSf8Wu9kdhX7rBa+iQ9BZVv7peIe9b88iiTg1nSuHOPOyGf9YIFfD++5wOJE72GuzW8dz
	hXmOmjm5qNZbXCcfhis6ZbMDXjyxi+AlMxAqcvdNftMWcjCdVegu1tdZ/S+3MDWyi3lazzqH0zh
	HJXTPj+gWiKng==
X-Gm-Gg: AZFdTZfL+luh7966c/s51aFOd1VWfEV48SmMKsQthHWYBjZCOlTP2pC2TXFw8eqUNzi
	6aXAqfWVUAVh4xpR921L4zU3QwTRJ+GWzauWLaDu/DYPRSiRDR4IOSVFoGgrMZLh2LDvo6KlzS6
	sk0H/bXzi6HYIW8HvmlJ73r2muVBlmco9uN9vuwbzg+GpN0BNPTnZXMep5g0QJeF1v/Svum526V
	p6wswS8nbiV2/tXBXAsPfOVgLpKtR2Xv4bgNwE/E7Cf/8GWiKBAKwuuuEB5Z0+a81nwECkhrYHQ
	JtTcE7Dl3oNjdt7wC4FsxSWAZg3hdz31THOOUubAlBDHY4emxabZy1MeGmDkOk1x3PMCwC/BgLK
	LbE+6dXiaidE/Grw8AAQqG7Jbkz73esNIBygblSAxsAR9/EbUpEhLrbw5aYfFF5fnZQQ97ZjYMy
	W+jfrhKsEkdCcRt/hqVFt+zTYuCU0SQ34aLJbx/SZgb6dO8w==
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3bbbb0e89bbmr25204839a91.9.1798904260807;
        Sat, 02 Jan 2027 07:37:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc63fd78d8sm7022117a91.2.2027.01.02.07.37.40
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 02 Jan 2027 07:37:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53a47041bso76976865ad.2
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 07:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798904259; x=1799509059; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCcElBJ+2g5uxyY8EGHgPYSi7R1airgEUt3KH+boMew=;
        b=Se3qbhS2NrVIcPBE18kzgh+sPQAJEmpwJjRR//YP128nsILtWCTrcbDmqcaIall4CI
         Ty7SR1RQ+LtaZ8mKVi09f2ZXKMw5VF+vFGswn4KoM1BnEBuEDmMqCXR+Y29X3uORDbP9
         FXRUCeiS+z9UDSImXiLi5QIbPV83hL/03bbak=
X-Forwarded-Encrypted: i=1; AL+hErGSrze0Ps+h9CxFdKHztp42H8/clJsFTQUPCOyMWf3wft420RJWztIKc52IdTkRkDUdvP8S87k=@vger.kernel.org
X-Received: by 2002:a17:903:3d10:b0:2e8:3d48:4d80 with SMTP id d9443c01a7336-2f7723a5118mr290550165ad.45.1798904259021;
        Sat, 02 Jan 2027 07:37:39 -0800 (PST)
X-Received: by 2002:a17:903:3d10:b0:2e8:3d48:4d80 with SMTP id
 d9443c01a7336-2f7723a5118mr290550035ad.45.1798904258545; Sat, 02 Jan 2027
 07:37:38 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229095315.2367916-5-pavan.chebbi@broadcom.com> <179879722152.2435140.11989946000991393250@kernel.org>
In-Reply-To: <179879722152.2435140.11989946000991393250@kernel.org>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Sat, 2 Jan 2027 21:07:27 +0530
X-Gm-Features: Aa3M54qaoY0sdWOonuobNNXko4YqRNGAd481-uwuJLmkd06bTH9yhQAc7bffFhk
Message-ID: <CALs4sv1+AAt2Hk8XQzpnPant16nzALmJpW+dTspoDQxLk9qSGA@mail.gmail.com>
Subject: Re: [PATCH net v5 4/4] bnxt_en: Restart DIM after cancelling its work
To: netdev-bot+sashiko@kernel.org
Cc: michael.chan@broadcom.com, kuba@kernel.org, andrew+netdev@lunn.ch, 
	andrew.gospodarek@broadcom.com, davem@davemloft.net, edumazet@kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000005e5985066418095f"

--0000000000005e5985066418095f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 3:23=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> Confirmed issues, not fixed yet:
> - [Low] When bnxt_cancel_dim() or bnxt_queue_stop() drops a queued DIM
>   work, the patch resets only dim.state.

Right, the rest of the DIM tuning state is kept, as it is on every queue
restart before this series. This patch only keeps DIM from staying
frozen after a dropped work. DIM may stay parked until the traffic
changes, and the commit message only says the ring catches up the next
time DIM moves to a new profile. Resetting the full tuning state can be
done separately.

>
> Disputed issues:
> - [Medium] bnxt_cancel_dim() cancels the DIM work once and then re-arms
>   DIM (dim.state =3D DIM_START_MEASURE) while NAPI and interrupts are=E2=
=80=A6

Same as in the earlier review. This needs hwrm_req_init() to fail for
HWRM_VNIC_FREE on close, so that fw_vnic_id stays valid.
bnxt_cancel_dim() has relied on the VNIC being freed since commit
40452969a506 ("bnxt_en: Fix DIM shutdown"), and a VNIC left active in
that case has bigger problems than DIM, as it can still steer to rings
that are being freed.

>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but on the
>   firmware-fatal and PCI-frozen paths bnxt_cancel_dim() returns before=E2=
=80=A6

Same as in the earlier reviews. This predates the series and not changed
anything here.

So, I'd like to reiterate my submission. Unless anyone feels otherwise,
I'd request that the series be accepted with the explanations above.. Thank=
 you

--0000000000005e5985066418095f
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCCi83v1
DfNEpMEZnpmF408EsA90zIai0U789NpVKNQP9TAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNzAxMDIxNTM3MzlaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQB1eYZ8Fp4mMKMPSTynZ8T2UUyoZpd1GrrZxBI1EYib
TNSpFPt7IeH4AGjjsTdj7qRIKCYbK30CclZjPhnmMoYU2PL6zqc0rlTg+o/a0XJorwHVkRxCjPXD
4wEEaBC+ooAAqvzlt8oCh4dIktZeniRS9zliqRiobEbq9au5FZWcjwDWkTCpT/g8kEAC6mnAlnoJ
ir3/T+6ISqAxQQYBaqKBAF+w0QS847MNsl0QN4GPEFpdsjPNwq8mpTB2/Br5F0U8EeaRgb51nHv6
VavnL/I/R4K9aRWRPbMOWxqHjIO+9HO7F3/tByh/eL+gKlOB5eyT/NRXFIgCcwQa4POgEP0F
--0000000000005e5985066418095f--
