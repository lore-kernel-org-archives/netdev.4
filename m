Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733080;
	b=Suaq8YAx88YoMw9vbXssODpEpNJZRfYMo9MWp9WuySL/IsD1p7j2Cc/0u2SHcZEw8ILZ
	 +u8jyqEm4xFZvVjkhGFwEAgxX4UyIgsWm8+d/keFiIpvELtp8AUiB8bQKCBIe4STvQ/hn
	 1E9vAMqW8t8yQd0NfvB/B2Feg1AhVahZ0W2cDT5spbI3v8K65ducB/lZgsu0S//XfErD2
	 QYEnjmBCUxv3p4CZAqn9PRJAatPfn7cvbCwnU0skFl0H1V9tSTSOLJwBy+MFRhwCYei1F
	 ZXY38E0Na3vsY16GZX0u2X9EWHxoP3zTuMSQe2/v1q1r9+7YVd1QARtuOlgxLTnTntg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733080;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=Wti+SQ7isvjsoavrNTMISUUmcgT3gNdy/WChudnBfgQ=;
	b=HBegMusLYb6Zv/cexqSy6ZCfDYR1uWpxaangp84IkVNtypbsZ6PmXuBivxXkD3W54XE/
	 wMWdH4qEEKjs/ilkhwA+oB4jADIwjjECWUoUqXz9Fal9jgNtfGKZsByaFIf0ZRaeXma3r
	 SpyKE3aGd6yJG0ENK6RcNmd11NS0txao7uae1T1DHcDN3ShhCCpH+or9DNQNEITF4Ujhk
	 ohcywWKPNJxBT6/D/Ul/hVLYaNc+ZKBez1R2DlA6XEjXX759dbZrYhNn3t85FwWiwptTK
	 Auaz9SfhXwQG0HPOWQvPiuPVQ/n4p6268azReHRK1loMwt8sdTSo9FW9P6SSGYbSylw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=T1CUhO6l;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D8C606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=T1CUhO6l
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so3214927b3a.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 04:31:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733078; x=1797337878;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wti+SQ7isvjsoavrNTMISUUmcgT3gNdy/WChudnBfgQ=;
        b=ppgDdBAypzS3K4m3hpEATpRWGISmVUKSdRJLkOxIs3sEXn04mMHMNbyxuri4LP6dKf
         V2kPmjWEdIViw/uMxzwJcP18ei6MNgi+o4adnNW3g58Yvu0VdBUaZjbRE5p3u+dKvGvb
         vukv3FglU1DdYdoYk37V0uOYS5PNyhdwWAgXZ/ALmundH6qxaF0xO8iG8QLSFVylxEgB
         vGLg89N+7BEvVpRAvu9wMWQWHcl/9nWI/fJoD38GmL5DQkDEMTIkVjtN36WsYVerg9SM
         1iG2ef2YQb9NAO+d37myBOnOU3eot6qK+2oazktDmXYffHf4GN5NcjmAyHs0XUObG7ok
         R3vw==
X-Forwarded-Encrypted: i=1; AL+hErHGK2O221EdvbHLzKVOzCbte6Q5MdWME0S4nBtGShU7ZLx4j7kteZk4UydLVg+fEQxOjUxSXuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSfbXahIck9asfy9IdDNuFuVYYLxvUbpLYZUcvYinxM6eZCxWY
	0tHq0rZfZlo8b/sdoqWlXV83EYgG0AzTY3uwYXDOanXKLc+UI8ZyzrHxq8YXgEfRUCyi0Us3vJb
	7oIN7HGCrpbu8zApXn73DnypK/ABkbWDgOeOJQkbUjnsVjBTzQG+TJrf0o3h466JiTOkeMfApsX
	viK25baMYmWg3d0+KPnEicg2ehnnuS2nWNit1SdW3DvXByEnZdv/fJKkBfqrcHSaRN6bBk6BMS6
	WFfopopzBk=
X-Gm-Gg: AZFdTZdsaJPk6m1YiiELkZwNLe+PPGn6XZXYhGMmvFX13Mq2CUL8ASk9k428KEJlPgX
	2SUY9dVx478jIYnkdGoQQziIDbLuySRTrM6zn3vcS8j0UpvTXVw24gMDvOnNJd7haxZ+wjPmx5o
	nWhgHdj1ypTrajmfFOwOeeuFbcFSgQ8bqiB70ud3oRvgCO+AN+d7cWE1EvUAVSlD0/ffY2fR04K
	aslNOtQVVB/KkgPOZmUquLNIUx7KWq+Rir4pFg56xB4ztWSl9/H4gYwCpKDHYb8NldhJoS1yHzW
	BY7F66s3megHgYeESl/67zkkS4+lu+d+qwGxERPixeHG23QUcf+tQ0JfOjBbzKk4qE4IcCUii3+
	QaWcac2AtNtQtDYBXl0IbS5LQIxoMiCIPQM6w6VTg3aKN9aEMODa0+Wd9t/0PBedtezvbZTL1Fc
	TzsLCt8lYppSsdYKW4bLfKnFo0qBo4WWOGibt7NQ==
X-Received: by 2002:a17:90b:3d45:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b5e0653c21mr12558247a91.15.1796733078280;
        Tue, 08 Dec 2026 04:31:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84f7daac3sm707865a91.4.2026.12.08.04.31.17
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 04:31:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so3687107a12.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 04:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796733076; x=1797337876; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wti+SQ7isvjsoavrNTMISUUmcgT3gNdy/WChudnBfgQ=;
        b=T1CUhO6l9jUMjLdluKrjg4mT1h4JQ3BqJbzpzRzUMngwSv6/oWGT2Mge2AwCN5huH/
         eYcza6Slv2kqNvHxXoqIae6d+dr8yP30fJBqVPu7rJQXjoCEG/I2Zo6eFF2ETqimr8Aq
         /LeLvmZ+XWf4aFyX/agMDrbJHBGk3hrQbxm/Q=
