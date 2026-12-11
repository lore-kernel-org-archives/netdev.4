Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983723;
	b=xoBXK81634fdWaY0IoZpz6qHfFlfjTHlbg20GAvlTjvmkEGoHzmqaQ/x+G/j6PntdrR7
	 zti0QpvbQXXobSeSRCaouQxKRkAUwsXNj9EB4IklW5UrJzXxyeX8+C/FWmOc4/gfelHsu
	 VfWsoJIcO2hVZMjue8apYbU+kKDJm1kMrKACS8qNtGwuHhzNmfsj0pJ3kx95Is25iBz06
	 cHyGpjWzxumK3PeVRgODbIDVhkd+cP5g4AjNDdpyHnvRFA6RexfsXCsEyb96FgNYvKWkw
	 pef2Z0UreQMxn3Eve2Kk3KsUp42bz7XMwuv2+v647kbr5LfOsWTpg6FWPbwiwxCBarw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983723;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pe6sRjDI/epISChA70HzII3CYihPqBwK8KmNOoSg4rU=;
	b=z4BvgkeVtPxU7382sEOuCLs342n4qQE8IbywDXqc5vcBy2qLJgp0HEqo42MF+NvxNSXo
	 GZj98SlcZtR3H6U8CFQdmQmsyWI4IW5LSL36gu9hGzr2YJ9/NmCV2LNXl8FipaKydAP01
	 vmzkrX7H1wsYC+ACab3UB8PEL8am1KvT7gWBenP15+rbPF8DRmQYlNBGfsi9gHjazbhVk
	 qIPSdZlMkyOkHjeKLgiwxTYSUVI/TjF/VLdBAQvKwnWcNUvWqAtzLO9dvEV1VNsb26JUI
	 JbqJXfmlvtdHaBAVwp5PGDa1fN3FZeb4pmuKkXBu1WfHTSEG8BUFqPJLrXMVxq8f4wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HyTvZEc7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gyFAJrII;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFA5606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HyTvZEc7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gyFAJrII
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pnJB904600
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:08:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pe6sRjDI/epISChA70HzII3C
	YihPqBwK8KmNOoSg4rU=; b=HyTvZEc79fSlPMrkFkq1UUgEVppWbKzY2EhtuXH3
	fmtgob6eWvfWrQHWctJHn+izIQZdEiT0fnPvS/U6IkXmrvrEkbYEtYKa5m3enXqG
	haoCW9+Qf7473tCOGLP8czljnkEJe5ZsS28LGDcbP09vc2lSLrPHtfaPXYzRV5zD
	H/OVi6ziinKTk3H0N0sLFcuHrTNG8kcoBwzpvucwtihnRIaVc1xka+gRSShFlYYH
	lg80Z02oRIQkMBZ4SzuXsiZTzmRTK36W9kl78NEVFQbDBIMPA7WdoL/J8Zl3u7Ll
	1YKvpX3FiUOBRlfezxoDSegSADaop/8WGcPGGKSw94AJbQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9xss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:08:42 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55daa76673aso19134511cf.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796983721; x=1797588521; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pe6sRjDI/epISChA70HzII3CYihPqBwK8KmNOoSg4rU=;
        b=gyFAJrIIjkQBql4cjzYTRxz5VJP/opwwL/2BkhWmXQ3j98OkWhW+0q1WEUQAbkzlgx
         iY12vGGkzeimH+1F4G79mReXsCyyXK5wiJjcNHtOhDbhO9IK0UBcSknCQw+pzhVYisMj
         sw7ArTsup58Yo37KxqSWEjbszXl4Wph06YcK7us1Lj03so55ilVHo9wzhKzZvuK3EvKF
         5/TuBCxykWKdNK0ahxskHhLm7bqX/ZtnpEbrzPoI93zNjr/HFAmoBkwUMWV6S0RecF/q
         udwSoeWyh+0lRVPgp7CATsbwXMPiqavTGTHseoxsNG9yN8aLjRidTilCHpji6djK7KbB
         5EFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983721; x=1797588521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pe6sRjDI/epISChA70HzII3CYihPqBwK8KmNOoSg4rU=;
        b=KuNlnJcJ7ah0M5AmsSlPuyrof1vBhRhe/j2wMDD/VYqOwJZ67qScbO9d9gmx1Cf++c
         sU/QpezUuB7EUj8W11xM8GcL7KO+sHRL3pyy8ilBT0v8AlyiOXEOL2/d9qXMXVa8B1/v
         AAw2h+228DtbjXZz+wNIYi9PjZv+lZZhwVtULesM33NnY3H0QdB59VRQlLCds0JpGuLl
         jPIt5gBBEUAhv7mHKgX4S4QASlEUo9wiOZxYp5oxBw6co/gAtxUV3tdZpwB/kaBTCwKj
         HafVHp4Ma92I0BR0XnoNkuGx6UBte4YtneJaxcwA+hEpBcErjsNbviL7ZslnY/h23mvJ
         BxNA==
