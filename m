Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983695;
	b=agP4r8C+BUIM3RzdY8CRY9WVZCyjgdRenVYv6ZWJsgRelvyuGxURYMe3gbitkqn7S5iL
	 PZWB5rD0iyXy4VgTkdr5YPVOBKPm2TtsPLZAVyHTVaGh7YoaLCFiPBaNisfge54wb8k6+
	 EnnbCjS0ZgNCXonuxlamQgSPSMjEHf9IWJODRY+aSraazfiauWAIEBvk7cABC3l91VFr+
	 1WR881zo+QTJ7v+qP1PFr1I2a2IH0eUwTZ+OZWMRRq09Dm8JZSk1pmqcEAtK7c6i6oGWb
	 zkZ1YXGBOPQlbgKRCU07K+2dH2Y1UhbyKFVgyV0pLF96UGpbyvDnBHJEX4OIlBCbpqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983695;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aQrYFoHKf4hx9RVgogeWIxgWATSpbQqaJHo5QiyyO+E=;
	b=NN5M3sDmXjhEoW+xUC1OnL2CmxAxTqjgv5JILSmMhcIcsCAJURslSWuD+4jRzqCcnm+5
	 UrmFo142atNEg2FTtlE0v/W/UDvR43L7e+c7OrMVi9BWIne9qT8U9zWRbUrPQI1/JnFzF
	 KrceyC60U8ruhvkLW6iSzHTufnGdJHOj29NKTN+oSAxGBqdyZkwQqr2hLEEr/u2wFpiQ5
	 3IsiC5TJ52rinMe/8tceYvymZXa6RR6+86Bi6gb5Lh+IEbDEc8auFmfu5XfN+qQwT/AIa
	 9ktc9xyDlhgqvKBqsw1VTBniXFTTyYmfzb6TNbsridDHCdNwxGqyRGSiVAsnJuVSPCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JxhYeuxd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YU2+7fpR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7AB606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC7AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JxhYeuxd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YU2+7fpR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pqxI904772
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:08:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=aQrYFoHKf4hx9RVgogeWIxgW
	ATSpbQqaJHo5QiyyO+E=; b=JxhYeuxdg4+No/d6LeTf35DEDOUmy5WOB/2WLG1P
	p1WTlJWtW5PhUJ87XDMXpm+MDSH4McMT0FfVaD/FNqKDmwAVLxHlZM+8Ss7fgEeD
	nLGk94aVO3vICrnNwoZTKsOVJG14145ePz/5f5JgYDEQMhwCq9CfQGgg7iXySxYC
	L8aGlEvkWfXMkKtjcqBXyPIrgyNlYYXS/PMq4NZruyFJClrkwBHab5PHBkwfiUhU
	ieekT9Ybmo0ttJS2T4U1yIey98A9okDkfwcn8Op3kkSDN9iYqYVi/LEhr+cwSb2H
	3+zLenwcN/NWYmtOA5wThtDmDf3XOydBflrAxZIQ/yA+0Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9xrb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:08:13 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d7544d113so13989971cf.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796983693; x=1797588493; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aQrYFoHKf4hx9RVgogeWIxgWATSpbQqaJHo5QiyyO+E=;
        b=YU2+7fpRmuAmSoascjaQ28YVoIJmWy4YFDPW4H6IyZZskeChqruHGt8T3+S45fP9+H
         jG78v/NBrR+xTts4ulInmRSmw8es7p7XYX69PvIbSf1FLGucWc0R+R9QXbVL8hXYSqI2
         7ilaZvU85Iw7TOu8y9JXY7ZCx2ivmt+1rL3MZOOpS6XL1zLwa5dHu1IpCtk//ZbaI0w9
         9BYWhhbOyVCle9TrZ7eg8427eXivyNRuZagmc7vDXsnOjMGj4wm5foztDUgCeHGcrzGI
         FX3/4LcOV2uDXxnYTUBZYEY8QFVsQwhPZGY305z366OvtUWk/Lt6QpJ75h8qu3mjIJIS
         Tnlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983693; x=1797588493;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQrYFoHKf4hx9RVgogeWIxgWATSpbQqaJHo5QiyyO+E=;
        b=PjY+E0CATzVnecSEJ4B9AEFDIGRZO4lGeldz4gfz8FRQEl3XnTpJ12lkT6LE806biP
         dDkuabxpTaOKo2IuNFZoh6KM7PFPVYHkB16Kt8xfOVufJ+Ur1LTdccEgXT0DQ1d5OSpt
         Ht9kG/dlUP/ISoNha18ga3aL6tTQn4kCHpDTxxOWUhJkAX8p+Z5BD10whQLBIhj47xR8
         HulFpKKDnhFltZ8x4eQlCyRVzuNJc/rgyk5NP+DBJ5a1KmHRyRJ/AqY6rvGJ1UEkUscG
         XhYamPh5/MW6rgb/elvyB2dNrOhoJenmVhhA4ewjyN+f6b8Zwxa5i9OY+1xH01un6CmQ
         +Niw==