X-Forwarded-Encrypted: i=1; AL+hErHleArfxb7l9J+0JXyqV1/efCTfl0pk/Xi9blrZSnD6y6k53s9BVQvq9CCb9aYGQkF39VD12Bs=@vger.kernel.org
X-Received: by 2002:a05:6372:a80f:b0:41b:3e36:6179 with SMTP id adf61e73a8af0-41b3e36645emr1542665637.23.1796733076273;
        Tue, 08 Dec 2026 04:31:16 -0800 (PST)
X-Received: by 2002:a05:6372:a80f:b0:41b:3e36:6179 with SMTP id
 adf61e73a8af0-41b3e36645emr1542644637.23.1796733075912; Tue, 08 Dec 2026
 04:31:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202185628.847699-1-joe@dama.to> <axImmkblZClXc2pc@devvm20253.cco0.facebook.com>
 <0a590691-3437-475d-99aa-205705f81370@redhat.com>
In-Reply-To: <0a590691-3437-475d-99aa-205705f81370@redhat.com>
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
Date: Tue, 8 Dec 2026 18:01:01 +0530
X-Gm-Features: Aa3M54qiHmBCi42-kDf0LU3KFvT2HlKbXGjrpXaw5eHj9BxjqfQFINU8k2hYUyc
Message-ID: <CALs4sv2G=YkfvQcRO0Pg6m=Z3=LOYPOhmQbACmvcwST9eO3u8g@mail.gmail.com>
Subject: Re: [PATCH net v7 0/4] bnxt_en: Make RING FREE more robust
To: Paolo Abeni <pabeni@redhat.com>
Cc: michael.chan@broadcom.com, selvin.xavier@broadcom.com, 
	netdev@vger.kernel.org, Joe Damato <joe@dama.to>, kuba@kernel.org, 
	kalesh-anakkur.purayil@broadcom.com, edumazet@google.com, 
	andrew+netdev@lunn.ch, horms@kernel.org, linux-kernel@vger.kernel.org, 
	davem@davemloft.net
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000cd289a06621e8498"

--000000000000cd289a06621e8498
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:03=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wrot=
e:
>
> On 12/4/26 03:34, Joe Damato wrote:
> > On Wed, Dec 02, 2026 at 10:56:21AM -0800, Joe Damato wrote:
> >> Greetings:
> >>
> >> On two production systems, I saw the following dmesg pattern:
> >>
> >>    NETDEV WATCHDOG: transmit queue 0 timed out 6073 ms
> >>    Resp cmpl intr err msg: 0x51                  x20
> >>    hwrm_ring_free type 1 failed                  x12
> >>    hwrm_ring_free type 2 failed                  x8
> >>    AMD-Vi: IO_PAGE_FAULT  x3
> >>
> >> Since v6, I searched our fleet logs and found the same pattern, a TX
> >> timeout followed by RING_FREE failures, on two more hosts.
> >
> > Aright, I think I replied to everything Sashiko had to say. IMHO it
> > suggested some changes that are good for followups in net-next.
> >
> > I suppose Broadcom can decide how to proceed here after reviewing Sashi=
ko's
> > complaints?
> >
> > Making the free path more robust turned out to be much trickier than I
> > originally thought it would be.
> >
> > I think if this series is not acceptable, I will probably abandon this =
work
> > and move on to other things, so I don't expect to spin a v8 on this one=
.
> >
> > I totally understand if this is not acceptable as-is or has bigger pict=
ure
> > issues (e.g. do we really wanna disable DMA if the FW misbehaves and ma=
ke the
> > device unusable unless it is rebound ?).
> >
> > In that case though I'll prob move on to other stuff and keep my finger=
s
> > crossed that the FW can be improved instead. Either way lmk.
>
> @Pavan, @Michael: can you please TAL here?
>

IMO, considering the core issue the patches are trying to solve, the
series is still 'net' material to me.
Sashiko made the scope larger and now the series might appear like
belonging to net-next, and also if we are to address all the missing
synchronization and edge cases it reported.
Overall the series does not make anything worse than the current
state, so I am fine with including it in net.
But I defer the final decision to Michael.

If and when required, for the series:
Reviewed-by: Pavan Chebbi <pavan.chebbi@broadcom.com>

--000000000000cd289a06621e8498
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
MjAyMwIMClwVCDIzIfrgd31IMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCAGRnkF
spnuCS0Mzeb0EvWEjLna/dBYT+zo2O6sqyHG0zAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMDgxMjMxMTZaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQCXMsscUNxHqPNhI9U34E7zq1zKdcKs8kUuU/09RYz5
y4iZxxUt9nhjz5vSyZ/POVIKloVoWSq7mnO7rZ9FAEK85mRTcOuhBSqj72hMwlMj3xjl/iqv5Tr7
whkOodMVpsRwRJpD2PZQ2F/hLlagYEQwtqiubA6bjtaP03/6qvGVjCty2ba3gAXG/Qh4SGvCfo/r
hPlsjlzf0HNjchD1f80zbFO/5P3ZmL1f5DQVoDyn4WJKTOoOh4PR/nq3OGdJ42dzs/qaHjPcLI+E
A/1lG/db0eZODP3nzDGKOxK/kvV14VQ62ZUxszfKn43WruTX6EBRsjjirC3FjbJOGlVa1EwT
--000000000000cd289a06621e8498--
