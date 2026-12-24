Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098671;
	b=aah5GD6biNR3mZCq66Sz0NzttpotaIK+RVDObOx6jwV6y8xJ2o0B9j/NfZhMt1JaLB1+
	 RiEwg5x9JS5T3HR44/KAP0w699zUJIMvYh+9hJnbotgm2MhNOltC7w80pXzX58MKN5zv0
	 Tu/OPNHvKFeXlKXh+4t+W7wq3wmYQGDwt9GX4AKpwBlmDIFZXf4vfe1U3jtudSlcBli4m
	 KOGn8P48riIDIaAYCg0UNKmRooMaGFR4CKkpQzvGvhzXtnSewti4zkzV3qyuvZYIaQZE3
	 M2fTLe/VHaEtCG+Rwgd18fUBfXx1l3cUZ2cAKscCr0GL91KhV/aRiyd9dm8DYVoO72Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=;
	b=YSat4Vry0W7YAnMXI6/Nl3df/7fqFgYXIx+bQcLISQHJm5eUGURRZbhhVYDoSNpBBusF
	 9usXP1tOhB/ZBizOxFnExYKhdQscj2YXn9eiM+ac/Kw7Zu17tDND3ZOgV5BCYW30IE5Y+
	 6YUZ0VKl9JMDC01efp3zdyrI/7tZitOlOZx5KLESGFvCBChNpqbTKt9Vv2JkfF4rX7OQa
	 T+CcZGsWlARVNXgDevjAIM/a4yABydB/ziFj7gqU4fGbRYYA+MeM1bTrx11Qm2nQN02VM
	 6HGsR9zLu8jv5k7XLe1K/z886mefvUfmTsvL0RLBQU8lfqgFVYXg3NVUfQSGKoTO2rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UgV6gZD3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JW58J4ET;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD9E606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD9E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UgV6gZD3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JW58J4ET
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5ShOM1696752
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:51:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=; b=UgV6gZD3SfD7VdF3
	MDrJY9YkDWJttdgef3DuIX+3OF+L0MrYfoF5NC8k2oVUNoUhNhrOVgsZ4ZQmVEwn
	MOci8jGEuAq4w8t5iDhGd6j86e27VUD2ZFSOaoE2nVDf6//YkOQvzCrVMmK1QTiF
	VRwTpjJBwowkdFwY6k8OwSEKSQFwW5QW9nrQ81MYJ/lbwJRn/JRBXBkqfcwhhuYj
	o52uRREGpptQtw20htyoeDCZ/DFCVtKwWjPyNcc0ckkgRqLrWbyJ52juIUtZvudG
	8Y7YZ9D0kxdHfxCfa+u0Ej0P3H/qCWK3NLvXpBTasKSBSSlmAugi2xpMry2UPjYw
	EtRpGw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yutbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:51:09 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b9128f4089so42700597b3.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 23:51:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798098668; cv=none;
        d=google.com; s=arc-20260327;
        b=ajfB+28VJ8E2Tq8B68RbkIdIubRiGI2nX99KiVUh+3cpjw1CQqHrrOTT7DNG9JzLxn
         688w1H8zVZhN7cvNNP3qRAhwFeHgLbaJGlH0sAIEcBTQZmLoRc9vzGK4YEggB01j52i8
         F0JUTaqXGPalmcMpIl7uSFSN+F5xNUugRDCCWhbsAC9diiGuFJ2iVwUOmMPML6aFA1SQ
         bXmkndJ4bABmObsv8Y/YsncmB4UT5T/EsUbM78KcG8Y7veoBeo/DGdWgZET/nxAjrBtV
         TZOSHUXrEdbIplMMl2M80XgvdRQsHcf0Vb7mqYZWmlxEx8OngR+svk+V3ez9Zt17prvZ
         0Saw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=;
        fh=Sjp52DrHysbY631ff3YnbvGU0zJ0pfI+80ndS5AcWv8=;
        b=AkaPWiPnWj+9GHo6q1Ok4aLYrCDDdNFTwrEOYBRvq/mVp69M8KuYpiLBvviCdw94bg
         qTK0XlYhhlbOlqY4QkQsIEeRa5bSb5d3PPkbqjfrpqiJmkwRt5ulyURPbkfbPnyfl9pi
         ky5GW9MxLsaEq3mFkx0b65Ap+4Em9Ag8VuBkKiDPqhJmsN3xSihXQXS/hjPD+RhwhYhY
         74h/0EjLaBBWezKb3kwXuvs49HlM7GJZJd6sSqGSBVTWEyMOiF9vfQG9W2h484AapiSv
         5tcqRG3cfoPIWY0bBlBJn+tHVPG/PtmM1JkYz517sjecgWwb12XN9kE5ApHKPpgQzKLW
         gdPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798098668; x=1798703468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=;
        b=JW58J4ET72INIbGAiODoXWNDTOGbUlxLRhsewnjAKCAPOdYN0mn8wppwFbyU8AMocy
         1E6WNB+twl86lh4FIacfiBNC0M3F/PeSvKQ3klTtWmrgD9Eym/ANkoOolriHZ0CB5brb
         H0RbPu+nv8c6yvpIezgW/TJ3eKd/dRGkQmpH6Yn3M4alIlnn4AmhagQlYfD3J4sqF/MA
         wkDCTkYDZTDPlW3rmG6UnNqatlph7HOVfM8FeoISTxrO7KnpujgkjbC3XqKAenGXweLd
         OSufHBPjox29lI/BIde/6kkUhMgaSPBIh4CzhP3lB/B7YFXnKHVaAMrGHnR41mjTbgNS
         6lGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098668; x=1798703468;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2B1amAlXP6uGtCgnzj5bupnz0qw2n9GveXOk6Vw5C6c=;
        b=FHBGB7XDOArXlfJSyJvBIZ2LFLAoNyM8AEAGNhZ6wu1/T9qvaxYXl6Web0opLVv7ph
         ijSdYAWXXMhde9Fj1WrgXlTlquXkeZN0syz12F8xn+xdw2STyyhdI9664pPZ/M8Iu7s+
         mQm/5DW83QAy+6PI8cFeIwkCUVzglfX2hxew+QeengzXC/6HHQr4ipiSE/4hfto21HE9
         7QiRl+2w5Xu1ufm8+x98j2TV5iC2FH/SRpKf1V69ObD32ecmLWcq9vgNLXCdWL4JBrj6
         A5v/qWyQCfPGU5vQhLT5ZI9TSv9cNgYPVMuWyTUZ2WUF2cgnYlB4Uo3CfS/dEtiDE2bs
         3TKA==