X-Forwarded-Encrypted: i=1; AL+hErG0o8pCWaj4VyX1EZuybYYHpsbBV0+r8PSquD/VZQbTz28sKDLeHlHNFY6gvhwBdOqdDheXckU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8r1b+dio2eMNlw4gpS7sELrMyTvNJXdxb77Tcu6skbVEe3ydQ0
	ss2/+tHsWc4e2Hsiv6YTfb5/nOfJCa3iVhLHCq3pU9ob+12ogIt4B9ySBka2dzpMMgYW3oWjmnG
	4LtLbJMLUq8pSog0lacV1WvfhXaqERj4gqJQ4qT5DiclVaUfo+AE1TQhFOvA=
X-Gm-Gg: AZFdTZf2riD8tHChKaKDQpvyFqPjxdtBZOsGRld6OzolAG31+3QorrRnOJ6eDSaXYIU
	Dmj3V4Q9GEe8SHDxYEN81zQJsIiPPeWsBMWcNsKnC9OCcsme3CPCJVMH5ofuJ/K1acu1ikegFnb
	6wUrq00rqg2APJ9Qh2/KLMLMgzlO/DGwTlEg6AnWKiyWsy+m9ERaurQiqIWrzHlrfDqWu7xHxh9
	GeP8KI1r53ZGXCxNBByo2sRmuDsZVB3m4WWqK+Gj6ha/zNiOtj1gj3rjsUikv1k+xrrjkgbbWuK
	1kE0uQVyp1FOgkU6v9AM9d4CFqIe7OX0RAoU+4B3rpcYk0uCroe08g17gtQUUfilDriUYHrmv22
	Y00Rz7Qxbw7M2pHHY0eV8ChllJq1Ta3TfrSVQoNJu6aaarNu0ZbfT8no9EJkIWzU=
X-Received: by 2002:a05:622a:514:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-55e98f90824mr34121861cf.4.1796983692496;
        Fri, 11 Dec 2026 02:08:12 -0800 (PST)
X-Received: by 2002:a05:622a:514:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-55e98f90824mr34121471cf.4.1796983691827;
        Fri, 11 Dec 2026 02:08:11 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm31132705e9.14.2026.12.11.02.08.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:08:10 -0800 (PST)
Date: Fri, 11 Dec 2026 11:08:10 +0100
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
Subject: Re: [PATCH net-next v14 5/5] net: stmmac: rework stmmac_rx to
 support XDP rx multi-buff
Message-ID: <axvLiv-43_HshDfR@lore-desk>
References: <20261204-stmmac-rx-mb-v14-5-5506796fd39e@oss.qualcomm.com>
 <179646788378.3146.10539328034123068463@kernel.org>
 <axRasA7KMW4sZXZ2@lore-desk>
 <willemb.2f46da59961e7@google.com>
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
	protocol="application/pgp-signature"; boundary="iFR8AsUpzzPfx968"
