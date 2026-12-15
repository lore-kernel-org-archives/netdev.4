Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314152;
	b=n1+h5HATT56NWIo9L3wevVMdjISqrz2vCZEUxBjFgHNOEX1dteuHzyvNLOLv925Gu2nU
	 fKYol5quRN6F5ObPpqURfkNWudQqZUodvhsJrqcz083VYCosSyP0gl3OuNHAz47PqzKIC
	 SFYuzTkuC86EIbXZgMAb+qd35S9A+waspgzz/bfb7HpFWbmJBfl2KxJKhAM7htUJ8QkQM
	 RAD+rZJqCnCHvqUkUxz/8aJ8Wp7wuJ9jziS7TptJf9ZIrN6RsPg0e1OSV6C1v7FxpX0Cu
	 rZVy3RKqyJm1RdWyh7jiSOkbpjrDwYubqM+hzwC8dAKJJ8muupqv6fsE97Luh4f0PGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314152;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=kDjiCO9m1qrczU6HRKhy+woLt27+HzOKr3WfSIx47fQ=;
	b=O7i3k6Jvwq9V+IHVrLDhhJiU+NQKinIicDINfjYdtofmeQ+tBH4M22EW+hj4ug0393l4
	 0p5HETXAfGrSa0X8EyADVakXx4IJhq17LYTTILLs6Q4TCpdsZf+v1PuxVrm+6kyy5KQ5r
	 fTTzs7eQNPbsZli44gHwPY++T/KV1rjednfCqjNylt/rOnl4Wbl2y/DGoCcWvUWhG48mW
	 soN+8k+0bX48dr2kbSpqimRHjlJulu/LCLGXw6FVFKSng7L6KPECJNrcvEZeaiBHh8eZM
	 qh0qypTMzHvnp680cVtwBrJhtQ/tGWRTPK6olgVXyZi938BYRfJZn7/vxn6IuB5QUGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HFP5Hb2L;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF483606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 05:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF483606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HFP5Hb2L
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-38a2dca7d39so562051eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:55:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797314151; x=1797918951;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kDjiCO9m1qrczU6HRKhy+woLt27+HzOKr3WfSIx47fQ=;
        b=lQSn3jrXw5Xh9XP0Eg64iQlOtMviHMVmwgB68ApzbfvCfabOy+6KkH3n/Sys6SQMzt
         iMYrYf2hUPqmcTmKL3GU2P7kaiGUgmZwwrnU2UZbyx3pWoNfz1mOm1LXWv2pSDS6NYHG
         qGxS2W1zYm5EeMH4EUuiBk3/KHcofaCu5mV6W8VeJLcP4pRlKFTjGI9W3Mu3YkqYGfU8
         FPRtRoiseK8rYMqu6fqds99ZaCSCOgLt6hO9/WFawsASvi9d9uUmgpBHh7DZcDCAaAeY
         Pf6MhTi1HgfcbIBZZ60VNXUUxe2V/aTldTsV6rfigrGwgBNkeweALrGd7QAE9MXjlE5X
         BRWQ==
X-Forwarded-Encrypted: i=1; AL+hErEv1yCGJVIzfJAbuLJsL9xncIgRsPm2SsaQkt7PtUiwGq6lDWeAjm2GGPvJpi9MImZkNqHIbIw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PbkaGc0Ll7dSH5KeCyBBnFMhCw1MQlZK4XrhR6dZgzVQupPON
	RflrXveMxpsS8jD01yfH82mV1Vt5yda0KVGnj0IAOgupYtkNEFPNv4E4rCzt+E1kYx4mZ6+XSTb
	JOhV4/5ApcXSg41al0bp+YpPSjowe2gc1qsxa68g+tcJBa+hw+bYRfAXfLnFu8D8+0SD1f1DQdH
	XfbJObgMuAxk+SEYIjdMxKOMC4+lCnKy4jPRjmaTbNnTGAzGdgXvyZ0e9KRiE2e1E+jM9gW0Sla
	lN6S1Pt3Y4V42ynug==