X-Forwarded-Encrypted: i=1; AL+hErHKoC3yR1A3/EXi2CZ5rsNKrVsE73ppmT+7P8NcDWFYDfMtM36ZbRvnqHXh7CKjqewJzAAq96Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC4ZbDj74speMIdX1u4L4oY+4jAa54jKWQMBL3yC71RuB1CuCk
	78m4jmv3yNgn9FVZOv2f0zugoRcemCpDv5Ovp58QlT1X5UMuDUSTT4dj+ihuCIp12DPhzJdDGqi
	LsZR3u3Bm53r/A5wEOmwacG0h0dzYsuCuANZN5VFTd7QilnJcUUjXic1bdOLSItz1LCKJrUT3UD
	G6j5x/HAl3v+1ok1Dj76goOw3mR67AhA2wGg==
X-Gm-Gg: AZFdTZdFxsVVRKAwvqlUhHVo7b8GGyTT7FqDJ4l/72YiWfxXnPRx0jGRL6LNB0WAo7m
	hyt05PlPN64QkBptE4TRUICYfWsz0LtwXs+jHmEZ9QDnkvBGRQdD4Q66vbO1LTk0ZF7W80iBkKo
	+52glaAXoXEQwhGPVmhvCIN8gnXXgW8II9swpT52WDIz692fvFSpcEECTcpBjChl4qrf7X
X-Received: by 2002:a05:690c:6602:b0:8b9:95d:396b with SMTP id 00721157ae682-8b9192f03f4mr26825877b3.13.1798098668553;
        Wed, 23 Dec 2026 23:51:08 -0800 (PST)
X-Received: by 2002:a05:690c:6602:b0:8b9:95d:396b with SMTP id
 00721157ae682-8b9192f03f4mr26825797b3.13.1798098668124; Wed, 23 Dec 2026
 23:51:08 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