X-Forwarded-Encrypted: i=1; AL+hErHfLgOM7pKdjBcIyN/oEZRgLzcx/68bHZPwT8vkj+S6zNEno+V/ktp5ZgERvo4ki0DFgPei5a0=@vger.kernel.org
X-Gm-Message-State: APuU4Z90gwsM5km3kr44vPZZ4l6z39WpIqHm5YqllN/D7caOUgLGs8Dj
	i+eVKMrZiF0BcgenaOXlMX0H0EDFjj0qHOGEDLq+/kSnc2N7bR40VluRfRv7TvGeraxWcHlkrwt
	e3GLkCdJnaJyEYwJj1tVN6XmV98RVQt+NmJhzAyxuFaciuNk8nLCJ4RRVs8o=
X-Gm-Gg: AZFdTZfBjgEiE0VE6T2XhSVtiDANh9TduMNPG4bt6iUaUL6JN/I2j2WMOmvTlwh0wUo
	CqC2rTBPBS2BTos1XgvYJZXU1NkjChiaGkNn3tC+u+HlsNxq/ItQjfJeybMkbpJPMEwWwMeNmc3
	s87UHzj5GKQIc1Xm4jAAttihsvX0p7AYBd9wbFH5Hx0B7E4hOEYDyZYzJfhNDgDr8YOgSP/cpsR
	2JSaakg5gw+IQil+pcidLHAclicu5niUXZwmOYs7Sztyngw9TsxrUPyuS+aEjWAwsYNdWe5fbpX
	q/8B/g/dBkkvurmV03+aTYN6j67NSJm9xZOUhSf8YxVsVzcSDjDEhugjAocgUzVvl2shM3/OchO
	CrzUZkZ0i6J6whsdFYoydEMbH1tTVr5LwlHylT/zbUrkwWT8ReRRsz0fIKSSyQyg=
X-Received: by 2002:a05:622a:14ca:b0:533:2717:6221 with SMTP id d75a77b69052e-55e990caafemr40227491cf.31.1796983721441;
        Fri, 11 Dec 2026 02:08:41 -0800 (PST)
X-Received: by 2002:a05:622a:14ca:b0:533:2717:6221 with SMTP id d75a77b69052e-55e990caafemr40226831cf.31.1796983720691;
        Fri, 11 Dec 2026 02:08:40 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430ba3eesm4279135f8f.59.2026.12.11.02.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:08:39 -0800 (PST)
Date: Fri, 11 Dec 2026 11:08:39 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, maxime.chevallier@bootlin.com,
        andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, ast@kernel.org, daniel@iogearbox.net,
        hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
        Jose.Abreu@synopsys.com, boon.leong.ong@intel.com, horms@kernel.org,
        andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
        martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
        jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
        matthew.gerlach@altera.com, boon.khai.ng@altera.com,
        linux@armlinux.org.uk, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
        nb@tipi-net.de
