Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492022;
	b=yNWOXyTonbBEH+rURvoaixpjiHA8mhYPLYPyZSegiPXXDAuiew+Y8rjeOJaPxOSIW9z+
	 6Od/aMIJet3DAHkng8boG8qYSItsn25d4Dnzb8GgfGlE6J0FEDv8pveKyPk+aNRPFcnMh
	 T5ZQ5fAc5S/RUzZfK50mQt8Mcm95pHuE1/sHXx+4LTRkhEVYnAx4S2ug9d00+N3Kiee4A
	 7TbwPN+22f3sFVmW2jJ68db/q6zI1jgh7v15MMoK7qmWX9zZ16Q9t0dpAIUBgoA2yBLX+
	 B3CTzaxtNZaObtMQUsyVagjPWg9vXQcH8Km42S8ofvT8W6JffQ/5or7qZJmmYrRGmTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492022;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3AooT7mZeE6kND4TBy3ryyK1JmCJVj99P2qydDLjtak=;
	b=tMSC9o0kKmr2ju45JRMzmeYtTsFt9wH9H3jC+0vyISFjPlC3cYeL6xHxqydlnZKvDgB2
	 koz/5uPv1WPsaeq9qb3HN2Znc7I3Fby3469/n8RW2Djm2pLWhQEJ94FjWV5XhNb2UfoFk
	 c+DH9gSu1lA4F7lTLaa6tajXdC3PQnV3d14fx8ywHL8rjoivqmNW9N6jqzMO1sWZI5lL/
	 KpBEgol/eQ30Q8uZGHvaEavf96O3pMUP8qGVYJWuFYf3lIzijmIeLdNUTHlK0MwDR5Q4C
	 QP/og4cdn4/HwGyLecYz6a2+6qbMwZnAxrnbToDV6iVm1oRmew7COyv9xTooNDt07vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nx9kMAyc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D56Egfbi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E654606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E654606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nx9kMAyc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D56Egfbi
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GnVFo2655797
	for <netdev@vger.kernel.org>; Sat, 5 Dec 2026 17:33:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3AooT7mZeE6kND4TBy3ryyK1
	JmCJVj99P2qydDLjtak=; b=Nx9kMAycXrIVfSknc+U8l1/O04s2XkKmWB3q457u
	upvlJFGtZ+IJWmJzPR4NQRjvMfcGbNsVb4Snd1DEP5Iq2o9zSmBK9126s6HLbYl4
	MmAxJkxsXNOmlPeFmr2MkBfWRVDZYnotgeZx0Dsf87Kl1VqjEOmpSorW3Rf+9wMo
	sDbzFKaj1wc8Ey13QUqllaWOeg4z6ZjnKmFh/5moo5aLfdibfOAli532Bl1jLAT8
	DBoyYf9nc8a1KxzYxSkFwx5FeddW0d+/YdEzbyQTfeaAVhv8gztFG5H8vHBK0osp
	7STG0VHWJ/eQuMkc6/tCLRoXa3L9K9+GuAfn+pHSeAwmaA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4shxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 17:33:39 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so295032985a.2
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796492017; x=1797096817; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3AooT7mZeE6kND4TBy3ryyK1JmCJVj99P2qydDLjtak=;
        b=D56EgfbiQ3/VD4eMOj3G9sTrdrp5rvbecXaTh/iWHBiB7JAliWzugu2L/mmnIitv3l
         PsYsYULLbDKWlxXoCuI1ZN0FXef4GjSI0HSm39QWSUc2aywbhVKsoMEuwUfHfyXF1WIc
         2WU/J2d8RULtxClbUmG8KC0ZAsouvZlfCVKHWgjI/MGJyrTVDYoMW5YOboFKK+wnTcFN
         /9BeylvTe5EWHWUvb4Qd8E27vyfZWqR+7xe8y/wrI26kJQWyhL5Rr+opUuzsOeiMQRrj
         xukcpsF9S71FQH8x9w1CI6RoM74NLPr2gMd03Lw++DQWixVVPyzV2fetuZfjmG8LkMBs
         zBTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796492017; x=1797096817;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AooT7mZeE6kND4TBy3ryyK1JmCJVj99P2qydDLjtak=;
        b=ly57mxtpxKTxSXz4jBTMV8qKGepfPeZAU5r8FPkUle5NkjQPEahG9wl49YLBEYMmQf
         DeV8/RlUddw09Gxk/a4ntDDCX6/oGg2fvhmqGL1YdyZr6yjpY79hUyoVvmh5CrFZ+C8E
         0s36tYmSALfdqMToivvKHfEFY4qHZ357PmpnLPEK91j7uFe9stim+WXT79b3jQGazM2L
         y88s6Kf/wLqojIqMuvFAiDQPNk/nzFxAsKFtxmFynTrVtV8XYj/azB8R8BwGAq+/6FWH
         ZhJdODVERuA3i47MSNHdgJAH9NqaGR6OwK0h0I9Mg0qSfO4Ee7xcsOXABDzIA6yHcCQK
         Y3kA==
