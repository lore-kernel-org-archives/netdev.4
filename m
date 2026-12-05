Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471324;
	b=DyIPUeJUFTGuN9LJ70LVT9xgsW8inv7FVKDD8NgtoThzYrBwMkjNqkmw+aIWWQOQcTqE
	 Y4HFjKA5qkd7w7z3ESuP90+NNMdxmkSs+nLGns4EmHb/eR+N5UN5JjqlBYtGsA7wSjIH9
	 U7P8O+lWnwnoIBbHuAYESTDQw8Bd48jvDETzV9KlQBUb9FYudd2PQGSihFNdxS6VZ13vX
	 skFwqVk0fxaMGZ9dVVthVezA5x8GS42zg5N3f4Cuf7jFZMeG4cjZCosdRTdwUGAbbb6Rf
	 hL4J8RoOLMx8tS8QNrXuh016ljKpqqQbIU+19i6meCZSBxVnMm1x4S9eXekM9qY3zYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XiEEZBU43t62vcE91luiVW3iuG0oBaEFkPZ6ESIuXjU=;
	b=pjmPD3UoDv/uPAhtAMTBKK3c0U/Gg5cqzy4ctH38TNRXTOZoxKWvdgVcwjnTDr+1Piv3
	 JwT2+rjFlWV+ibyVWiGQ1U++A7N/hkGIauH3tSl/7SKJH75eLTWO3AoU+Z5lm2Sdy6aOp
	 Nkf/W41tzEJBCyDFoqb1BZNwDpNpt11LwzIcX8X6ZDP/H7nv55IrAxQ2+B/kzkCM5Pst1
	 dwYitAzVCI6C0CPYsXqQrTg5ZhFotrmR9eIRsBrUX69k4nqElgzDv/ndhm8sMO7XG9rDJ
	 jCcMKgAzW+EG2J0O+L46i5nAixH+PDFUrXGMnN7jL1em80Lnj4mbCGVj2IJQ12ltOmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVFqDWl7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITS5JT19;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19644606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 11:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19644606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVFqDWl7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITS5JT19
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5964fk2256169
	for <netdev@vger.kernel.org>; Sat, 5 Dec 2026 11:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XiEEZBU43t62vcE91luiVW3i
	uG0oBaEFkPZ6ESIuXjU=; b=ZVFqDWl7cLJTVonNs9qpDWDwAtqzkxLK/iVl0YzQ
	FtHryKxAaM8ovj4PccyjHcMO+ayAkcMG8uFNoMWANJYtuBUCh/1GQaWpflRpZBmq
	1A3q5d8ZlpBELpnB46zLVwadk48CH54oz1w6I9mXtTphnGnCRMTKRSatiqo6ytFT
	l5uFxoM4YHRwAV7T4KGmyXSyrY5zzTfya6rgLx55IB/voWZhQrlSzIiAVFdmFRZE
	QW6OEsOiQDUahjLORwsXm6ltz/AfBNjWx7/ZriWCeHrkNE+C7Yydj/ax0h6VwS3l
	F1AZWEWGP6Uzg2gu05cF08ZyRunb74EwnRV69Y6B832PHg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh0tmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 11:48:36 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f017abc82eso505016e0c.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 03:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796471315; x=1797076115; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XiEEZBU43t62vcE91luiVW3iuG0oBaEFkPZ6ESIuXjU=;
        b=ITS5JT198xijzaQf+IEDjoi3CEDPeXchhH1sqEg6OFWwuWNhyytcIpYUYy5UfdVNtW
         bs0KnKGKsBK5uN+Nk6rpHTEf7op7f8TNZkfgdD591SP7UMsevgL+3SRDWhnzR0aRu44C
         G2vP3ybeiczOWeF5dqugO/Lr8oGdR4DPr9aNQ48Sdad6n57zX2musaq0PT43EUH2hwVv
         sHN+mbfG/Ci/7COchPfuK9xx51nLldTuRXfJipKrVnOic15hCp+6RQBnw2ifPkrFvFST
         9EE1/VGgbAThu9e95tXCZBV5nDTRjeL7jd2Zcxs3XCJGGywzuopwBdSyOtKxdyNL1gIH
         Rf9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796471315; x=1797076115;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XiEEZBU43t62vcE91luiVW3iuG0oBaEFkPZ6ESIuXjU=;
        b=ylmbmitLGHzl52+oY+9hn0l/0QM6jsnsVCyj9jvH8v50P7WNhyF5Fb7EFCUd3uqFwk
         h1YtQscKec11AaAf29eOFNG5Oe2iAzDRE34ZZ2rOGNxRNGXlCRbblFzd7diLU1y7IkaR
         CSZ8r87UQcNE0FZFnFZtKOKX4poen9WhYuXfJxldhj24pjmgiwDopMZpq2P9vZz1e5VK
         i/WRQUF6DfcF6rN9Am7TsvDaPOPBqtltTzdnupo/Vb3ZSEnO2oSCI4sb/kqpasSOzVQB
         gSyzQEhwGD7Y7CRBuRDQHxC2ulUoGbKPtBz6K+XrDhbbZzziMq21bJrGHropyFCnFKut
         I9JQ==