Content-Disposition: inline
In-Reply-To: <willemb.2f46da59961e7@google.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX9zYMWk1qDLtZ
 mkNaa2F9DNYI37LMQd28uUSq2NbJ+5M0NfSajLdS+ohiA9R2I6ZB2r/np/Ubjawden5xGRFbQ6e
 wNQ8f+iTivS6IXKbQBFqMaOcL/7YLsI=
X-Proofpoint-GUID: jXpPInlbB1t7rkeeANq-9Wp-5IEhHo36
X-Proofpoint-ORIG-GUID: jXpPInlbB1t7rkeeANq-9Wp-5IEhHo36
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bcb8d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=bSV2TVCEIAMJUSO_y3MA:9 a=wPNLvfGTeEIA:10
 a=7HlFlqkj_jDOleyuSIcA:9 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfXzAg+u3aKKXIB
 J5dk0IRrNy32jrq6r6azjrWvou8J1BtBbjUrZ1sPW8TJazE00WH6wuSBENGW/hurEe+iiXd3Wgs
 JAP9fuBByHnqi8QlAEGs+hWhenj7dhYkZmUwzNLNYf17xRwCkqZSwrxHPSIDJqHHJRhawG2oloS
 Z5WqqIpeBtAzpmWxosPUawuJfZcOmVie7G4LQZAiefft7P1wbP/0gPz6kHNWxmIvjF7U78O86sm
 JpLsc4kVhiZLVHebrne2goWJ+O1bTKzypq/XGdgw2liYuu5yqxqM5rxzIq+BvHKu2B7IrkmUq+V
 AM8ZBNBMBz3VKzmoAIWZc/gKsCBC54AKdnm4lJPGkrAP7pcwBmXXPC0GkXLyrhRUG3ikiFy5wL/
 Mv9PkgpFDSctSAcsvDC6L/8KNDzLwOafyVLSZL42QMbLhoEb6QrdckDDd6LK/SBhBpWGnhcEwfp
 ycgZRJPTrO0dw82HggQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040

--iFR8AsUpzzPfx968
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 10, Willem de Bruijn wrote:
> Lorenzo Bianconi wrote:
> > > Thank you for your contribution! Sashiko AI review found 2 potential
> > > issue(s) to consider.
> > >=20
> > > Critical: 0 =B7 High: 0 (1) =B7 Medium: 1 =B7 Low: 1
> > >=20
> > > If you believe none of the issues are legitimate, please reply to each
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >=20
> > > - [Medium] TX descriptor buffer-length field overflow on XDP_TX of a
> > >   tail-grown fragment.
> > > - [Low] net: stmmac: stale xdp_frags_truesize after
> > >   xdp_buff_shrink_tail()
> > >=20
> > > Pre-existing issues:
> > > - [High] Concurrent lockless page_pool direct recycling from a differ=
ent
> > >   NAPI context.
> > >=20
> > > --
> > >=20
> > > net: stmmac: rework stmmac_rx to support XDP rx multi-buff
> > >=20
> > > This commit reworks stmmac_rx() to collect every descriptor of a frame
> > > in an xdp_buff kept in rx_q->state, so the XDP program sees the whole
> > > frame, including any fragments. Fragmented frames only go to programs
> > > loaded with BPF_F_XDP_HAS_FRAGS, and the skb is built with
> > > xdp_build_skb_from_buff(). The xdp_rxq is now registered with the
> > > page_pool page size as frag_size, so bpf_xdp_adjust_tail() can grow
> > > fragments.
> > >=20
> > > > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/dr=
ivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > index c429cb9e1ccbe..0edc92d5fb306 100644
> > > > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > > > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > >=20
> > > [ ... ]
> > >=20
> > > > @@ -2351,6 +2349,10 @@ static int __alloc_dma_rx_desc_resources(str=
uct stmmac_priv *priv,
> > > >  		goto err_free_buf_pool;
> > > >  	}
> > > > =20
> > > > +	rx_q->queue_index =3D queue;
> > > > +	rx_q->priv_data =3D priv;
> > > > +	rx_q->napi_skb_frag_size =3D PAGE_SIZE << pp_params.order;
> > > > +
> > > >  	if (priv->extend_desc)
> > > >  		rx_q->dma_erx =3D addr;
> > > >  	else
> > > > @@ -2362,7 +2364,8 @@ static int __alloc_dma_rx_desc_resources(stru=
ct stmmac_priv *priv,
> > > >  	else
> > > >  		napi_id =3D ch->rx_napi.napi_id;
> > > > =20
> > > > -	ret =3D xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_i=
d);
> > > > +	ret =3D __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi=
_id,
> > > > +				 rx_q->napi_skb_frag_size);
> > >=20
> > > [Severity: Medium]
> > > Registering a frag_size here turns on bpf_xdp_frags_increase_tail() f=
or
> > > this rxq. Can a frags-capable program now grow a fragment beyond what=
 a