X-Forwarded-Encrypted: i=1; AL+hErEuX1fD7V+GAbxNHDRtdFN990uLrB63P5BF3QWdHHFAdFeB57kjaULE8C+ewqYFUuIEnB1eKqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CdR2ZUmTC7gfp7KqWt6R9hF243ZXdTQ80S8X/H0enS9SvyHv+
	o0mUwlkhUF1Nj9FbacqdA1MRnk4LSkEIW4Bl1p7cq1JLmvJ5N4Oi2k/mOvwmtY33O7fA3cSMrCr
	GKgtUeZEEZa2XwzkzbH7+49yRgWtOrFl/3RseYuVF325SsmBj6UD+ftjrGZU=
X-Gm-Gg: AZFdTZfJMv2eJVrd/xSrNeKtCCnEyuWnN09r0VfQ9l16LsF8I1DBWeUQYPLR7a8vxi9
	CVvmqn55o7AMQv5N6Cv+F40VSicpzAlIeFHLioi7ePMUuSA6OG/sy9CltEfYCegdq4J1HDQdkx8
	3epU5EEUwaHxD4s1vqXW0/jxHJbFatSzYOJBzzc9FoCu2DSt6d9WwpYfjX7UpNyvEnlgpbUgEu5
	a3ADOLpFSH27gr8mtPWbCqOFLr5mZUfFxt5zRebtrjfzhqhEhLsuJYetICOxGcPiQAUncdvo70O
	NddHRdKT3NnSK+ImyAaRQVVnneV+GNwbf0s6+p9VDmUlQ+nLkk2TVyulkKeVbhiKOX2IiamlIu+
	Nk+j/0cD3G+3Xjdb2gLln+lvabszCoKflAFAIddLwGtldWWxPAX2PBVwKRwo0GQ==
X-Received: by 2002:a05:620a:472b:b0:94a:5dbf:ce63 with SMTP id af79cd13be357-94a827e33d6mr856320185a.19.1796492017351;
        Sat, 05 Dec 2026 09:33:37 -0800 (PST)
X-Received: by 2002:a05:620a:472b:b0:94a:5dbf:ce63 with SMTP id af79cd13be357-94a827e33d6mr856315285a.19.1796492016638;
        Sat, 05 Dec 2026 09:33:36 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm141863295e9.5.2026.12.05.09.33.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:33:35 -0800 (PST)
Date: Sat, 5 Dec 2026 18:33:35 +0100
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
Message-ID: <axRK7-_y0UmjBOHL@lore-desk>
References: <20261204-stmmac-rx-mb-v14-2-5506796fd39e@oss.qualcomm.com>
 <179646788129.3146.10432733850677593398@kernel.org>
 <axP6DyBA-92gZtO9@lore-desk>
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
	protocol="application/pgp-signature"; boundary="tEWd5N3u6r7noC3W"