X-Forwarded-Encrypted: i=1; AL+hErGFuFBKazN7sIFd2BF1zxVtGO9gdXXmDaAEn4JWP1xT/LHYrRy+lfdPLIhL/d5l4ME9wHrn6+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEynpKICo5mRoY52Pfilo3mtUGw2F8NrV1nDA0TalN2YLCkmimT
	zzxxldcFwv2R8BFg1AyblnX4fi6tziZfwE6uI8RKVbWYSjIirynRYvGBRepqLZ+5JipkSEkB80H
	YJbAvQLRnoUSQKunTTcDoj9IexA79WnyRYs+Fg4KeriiMjsWciWXF4G7fJKg=
X-Gm-Gg: AZFdTZeEGE1kTsz3Aa1TiEezpZ0yBdoSiGEgkUS0jsCH+vlmKuPTDUSxPsEIg5lGFri
	Fj6OMOlepEdWaT9ZCGqLsckFExqD98+LsiFq6nULE1Qxm3q6NmiGLXnCCsTYui1qOoRBZ2i+NPW
	k3EaMCjUykjvClHdJy5NdIa3ilsotHBoaE+komGwSspXWn78yXLVm85qG483z+h4FuHKYaMjLyX
	AKt3x2EyfWky2wGly0IFQwk/UoT4YPXFfPV1gxsXR/dsBRkCP2kEFBUsctO5QnxMGJ0ZUjZtJcX
	DyMxpak41iU8h9pz2xZ4Zg10lGJyQ3hMrQeP++3mpnTpHHHYybXCdvNuXqLQhqnegXZl4CbB7F9
	MQ4L+y6/GbdI0ZpkMtVCYJN/MF94BJ1tk0xI/4Hx3XgkhEJjec8LCHTHPqiyGJg==
X-Received: by 2002:a05:6102:3ec9:b0:7d0:6db8:dc43 with SMTP id ada2fe7eead31-7daec867f55mr4151923137.24.1796471314659;
        Sat, 05 Dec 2026 03:48:34 -0800 (PST)
X-Received: by 2002:a05:6102:3ec9:b0:7d0:6db8:dc43 with SMTP id ada2fe7eead31-7daec867f55mr4151882137.24.1796471313953;
        Sat, 05 Dec 2026 03:48:33 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm11474884f8f.35.2026.12.05.03.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:48:32 -0800 (PST)
Date: Sat, 5 Dec 2026 12:48:31 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, Jose.Abreu@synopsys.com,
        boon.leong.ong@intel.com, horms@kernel.org, andrii@kernel.org,
        eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
        song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
        emil@etsalapatis.com, ihor.solodrai@linux.dev,
        matthew.gerlach@altera.com, boon.khai.ng@altera.com,
        linux@armlinux.org.uk, willemb@google.com, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
        nb@tipi-net.de
Subject: Re: [PATCH net-next v14 2/5] net: stmmac: remove software VLAN tag
 stripping
Message-ID: <axP6DyBA-92gZtO9@lore-desk>
References: <20261204-stmmac-rx-mb-v14-2-5506796fd39e@oss.qualcomm.com>
 <179646788129.3146.10432733850677593398@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="77XUscDjRDU+qUOK"
Content-Disposition: inline
In-Reply-To: <179646788129.3146.10432733850677593398@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0NiBTYWx0ZWRfX+nUsn1NuX2pU
 oh3ZGNoyHA5FrHU+3IcOdJgw8IoM1K19f3Bgy0tvqxGS6/Uptye0cWW4gxVaOKS4uPaGqJFZdLw
 3tbhGoEH7S7C4kTIDuCnb9djhCEtipnBlOfSBMRxadZac5SatPAokx3x/45CAm4LfB7mJX0eb2g
 MT/ox/WQ8yb9CH6MQwFkpQoQGkHED5339rLsG++c8dLI+Sycx2gAbaF6DyQxUIDnk2n5CzYzof6
 9XnkxQeDUkWy52sxF/uNbpKs+aQ446JuKa83j0AjhgYlKpup/h5OGUogRkgnAoPRribgq2f+uFG
 iG+HIon0x67vDCmFoPHw/Mxo8CtZN2UMm3kMhtvT2DFSFohf2S2COFiXKoCsf0252vRqjIWA9+Y
 lZp6LNoXL7x1paHCqmegPWm9isOmQWa4KFExTZUOAcGuF173q8n5nVImT6y0Ts6H8dwpHpARynL
 XlEj4sCPH0Ak4/N5Aig==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b13fa14 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=9R54UkLUAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=yYRB35bOVUg2bXbUDdYA:9 a=wPNLvfGTeEIA:10
 a=JzKZBT1h1_UQ6mc5CisA:9 a=XD7yVLdPMpWraOa8Un9W:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-ORIG-GUID: uaJTZUeJqEiAPLM_YYtuwvmp_CAaadDq