> > > single TX descriptor can describe?
> > >=20
> > > stmmac_rx() attaches the buf2 payload as a fragment at offset 0:
> > >=20
> > >     if (!stmmac_build_xdp_frags(priv, rx_q, buf2_len,
> > >                                 buf->sec_page, 0,
> > >                                 dma_dir, &ctx.xdp)) {
> > >=20
> > > This happens on any core with buf2 capability (GMAC4/XGMAC), not only
> > > with SPH. GMAC4 also sets GMAC_CONFIG_JE, so frames longer than
> > > dma_buf_sz can use buf2 or several descriptors even at MTU 1500.
> > >=20
> > > With frag_size equal to PAGE_SIZE << order, bpf_xdp_adjust_tail() can
> > > grow the last fragment to the full page_pool page. That is 16384 bytes
> > > on 16K-page kernels and up to about 64K on 64K-page kernels.
> > >=20
> > > If the program then returns XDP_TX, stmmac_xdp_xmit_xdpf() puts each
> > > fragment into one descriptor and never checks the length:
> > >=20
> > >     int len =3D frag ? skb_frag_size(frag) : xdpf->len;
> > >     ...
> > >     stmmac_prepare_tx_desc(priv, desc, !i, len, false, ...
> > >=20
> > > The descriptor helpers then mask the length to 14 bits:
> > >=20
> > > dwmac4_rd_prepare_tx_desc():
> > >     p->des2 |=3D cpu_to_le32(len & TDES2_BUFFER1_SIZE_MASK);
> > >=20
> > > dwxgmac2_prepare_tx_desc():
> > >     p->des2 |=3D cpu_to_le32(len & XGMAC_TDES2_B1L);
> > >=20
> > > Wouldn't a 16384-byte fragment be programmed as a 0-byte buffer, and
> > > larger ones wrap modulo 16K? The descriptor would then disagree with =
the
> > > mapped length and with the total frame length in TDES3. That could put
> > > truncated or malformed frames on the wire, or cause TX DMA errors.
> > >=20
> > > On 64K-page kernels the linear head could already hit this before this
> > > patch. The fragment case is new.
> > >=20
> > > Should frag_size be capped, or should stmmac_xdp_xmit_xdpf() reject
> > > buffers over the hardware per-buffer limit?
> >=20
> > This issue is real, but it has not been introduced by this patch since =
we can
> > have the same issue even on the head of the xdp_buff, not just on the f=
ragment.
> > I think we should fix it with a dedicated patch.
>=20
> This appears to not hold with 16K pages, running GMAC4 or XGMAC (14-bit
> TDES2_BUFFER1_SIZE_MASK / XGMAC_TDES2_B1L, max 16383 bytes)
>=20
> (Not sure how likely such a config is with this device.)

I guess this issue is already fixed in the following patch:
https://lore.kernel.org/netdev/20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd=
5d5ebe@oss.qualcomm.com/

Regards,
Lorenzo


--iFR8AsUpzzPfx968
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxvLigAKCRA6cBh0uS2t
rLb8AQCsHAgHRxKR4+PUcRabyp3DDWxhNOGKQ1V7y9Hq8/PLHQD/QQwta4G2IHyG
uwV/EjvzeSavk6YBAKlYvftaAd9fDgs=
=MmgW
-----END PGP SIGNATURE-----

--iFR8AsUpzzPfx968--