Content-Disposition: inline
In-Reply-To: <axP6DyBA-92gZtO9@lore-desk>
X-Proofpoint-ORIG-GUID: cc5vUOgcdRSZe7Ha9adtT94jn7o0ww-F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA2OSBTYWx0ZWRfX5Tf2Nxl9ob8X
 r280BBDHmi+XDcd//taT6A3tnxkPAVaWpMzBU17haylWfR8EX5A5r3lTMHTgRip4g2RWgJ5UuOL
 +9q2+12FEOHCVpS318J4RyiI/qm+Z8M=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b144af5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=9R54UkLUAAAA:8 a=pTaj4p7zGUc7cznuJIgA:9 a=wPNLvfGTeEIA:10
 a=-462kB91QjH2YZg2cuYA:9 a=bTQJ7kPSJx9SKPbeHEYW:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-GUID: cc5vUOgcdRSZe7Ha9adtT94jn7o0ww-F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA2OSBTYWx0ZWRfXxhfUaSyLXmIb
 3j2EuG/bjRjAnwT8Kf+gUicN4c8/DOg3EDZL1WCfOPu9V3FjuFIplg+aJGo4Uq0VWTWFUekXnKa
 QKaaaoM8ZA0p0aAdIAUUHGe/+Nq+5XI5ypGtpxx6kVJd0At4EboPDrx/rmnPyWWdt7W6eWFGC7W
 Oyzi8SrDv8aoAVw+26VfPEGYKGCRiwxZ/ozlBUgy2rIctqVUExgpS7yYapcR9CW+6QUghSdSuvW
 MHF2V8ci4DguJcxayYnCW2ZXwCeAy+HsDyzGMMkGZHUb6PghrzNK7ny2vsEBMtH5HI6sPeEj9uM
 V1K1b+ZR5weaKNr0rPsgnOnPEP50QJJHTKERCesAaFcjGYDLdL/kuIcKpwXZxIKS+mi40bq/Cim
 ePIn8rvwWXL79S/3XnRpfC9OAsBlIMOSd38eTDf7Pzl5lyG7Q7U3CPAmZCs9glUUEfz3MzYwG/g
 jeJ0eQ5qAaglzEZmdxA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050069