Subject: Re: [PATCH net-next v14 2/5] net: stmmac: remove software VLAN tag
 stripping
Message-ID: <axvLp_R1ei3NOT54@lore-desk>
References: <20261204-stmmac-rx-mb-v14-2-5506796fd39e@oss.qualcomm.com>
 <179646788129.3146.10432733850677593398@kernel.org>
 <axP6DyBA-92gZtO9@lore-desk>
 <axRK7-_y0UmjBOHL@lore-desk>
 <willemb.2a2b2b6b252@google.com>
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
	protocol="application/pgp-signature"; boundary="UooJ++c47gKPGY+I"
Content-Disposition: inline
In-Reply-To: <willemb.2a2b2b6b252@google.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfXwwvOntlGkqYj
 mrYd8tiV2081zotKfhcpNn4Dd8q0fOl9195nU9EvuoYfg9GT0I4BzU7zAk72Pqis4aHKzMk7IN5
 KScOWBItNqliluFXnMgdI8uTvfi5YEQ=
X-Proofpoint-GUID: MLT4jTWRFgzXMHquKP62Fn85m0R0W98j
X-Proofpoint-ORIG-GUID: MLT4jTWRFgzXMHquKP62Fn85m0R0W98j
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bcbaa cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=jxcYfy2Nw86jvy2mg54A:9 a=wPNLvfGTeEIA:10
 a=5IwsC2xBuVf3wg2685cA:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX5jEUxOU+KUUM
 Hs3Nvrmwda6U1YahktZBp8K+yuUX3mjv9ynwop3bKwxY9eLels+v9EyP5VMAvfXcK7mUWtq+yME
 FLRP9SRSftYNQw8GgP4kmyOH0SXmwWo57v6UPJENgOoTuOLIwi5C3VJL7sltSALhdF6uoB38m9d
 /syNr+n0Ux2pw7DsjeH0xuMnrBMs+lDcmnmosJ1MTwb8AakpLwhZQOdNI+wOK/em913xtmDhzNL
 j07+SwM1DfeVHdw0giaNVFboR5RYSQexO+UHj1HA6s8i0SKIl0hQ57EMdYBCJiBJojP3HwRpdYp
 kMBSIbajgX1XfldvMHxCDG0piR66buE+6uqBvZQXe4rI25l8psUNK46tFdbx/21wa0UlbId2Mj5
 o5OZNGskbVuMND0RmeJBzHzdbFnJ1GfGKVCznB1m2HaQhvEkjvL3eLqykzBw7+lY83GpqOoZnhT
 iwv4PrNIwexX6v/zBbQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040