In-Reply-To: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:50:55 +0800
X-Gm-Features: Aa3M54pQ4kcJhjTUVagA69M_7GtKWnPH5zVygB19c5z7CJ5zZ2gNNYRC3X_qy30
Message-ID: <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the PMA
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: b7gA7NwdyaDUf2aEDUJe0RMosdPd2O2D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMSBTYWx0ZWRfX60mJJK9OI5Gf
 rKmrVLg7j7dqvOm5aW8nEAO0GVHC1T0HNKOAcU8Luj+YY190ZpBUljINMC2+KsE54t4KPiEZo+F
 49OWoXEs/NJvhJdUGCyX+Gz7jLsopLhbd2qBy2nHJUarSQFw3WTUzIan4gMsyiLxIitLMmNeWXO
 53661WBsRqzu7ZkcXANPhVumuBln6LxD+e4UXWQShDHbe9TJJZcwajXsnfRol/e5Pnk//2KTYuW
 2bfxJWJSP9GqZzMTQrH6wORCy+I9w89WnR0oNdlxmAPv8EYa2g41dq00pb8fUi61QmmYb36WQU9
 JEdKS439c+2OUb+HD+x2Gt20hsnftPEJ2apoyxI+e9ofzXd8YLiuu+t61eCOANfcYjUqbYOv5nV
 WX5Y1klciTwLwM6ju5bbGMPNvYdqjmwwEJJO0SfrZL64+P4RP9j9eG/xJUVXQMKJJE3EBeiSJhU
 CcEBmNEf344qhSvJF3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMSBTYWx0ZWRfX6zz0ghIY8Xpr
 SyMPFbzAy7hxgS38DBgNr7GmEBHLY+edHiLN+xUmMgNU/bJ3WZjYNuixinwJp0TmhPvBxtyFqk4
 8eB7dIM/S8ddY4curuNf/1kZXW9k6KQ=
X-Proofpoint-ORIG-GUID: b7gA7NwdyaDUf2aEDUJe0RMosdPd2O2D
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2cceed cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=Zlj7IFNMTLvZWLEetCQA:9
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240031

On Thu, Dec 24, 2026 at 1:17=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
> AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
> misreports its speeds in the PMA extended abilities registers. It
> doesn't. The PHY in question was described in DT without
> "ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
> phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
> Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
> 1.11 =3D 0x40fc and 1.21 =3D 0x0003, i.e. 100M, 1G, 2.5G, 5G and 10G.
>
> The fixed list also includes modes the PHY doesn't report, such as
> 1000baseT_Half.
>
> Read the abilities with genphy_c45_pma_read_abilities() instead, which
> also reads the EEE abilities. Set the PMA/PMD and AN MMDs in
> mmds_present so that this works when the PHY was found via Clause 22,
> where MDIO_DEVS1/2 aren't read; otherwise Autoneg isn't reported and
> phy_probe() disables autonegotiation. Keep TP, which the fixed list
> provided and the PMA read doesn't set.
>
> Fixes: 184ee52965c3 ("net: phy: aquantia: add get_features() for AQR113C"=
)
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  drivers/net/phy/aquantia/aquantia_main.c | 16 +++++-----------
>  1 file changed, 5 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/a=
quantia/aquantia_main.c
> index 312bae4927a8..a3c57350d0d7 100644
> --- a/drivers/net/phy/aquantia/aquantia_main.c
> +++ b/drivers/net/phy/aquantia/aquantia_main.c
> @@ -1136,20 +1136,14 @@ static int aqr111_get_features(struct phy_device =
*phydev)
>
>  static int aqr113c_get_features(struct phy_device *phydev)
>  {
> -       /* AQR113C does not correctly report 10G in PMA extended abilitie=
s.
> -        * Build on aqr111_get_features() for 5G/2.5G and add 10G explici=
tly.
> +       /* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
> +        * haven't been read. Set the MMDs needed to read the abilities.
>          */
> -       int ret;
> +       phydev->c45_ids.mmds_present |=3D MDIO_DEVS_PMAPMD | MDIO_DEVS_AN=
;
>
> -       ret =3D aqr111_get_features(phydev);
> -       if (ret)
> -               return ret;
> +       linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
>
> -       linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
> -                        phydev->supported);
> -
> -       genphy_c45_read_eee_abilities(phydev);
> -       return 0;
> +       return genphy_c45_pma_read_abilities(phydev);
>  }

Original patch manually set the 2.5G/5G/10G abilites for CL22 mode,
now it totally relies on the PMA registers reporting 2.5G/5G/10G
correctly in case of C22 access for a C45 PHY.
It does not bring any benefit instead it raises risk if PMA registers
can't report correctly in some corner cases possibly.

Regards,
Hongmei Xu
>
>  static int aqr_gen4_config_init(struct phy_device *phydev)
> --
> 2.43.0
>