--tEWd5N3u6r7noC3W
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 05, Lorenzo Bianconi wrote:
> On Dec 05, netdev-bot+sashiko@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =B7 High: 0 =B7 Medium: 1 =B7 Low: 0
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] With this patch, the PHY is allowed to stop RXC in LPI on
> >   dwmac100/dwmac1000 and on DWXLGMAC builds that have no vlhash/vlins.
> >=20
> > --
> >=20
> > net: stmmac: remove software VLAN tag stripping
> >=20
> > This removes the software VLAN stripping fallback in stmmac_rx_vlan().
> > stmmac_has_ip_ethertype() is reworked so it still recognises IPv4/IPv6
> > behind a single in-payload C-tag on RX. NETIF_F_HW_VLAN_CTAG_RX and
> > NETIF_F_HW_VLAN_STAG_RX are now advertised only on cores that actually
> > provide hardware RX VLAN offload.
> >=20
> > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driv=
ers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > index b3524d46863da..c429cb9e1ccbe 100644
> > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> >=20
> > [ ... ]
> >=20
> > > @@ -8282,15 +8255,15 @@ static int __stmmac_dvr_probe(struct device *=
device,
> > >  	ndev->features |=3D ndev->hw_features | NETIF_F_HIGHDMA;
> > >  	ndev->watchdog_timeo =3D msecs_to_jiffies(watchdog);
> > >  #ifdef STMMAC_VLAN_TAG_USED
> > > -	/* Both mac100 and gmac support receive VLAN tag detection */
> > > -	ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > -	if (priv->plat->core_type =3D=3D DWMAC_CORE_XGMAC)
> > > -		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > -
> > > -	if (dwmac_is_xmac(priv->plat->core_type)) {
> > > +	if (stmmac_rx_8021q_offload(priv)) {
> > > +		ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > >  		ndev->hw_features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > >  		priv->hw->hw_vlan_en =3D true;
> > >  	}
> > > +
> > > +	if (stmmac_rx_8021ad_offload(priv))
> > > +		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > +
> >=20
> > [Severity: Medium]
> > Can this change let the PHY stop RXC in LPI on cores where it never cou=
ld
> > before, with CONFIG_VLAN_8021Q=3Dy?
> >=20
> > Before this patch, NETIF_F_HW_VLAN_CTAG_RX was set on every core. Now
> > dwmac100/dwmac1000 have no .vlan ops, and dwxlgmac2_vlan_ops has no
> > .rx_hw_vlan. On those cores without vlhash/vlins, NETIF_F_VLAN_FEATURES
> > is therefore empty by the time stmmac_phylink_setup() runs:
> >=20
> > stmmac_phylink_setup() {
> >     ...
> > 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> > 	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> > 		config->eee_rx_clk_stop_enable =3D true;
> >     ...
> > }
> >=20
> > Because of that, RX clock stop is now on by default for dwmac1000 with =
EEE
> > and for DWXLGMAC without vlhash/vlins.
> >=20
> > stmmac_set_rx_mode() still writes the MAC address, hash and frame filter
> > registers through stmmac_set_filter() with BH disabled. It does not call
> > phylink_rx_clk_stop_block():
> >=20
> >  *  FIXME: This may need RXC to be running, but it may be called with BH
> >  *  disabled, which means we can't call phylink_rx_clk_stop*().
> >  */
> > static void stmmac_set_rx_mode(struct net_device *dev)
> >=20
> > If a multicast join, unicast address change or promisc toggle arrives
> > while the link is idle in LPI and RXC is stopped, can the hardware filt=
er
> > end up out of sync with the software lists? One example is a missed IPv6
> > solicited-node multicast address, which would break ND until the next
> > set_rx_mode call.
> >=20
> > The commit message acknowledges this window and says a dedicated
> > follow-up will fix it. That follow-up does not seem to be part of this
> > series. At the last commit of the series ("net: stmmac: rework stmmac_rx
> > to support XDP rx multi-buff"), stmmac_phylink_setup() still uses the
> > same NETIF_F_VLAN_FEATURES gate.
> >=20
> > The patch also carries "Fixes: 534df0c1724b", so stable could pick it up
> > without the decoupling change. Could eee_rx_clk_stop_enable be decoupled
> > from NETIF_F_VLAN_FEATURES before this patch, or in the same series?
>=20
> As previously pointed out this issue is not introduced by this patch
> (CONFIG_VLAN_8021Q=3Dn) so I think it should be fixed with a dedicated pa=
tch.

I posted a dedicated fix for this issue here:
https://lore.kernel.org/netdev/20261205-stmmac-keep-rxc-running-v1-1-35f8cb=
71cb98@oss.qualcomm.com/T/#u

Regards,
Lorenzo

>=20
> Regards,
> Lorenzo
>=20
> >=20
> > --=20
> > Sashiko AI review =B7 https://netdev-ai.bots.linux.dev/sashiko/#/patchs=
et/20261204-stmmac-rx-mb-v14-0-5506796fd39e%40oss.qualcomm.com



--tEWd5N3u6r7noC3W
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxRK7wAKCRA6cBh0uS2t
rDXsAP4l/kNSRuF0iYSbNZBRSnxkqvW7D+5VLnDklstojVBvfwEAk6tRT+I5UEUT
dgtoxgkYj8BsrRD+aNxTZJYVBJ8cqAQ=
=aPs5
-----END PGP SIGNATURE-----

--tEWd5N3u6r7noC3W--