--UooJ++c47gKPGY+I
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 10, Willem de Bruijn wrote:
> Lorenzo Bianconi wrote:
> > On Dec 05, Lorenzo Bianconi wrote:
> > > On Dec 05, netdev-bot+sashiko@kernel.org wrote:
> > > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > > issue(s) to consider.
> > > >=20
> > > > Critical: 0 =B7 High: 0 =B7 Medium: 1 =B7 Low: 0
> > > >=20
> > > > If you believe none of the issues are legitimate, please reply to e=
ach
> > > > issue of Medium severity or higher and explain why the AI is wrong.
> > > > If any of them are legitimate and you plan to respin, please let pa=
tchwork
> > > > know by including "pw-bot: cr" as a separate line at the end of you=
r reply
> > > > (one such reply per series is enough).
> > > >=20
> > > > - [Medium] With this patch, the PHY is allowed to stop RXC in LPI on
> > > >   dwmac100/dwmac1000 and on DWXLGMAC builds that have no vlhash/vli=
ns.
> > > >=20
> > > > --
> > > >=20
> > > > net: stmmac: remove software VLAN tag stripping
> > > >=20
> > > > This removes the software VLAN stripping fallback in stmmac_rx_vlan=
().
> > > > stmmac_has_ip_ethertype() is reworked so it still recognises IPv4/I=
Pv6
> > > > behind a single in-payload C-tag on RX. NETIF_F_HW_VLAN_CTAG_RX and
> > > > NETIF_F_HW_VLAN_STAG_RX are now advertised only on cores that actua=
lly
> > > > provide hardware RX VLAN offload.
> > > >=20
> > > > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/=
drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > > index b3524d46863da..c429cb9e1ccbe 100644
> > > > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > >=20
> > > > [ ... ]
> > > >=20
> > > > > @@ -8282,15 +8255,15 @@ static int __stmmac_dvr_probe(struct devi=
ce *device,
> > > > >  	ndev->features |=3D ndev->hw_features | NETIF_F_HIGHDMA;
> > > > >  	ndev->watchdog_timeo =3D msecs_to_jiffies(watchdog);
> > > > >  #ifdef STMMAC_VLAN_TAG_USED
> > > > > -	/* Both mac100 and gmac support receive VLAN tag detection */
> > > > > -	ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > > > -	if (priv->plat->core_type =3D=3D DWMAC_CORE_XGMAC)
> > > > > -		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > > > -
> > > > > -	if (dwmac_is_xmac(priv->plat->core_type)) {
> > > > > +	if (stmmac_rx_8021q_offload(priv)) {
> > > > > +		ndev->features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > > >  		ndev->hw_features |=3D NETIF_F_HW_VLAN_CTAG_RX;
> > > > >  		priv->hw->hw_vlan_en =3D true;
> > > > >  	}
> > > > > +
> > > > > +	if (stmmac_rx_8021ad_offload(priv))
> > > > > +		ndev->features |=3D NETIF_F_HW_VLAN_STAG_RX;
> > > > > +
> > > >=20
> > > > [Severity: Medium]
> > > > Can this change let the PHY stop RXC in LPI on cores where it never=
 could
> > > > before, with CONFIG_VLAN_8021Q=3Dy?
> > > >=20
> > > > Before this patch, NETIF_F_HW_VLAN_CTAG_RX was set on every core. N=
ow
> > > > dwmac100/dwmac1000 have no .vlan ops, and dwxlgmac2_vlan_ops has no
> > > > .rx_hw_vlan. On those cores without vlhash/vlins, NETIF_F_VLAN_FEAT=
URES
> > > > is therefore empty by the time stmmac_phylink_setup() runs:
> > > >=20
> > > > stmmac_phylink_setup() {
> > > >     ...
> > > > 	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> > > > 	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> > > > 		config->eee_rx_clk_stop_enable =3D true;
> > > >     ...
> > > > }
> > > >=20
> > > > Because of that, RX clock stop is now on by default for dwmac1000 w=
ith EEE
> > > > and for DWXLGMAC without vlhash/vlins.
> > > >=20
> > > > stmmac_set_rx_mode() still writes the MAC address, hash and frame f=
ilter
> > > > registers through stmmac_set_filter() with BH disabled. It does not=
 call
> > > > phylink_rx_clk_stop_block():
> > > >=20
> > > >  *  FIXME: This may need RXC to be running, but it may be called wi=
th BH
> > > >  *  disabled, which means we can't call phylink_rx_clk_stop*().
> > > >  */
> > > > static void stmmac_set_rx_mode(struct net_device *dev)
> > > >=20
> > > > If a multicast join, unicast address change or promisc toggle arriv=
es
> > > > while the link is idle in LPI and RXC is stopped, can the hardware =
filter
> > > > end up out of sync with the software lists? One example is a missed=
 IPv6
> > > > solicited-node multicast address, which would break ND until the ne=
xt
> > > > set_rx_mode call.
> > > >=20
> > > > The commit message acknowledges this window and says a dedicated
> > > > follow-up will fix it. That follow-up does not seem to be part of t=
his
> > > > series. At the last commit of the series ("net: stmmac: rework stmm=
ac_rx
> > > > to support XDP rx multi-buff"), stmmac_phylink_setup() still uses t=
he
> > > > same NETIF_F_VLAN_FEATURES gate.
> > > >=20
> > > > The patch also carries "Fixes: 534df0c1724b", so stable could pick =
it up
> > > > without the decoupling change. Could eee_rx_clk_stop_enable be deco=
upled
> > > > from NETIF_F_VLAN_FEATURES before this patch, or in the same series?
> > >=20
> > > As previously pointed out this issue is not introduced by this patch
> > > (CONFIG_VLAN_8021Q=3Dn) so I think it should be fixed with a dedicate=
d patch.
> >=20
> > I posted a dedicated fix for this issue here:
> > https://lore.kernel.org/netdev/20261205-stmmac-keep-rxc-running-v1-1-35=
f8cb71cb98@oss.qualcomm.com/T/#u
>=20
> On standard kernels where CONFIG_VLAN_8021Q=3Dy or =3Dm (STMMAC_VLAN_TAG_=
USED
> defined in common.h:20-21), __stmmac_dvr_probe() previously set
> NETIF_F_HW_VLAN_CTAG_RX unconditionally on every core. Because
> NETIF_F_VLAN_FEATURES includes NETIF_F_HW_VLAN_CTAG_RX, stmmac_phylink_se=
tup()
> (stmmac_main.c:1424-1426) kept config->eee_rx_clk_stop_enable =3D=3D fals=
e on all
> cores.
>=20
> With this patch, DWMAC_CORE_GMAC (dwmac1000: hwif.c has .vlan =3D NULL,
> dwmac1000_dma.c supports dma_cap->eee at line 237, and neither vlhash nor
> vlins is ever set on dwmac1000) and DWXLGMAC without vlhash/vlins
> (dwxlgmac2_vlan_ops has no .rx_hw_vlan) now have an empty
> NETIF_F_VLAN_FEATURES mask even under CONFIG_VLAN_8021Q=3Dy/m. This patch
> therefore actively flips eee_rx_clk_stop_enable from false to true by def=
ault
> on those platforms.
>=20
> Patch 1/5 in this very series exists because Patch 2/5 newly exposes RXC
> clock-stop failures on default configs, yet stmmac_set_rx_mode() (running=
 in
> BH-disabled context without phylink_rx_clk_stop_block()) is left broken u=
ntil
> a separate, unmerged follow-up. The linked 2026-12-05 patch was supersede=
d by
> PW #1234181 ("net: stmmac: preliminary RXC gating fixes", still new/unmer=
ged
> on net-next), which converts to ndo_set_rx_mode_async() and wraps VLAN op=
s but
> still leaves EST/PTP unaddressed and does not decouple eee_rx_clk_stop_en=
able
> from NETIF_F_VLAN_FEATURES.
>=20
> Additionally, carrying "Fixes: 534df0c1724b" invites stable backports of =
this
> commit without PW #1234181, which would regress default CONFIG_VLAN_8021Q=
=3Dy/m
> kernels on stable branches as well. Either land/order the RXC gating fix
> (PW #1234181 or decoupling eee_rx_clk_stop_enable) before this patch and =
keep
> the Fixes: backport safe, or avoid enabling eee_rx_clk_stop_enable until =
the
> atomic register accesses are fixed.
>=20
> (^ bot analysis, obv.)

ack, I will fix it in v15.

Regards,
Lorenzo

--UooJ++c47gKPGY+I
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxvLpwAKCRA6cBh0uS2t
rJGJAQCWfV6/oyS+M6D+ROghxGpc7oOlidSQIHnV4xx1oxDi4QD+Lvw+4ZM8bO7R
AlRVK6Xv4LRKJPfmznB8ZFgYTEAiOwo=
=lSB9
-----END PGP SIGNATURE-----

--UooJ++c47gKPGY+I--