X-Proofpoint-GUID: uaJTZUeJqEiAPLM_YYtuwvmp_CAaadDq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0NiBTYWx0ZWRfX4FaWBdIEeaWb
 B5SmtWYEFVDJJ2wZWU8gMzABEePe96htmibEXi7tK8PZn2Gdbk7AVQOD4hqcrRVyojDw1MLZ00I
 r21J/1bEhJ7teIol3d95AmqKjYNw9ac=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050046

--77XUscDjRDU+qUOK
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 05, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =B7 High: 0 =B7 Medium: 1 =B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>=20
> - [Medium] With this patch, the PHY is allowed to stop RXC in LPI on
>   dwmac100/dwmac1000 and on DWXLGMAC builds that have no vlhash/vlins.
>=20
> --
>=20
> net: stmmac: remove software VLAN tag stripping
>=20
> This removes the software VLAN stripping fallback in stmmac_rx_vlan().
> stmmac_has_ip_ethertype() is reworked so it still recognises IPv4/IPv6
> behind a single in-payload C-tag on RX. NETIF_F_HW_VLAN_CTAG_RX and
> NETIF_F_HW_VLAN_STAG_RX are now advertised only on cores that actually
> provide hardware RX VLAN offload.
>=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index b3524d46863da..c429cb9e1ccbe 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>=20
> [ ... ]
>=20
> > @@ -8282,15 +8255,15 @@ static int __stmmac_dvr_probe(struct device *de=
vice,
> >  	ndev->features |=3D ndev->hw_features | NETIF_F_HIGHDMA;
> >  	ndev->watchdog_timeo =3D msecs_to_jiffies(watchdog);
> >  #ifdef STMMAC_VLAN_TAG_USED
> > -	/* Both mac100 and gmac support receive VLAN tag detection */
> > -	ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > -	if (priv->plat->core_type =3D=3D DWMAC_CORE_XGMAC)
> > -		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > -
> > -	if (dwmac_is_xmac(priv->plat->core_type)) {
> > +	if (stmmac_rx_8021q_offload(priv)) {
> > +		ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> >  		ndev->hw_features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> >  		priv->hw->hw_vlan_en =3D true;
> >  	}
> > +
> > +	if (stmmac_rx_8021ad_offload(priv))
> > +		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > +
>=20
> [Severity: Medium]
> Can this change let the PHY stop RXC in LPI on cores where it never could
> before, with CONFIG_VLAN_8021Q=3Dy?
>=20
> Before this patch, NETIF_F_HW_VLAN_CTAG_RX was set on every core. Now
> dwmac100/dwmac1000 have no .vlan ops, and dwxlgmac2_vlan_ops has no
> .rx_hw_vlan. On those cores without vlhash/vlins, NETIF_F_VLAN_FEATURES
> is therefore empty by the time stmmac_phylink_setup() runs:
>=20
> stmmac_phylink_setup() {
>     ...
> 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> 	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> 		config->eee_rx_clk_stop_enable =3D true;
>     ...
> }
>=20
> Because of that, RX clock stop is now on by default for dwmac1000 with EEE
> and for DWXLGMAC without vlhash/vlins.
>=20
> stmmac_set_rx_mode() still writes the MAC address, hash and frame filter
> registers through stmmac_set_filter() with BH disabled. It does not call
> phylink_rx_clk_stop_block():
>=20
>  *  FIXME: This may need RXC to be running, but it may be called with BH
>  *  disabled, which means we can't call phylink_rx_clk_stop*().
>  */
> static void stmmac_set_rx_mode(struct net_device *dev)
>=20
> If a multicast join, unicast address change or promisc toggle arrives
> while the link is idle in LPI and RXC is stopped, can the hardware filter
> end up out of sync with the software lists? One example is a missed IPv6
> solicited-node multicast address, which would break ND until the next
> set_rx_mode call.
>=20
> The commit message acknowledges this window and says a dedicated
> follow-up will fix it. That follow-up does not seem to be part of this
> series. At the last commit of the series ("net: stmmac: rework stmmac_rx
> to support XDP rx multi-buff"), stmmac_phylink_setup() still uses the
> same NETIF_F_VLAN_FEATURES gate.
>=20
> The patch also carries "Fixes: 534df0c1724b", so stable could pick it up
> without the decoupling change. Could eee_rx_clk_stop_enable be decoupled
> from NETIF_F_VLAN_FEATURES before this patch, or in the same series?

As previously pointed out this issue is not introduced by this patch
(CONFIG_VLAN_8021Q=3Dn) so I think it should be fixed with a dedicated patc=
h.

Regards,
Lorenzo

>=20
> --=20
> Sashiko AI review =B7 https://netdev-ai.bots.linux.dev/sashiko/#/patchset=
/20261204-stmmac-rx-mb-v14-0-5506796fd39e%40oss.qualcomm.com

--77XUscDjRDU+qUOK
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxP6DwAKCRA6cBh0uS2t
rA0lAQC3jtqrB74JSCSdl5H4Yyf/cV2apCHmY9VfJ7JHt4BsGQD/bd969MIZF3BM
+p6DXr+2a23eeHjeLjFKzxFc95IEaAU=
=SJCx
-----END PGP SIGNATURE-----

--77XUscDjRDU+qUOK--