X-Gm-Gg: AZFdTZeh4v2uc1bO4aYzpPEJHaM9qAoB3bvgUOyd3O7Vc3sQJgaPj6IGs1TqXVsmdFM
	4KfYy1aQ6UEIZqiuA/n9DK2C3vG462/hMSOnFlnc15My+yhcJEYEf62O3zQDDwLELkDCh+c5TCe
	ZTLNvRJDgCScgzkzU5a4UQkxUB5LB4Yr2Uj+9rQWVsh+aF8uII+fLOA9mOXQTwaCd52gKry6Juu
	YmnzZ7wNXsYF49W0sCDk/EWS2N1vPBr51M9ZuM53BVFZtI9/pnHiO26GjWEG1SrFJOFpKfqZQJ8
	UrOFRxdSRX6ItHxWlRP1nPJDLxer/hseumSGNWaXCXmNSmVfSskoQ0sdOzhad93NcZaYP7hLyWm
	rQdolEZpFfzBKzNo6fIWG7utsVd8QtaG8B5l+NTivQEf+X37LebnzvyyTAVwix2svmamq5xa8Wz
	mAYEbkB1Ma/B0cC74Of1W5G+Yo35b1SAz9BrDxiQc=
X-Received: by 2002:a05:7300:214a:b0:389:cc82:330b with SMTP id 5a478bee46e88-389fc9666a1mr9899884eec.24.1797314150331;
        Mon, 14 Dec 2026 21:55:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a419709ebsm96567eec.18.2026.12.14.21.55.49
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 21:55:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so707309eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797314148; x=1797918948; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kDjiCO9m1qrczU6HRKhy+woLt27+HzOKr3WfSIx47fQ=;
        b=HFP5Hb2LufgufzpvfadOGxcA4x3h2oJmoVEglu2DTEW6cjtWuh1KMj0ZGmWkb8qBJF
         vWkPRJbTp3HGCB3JvOQ+5oOeb4v1VJt+XkC+SZDFt7Ub/m6tWepsnQDu2A4NiEjRkI5P
         Iwb85J5OcpYBU3O/CHweBUxfQj8FtgJBGVRKE=
X-Forwarded-Encrypted: i=1; AL+hErHCm047HWLoj/YtbHDuYk2qBtor8JX+nrg2yvRJiVPx9na1UwhB4lZu0g0wLV7pjtxWV3XkBI4=@vger.kernel.org
X-Received: by 2002:a05:7300:2215:b0:376:6aea:ab with SMTP id 5a478bee46e88-389fc803b01mr11171555eec.3.1797314148188;
        Mon, 14 Dec 2026 21:55:48 -0800 (PST)
X-Received: by 2002:a05:7300:2215:b0:376:6aea:ab with SMTP id
 5a478bee46e88-389fc803b01mr11171510eec.3.1797314147471; Mon, 14 Dec 2026
 21:55:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179730623930.3231201.14266343274211646282@gmail.com>
In-Reply-To: <179730623930.3231201.14266343274211646282@gmail.com>
From: Bhargava Chenna Marreddy <bhargava.marreddy@broadcom.com>
Date: Tue, 15 Dec 2026 11:25:35 +0530
X-Gm-Features: Aa3M54rUZnAfGPB2KcVtZLBNclD2CX4KjqwtJtlBIrUXKlyNAE4MZNYyfmrWsF8
Message-ID: <CANXQDtZBO-39dR8be9K7h35c1vzuZTZ8=Uufj5XN+WBPKCOzvg@mail.gmail.com>
Subject: Re: [PATCH net v2] bng_en: add the 800G CR8 and SR8 PHY types to bnge_phy_types
To: Alex Guo <alexguo1023@gmail.com>
Cc: Vikas Gupta <vikas.gupta@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000659ce20662a5cf02"

--000000000000659ce20662a5cf02
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:14=E2=80=AFAM Alex Guo <alexguo1023@gmail.com> wr=
ote:
>
> bnge_phy_types[] translates the PHY type reported by firmware into a medi=
a
> type, but it ends at 400G_BASEER4 (0x37). The bnge firmware interface
> defines PHY types up to 800G_BASEDR8 (0x3d), so for the 800G types
> (0x38-0x3d) the index is past the array and bnge_get_media() returns
> BNGE_MEDIA_UNKNOWN.
>
> The 800G row of bnge_link_modes[] has CR8, SR8 and KR8 entries. On an
> 800G CR8 or SR8 port the media is unknown, so bnge_get_link_mode()
> returns BNGE_LINK_MODE_UNKNOWN, link ksettings fall back to the default
> speeds, and the preference for the installed media in
> bnge_set_ethtool_speeds() never matches.
>
> Map 800G_BASECR8 to BNGE_MEDIA_CR and 800G_BASESR8 to BNGE_MEDIA_SR.
>
> Leave 800G LR8, ER8, FR8 and DR8 unmapped. The 800G row has no
> LR_ER_FR entry, and ethtool has no 800G LR8, ER8 or FR8 link mode, so
> mapping them to BNGE_MEDIA_LR_ER_FR would not help. It would also hide
> the 800G modes that the unknown-media path reports for them today.
>
> Fixes: 169f6e8dd149 ("bng_en: add ethtool link settings, get_link, and nw=
ay_reset")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Reviewed-by: Bhargava Marreddy <bhargava.marreddy@broadcom.com>

> ---
>
>     Changes in v2:
>     - Map only 800G_BASECR8 and 800G_BASESR8. v1 also mapped LR8, ER8, FR=
8
>       and DR8 to BNGE_MEDIA_LR_ER_FR, but the 800G row of bnge_link_modes=
[]
>       has no LR_ER_FR entry, so those ports still got
>       BNGE_LINK_MODE_UNKNOWN and lost the 800G modes that the unknown-med=
ia
>       path reports today (Sashiko review). Leave them unmapped.
>     - Reword the subject and commit message to match.
>     - v1: https://lore.kernel.org/r/179707933665.2595447.7615587290635743=
770@gmail.com
>
>     Evidence that the bug can trigger:
>     bnge_get_link_ksettings() -> bnge_get_link_mode() -> bnge_get_media()=
 (bnge_link.c:514-516): link_info->phy_type 0x38 (CR8) or 0x39 (SR8) is not=
 in bnge_phy_types[], so BNGE_MEDIA_UNKNOWN is returned and bnge_link_modes=
[800GB][PAM4_112][UNKNOWN] is 0. Needs an 800G PHY reported by firmware. (4=
00G DR4/FR4 are not defined in the bnge firmware interface header, unlike b=
nxt, so they are not added.)
>
>     Similar fixes:
>     - 2a6d8f2de222 ice: fix 200G PHY types to link speed mapping (missing=
 PHY types in a translation table; the seed's shape)
>     - 4a3a940059e9 ice: fix ICE_AQ_LINK_SPEED_M for 200G (same family of =
missing-200G-entries fixes)
>     - The sister driver bnxt_en has the same gap in bnxt_phy_types[]; not=
 touched here.
>
>     How it was found: by an LLM-based static analysis tool that starts fr=
om
>     existing bug fixes and looks for other code with a similar bug patter=
n,
>     then confirmed by reading the code. It has not been reproduced at
>     runtime. Compile-tested only (x86_64 allmodconfig); not tested on rea=
l
>     hardware.
>
>  drivers/net/ethernet/broadcom/bnge/bnge_link.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_link.c b/drivers/net=
/ethernet/broadcom/bnge/bnge_link.c
> index 3b0dfcf27376..dca72ba6575a 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_link.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
> @@ -50,6 +50,8 @@ static const enum bnge_media_type bnge_phy_types[] =3D =
{
>         [PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASESR4] =3D BNGE_MEDIA_SR,
>         [PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASELR4] =3D BNGE_MEDIA_LR_ER_F=
R,
>         [PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASEER4] =3D BNGE_MEDIA_LR_ER_F=
R,
> +       [PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASECR8] =3D BNGE_MEDIA_CR,
> +       [PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASESR8] =3D BNGE_MEDIA_SR,
>  };
>
>  static u32 bnge_fw_to_ethtool_speed(u16 fw_link_speed)
> --
> 2.43.0
>

--000000000000659ce20662a5cf02
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGqjCCBJKg
AwIBAgIMFJTEEB7G+bRSFHogMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDYyMDEzNTI1NVoXDTI3MDYyMTEzNTI1NVowge0xCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzERMA8GA1UEBBMITWFycmVkZHkxGDAWBgNVBCoTD0JoYXJnYXZhIENoZW5uYTEWMBQGA1UE
ChMNQlJPQURDT00gSU5DLjEnMCUGA1UEAwweYmhhcmdhdmEubWFycmVkZHlAYnJvYWRjb20uY29t
MS0wKwYJKoZIhvcNAQkBFh5iaGFyZ2F2YS5tYXJyZWRkeUBicm9hZGNvbS5jb20wggEiMA0GCSqG
SIb3DQEBAQUAA4IBDwAwggEKAoIBAQCq1sbXItt9Z31lzjb1WqEEegmLi72l7kDsxOJCWBCSkART
C/LTHOEoELrltkLJnRJiEujzwxS1/cV0LQse38GKog0UmiG5Jsq4YbNxmC7s3BhuuZYSoyCQ7Jg+
BzqQDU+k9ESjiD/R/11eODWJOxHipYabn/b+qYM+7CTSlVAy7vlJ+z1E/LnygVYHkWFN+IJSuY26
OWgSyvM8/+TPOrECYbo+kLcjqZfLS9/8EDThXQgg9oCeQOD8pwExycHc9w6ohJLoK7mVWrDol6cl
vW0XPONZARkdcZ69nJIHt/aMhihlyTUEqD0R8yRHfBp9nQwoSs8z+8xZ+cczX/XvtCVJAgMBAAGj
ggHiMIIB3jAOBgNVHQ8BAf8EBAMCBaAwDAYDVR0TAQH/BAIwADCBkwYIKwYBBQUHAQEEgYYwgYMw
RgYIKwYBBQUHMAKGOmh0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5jb20vY2FjZXJ0L2dzZ2NjcjZz
bWltZWNhMjAyMy5jcnQwOQYIKwYBBQUHMAGGLWh0dHA6Ly9vY3NwLmdsb2JhbHNpZ24uY29tL2dz
Z2NjcjZzbWltZWNhMjAyMzBlBgNVHSAEXjBcMAkGB2eBDAEFAwMwCwYJKwYBBAGgMgEoMEIGCisG
AQQBoDIKAwIwNDAyBggrBgEFBQcCARYmaHR0cHM6Ly93d3cuZ2xvYmFsc2lnbi5jb20vcmVwb3Np
dG9yeS8wQQYDVR0fBDowODA2oDSgMoYwaHR0cDovL2NybC5nbG9iYWxzaWduLmNvbS9nc2djY3I2
c21pbWVjYTIwMjMuY3JsMCkGA1UdEQQiMCCBHmJoYXJnYXZhLm1hcnJlZGR5QGJyb2FkY29tLmNv
bTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNVHSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAd
BgNVHQ4EFgQUkiPQZ5IKnCUHj3xJyO85n4OdVl4wDQYJKoZIhvcNAQELBQADggIBALtu8uco00Hh
dGp+c7lMOYHnFquYd6CXMYL1sBTi51PmiOKDO2xgfVvR7XI/kkqK5Iut0PYzv7kvUJUpG7zmL+XW
ABC2V9jvp5rUPlGSfP9Ugwx7yoGYEO+x42LeSKypUNV0UbBO8p32C1C/OkqikHlrQGuy8oUMNvOl
rrSoYMXdlZEravXgTAGO1PLgwVHEpXKy+D523j8B7GfDKHG7M7FjuqqyuxiDvFSoo3iEjYVzKZO9
NkcawmbO73W8o/5QE6GiIIvXyc+YUfVSNmX5/XpZFqbJ/uFhmiMmBhsT7xJA+L0NHTR7m09xCfZd
+XauyU42jyqUrgRWA36o20SMf1IURZYWgH4V7gWF2f95BiJs0uV1ddjo5ND4pejlKGkCGBfXSAWP
Ye5wAfgaC3LLKUnpYc3o6q5rUrhp9JlPey7HcnY9yJzQsw++DgKprh9TM/9jwlek8Kw1SIIiaFry
iriecfkPEiR9HVip63lbWsOrBFyroVEsNmmWQYKaDM4DLIDItDZNDw0FgM1b6R/E2M0ME1Dibn8P
alTJmpepLqlS2uwywOFZMLeiiVfTYSHwV/Gikq70KjVLNF59BWZMtRvyD5EoPHQavcOQTr7I/5Gc
GboBOYvJvkYzugiHmztSchEvGtPA10eDOxR1voXJlPH95MB73ZQwqQNpRPq04ElwMYICVzCCAlMC
AQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UEChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMf
R2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0EgMjAyMwIMFJTEEB7G+bRSFHogMA0GCWCGSAFlAwQC
AQUAoIHHMC8GCSqGSIb3DQEJBDEiBCCxaaRIQguJQeSQs1P1yId+zzKCASeHRNFBNKtaDdfAEjAY
BgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0yNjEyMTUwNTU1NDhaMFwG
CSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEqMAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYI
KoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCGSAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQAZjqui
ktdDGoOKtAZkAmFlLPKwJVtjVNsju6IY4zuuD8TGIm03CZ54G/mIBMQNcFe7O0KzCNUxP6MKh152
woB3+bzBU1rrsa6d9W5YaiqvhqJ+v7pMtxje0qxbCdu5HDFekRw+yoaRUEM7IXsuOzQ5Uy3HvyWI
XMS35PeZ+LVh+3MT11NQYWeXeHuaOO156P3m6DMOWahh8hkdiVxuVvr6He8EFV8wg1nDPyZ+5kF+
74v6yeZP3KLpWpqec+h9ya1BZbjzOm2Elm33zRDRYKAJhc8RfjNOpOcTbu3NgyrcQnf9g3ADsVQT
9zNS41NyWXf8V1CLON0gMl6max00SYm0
--000000000000659ce20662a5cf02--
