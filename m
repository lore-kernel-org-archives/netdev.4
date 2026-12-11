Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980131;
	b=RVROMMNkML7bIVN1iVQwUSLe5dI5Ncqmva2wTQK2jkfuX1GsY2tqlKVh/xTH84Bsv8DS
	 0SrgliQfr9cXBn4vKAJirwu4/WYMnc8vCCNPvSl9cIjANZs0N9jPTe9PzKHwV2EON1hEY
	 S/leqgeQyq6YtlSMjROv7ACrvFSk9HRkDGo6GJsQjwS2ADcPA8wnozj0dAdd3/ekXjbor
	 EjRs1j/HxWqRQ7QCLtTcRlIoDHUzN103seh0OR4ifYXJnnhsILN6zfSy3Rdg1C0Lv/Ndu
	 N9ZPhluZcoMRrd7zdxIeALoqWdu3PbG3I644D3v5tb8oSAIGtD94NVCSmuAdDr3nzEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mGPF9w5aoyFQNt69RjI/cyO5NbbeOO8nL6xqlJit0c0=;
	b=nRdfgyIfh5oTKXED7j6TGcNwC8cejOna8xOmGIqUp6PljDmAuOp2YthwRiReupxlH2Tl
	 W1BSPaWeZLsmyHvbdhFN3b+WaLNwzbkb1Vw75gTpU0IeHU5pivnnLRS3Va1RCoBGo21kf
	 /k/nxZJwarNKonwX6mPvGaRK+1ZfoIsgeUNtnr4NbM50uFXCv2tZ6TmOlxp3zyplnzVqd
	 ea1YTi/s6WBXg1iVTiP9+82kHT5pUgldFfTnuE7NsBwWMV3SKXs3gRCl9Qmq5zJj5DMtq
	 AYRok4RW2qbMEPt0ypiaZRvb6yPNq5B+ZgSEyuS3/gtqPwNFzJn64l8PdECehsp2Ldg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gdXeEw0/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhp4VDyF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D55606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gdXeEw0/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhp4VDyF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pC7U074219
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:08:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=mGPF9w5aoyFQNt69RjI/cyO5
	NbbeOO8nL6xqlJit0c0=; b=gdXeEw0/+DhclyZ6mxVELpAqWyUSPT/Um2FsL/Tr
	YQ+jcKd0T3D7/TT5zzW7GV5FJIleSlgGbqOs930Kpdi9q7P5XgTL6ByY0KiDY2w4
	NVvsgVRHUAyEotmsQzjuVp+AuaekPNXMdyzZSO+MlGcl4i5wvhd4DW1/M7E2rUfH
	u72pFGBHJJ3SGPnMLuzC98oRfnp2NWWispNupbiceo6YBf6zjdknYT+aUR6aD2n3
	dv1YrEROBG5R9nsaazcDUCtEVx+Fk/P3zX6+3caA5JpXGBLa0HJdVvbJuEnGXcMH
	0kLai42PB67hFvfbqRBTF/b0VvWCClRP+hIQwLHtElmOsA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90kw0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:08:49 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c5caceee8so11423541cf.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980129; x=1797584929; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mGPF9w5aoyFQNt69RjI/cyO5NbbeOO8nL6xqlJit0c0=;
        b=hhp4VDyF5Zi7PBFc7hL7nhlencn9KwxEAuz+x6bLHuPXoThPA+WnkW7iQwCd7VvIw2
         rJgkseAGUnUW3Gf2sWlE2wWdWqbGMF4NR3cGT8PGmR22Lui83TzZrcUvFj3WyKCerqqj
         74QUGhSaqj7eP0+dFNK/BxitDxP9BqmJi987VvOaUB0E/YHZzvgsaz3ZMeyQ3jhF+y+s
         vrxPYdH3052d6mpf5zCeXNRmrpW22mtvW9gL7Xo0FMYV7LTzAZBnBvzHB7NZ2aHKk+HY
         XcLjkrGT0vWb549+s5mqj31fLxm/O7TLyq8HvDMloCVfoPVd0tXy+ZWqNK8/qB+JZ11h
         N3jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980129; x=1797584929;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mGPF9w5aoyFQNt69RjI/cyO5NbbeOO8nL6xqlJit0c0=;
        b=K0Fe7HnlAITMnS0P95GhxKOJrhU64dSiEtuxvU0xHxzS0QXhru81qjhnLsYDO/+hTb
         SeJMaXZ7Ugi8IcQoie9ThMu33POdec+o49iVgvmKO2r/z+UbecgSbGKRZ6Er2WwJsOti
         nOodD6Dj4OMTbyNLLYxNjBsGNdyn4ebm8rfaiXJLD13r/qnu6hkfg4zkOIfuwsGgzMzH
         HfM17s4VKxXjQ0CmPrx8XFozbVQc6BGjUsurP0ayLO8TkEr82LPhVaJ//nxujYE//HmA
         BVFhfQOjnP6UUgyROpZetsjVx8CaGrpckfcG9UACQrDUsIVc2vO/7paGgCZs+654dFeA
         3uog==
X-Forwarded-Encrypted: i=1; AL+hErGm8RvNT7kmxhqdQbmGB/lyeFAchuzs7C/xKnUo+kLlCWMAMzAfjan7mxbmAYE/RS3nJZ0rCc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yfOxWzXQWP3o3ZnF43ee6zE9Rsku66KDR52S+nFAx1SCDt7S+
	9+KTwOi1nTEBd00RuXJuOe37N3T/tke9xtPVsFgatYfrm1J4xFAMg6dMTQLXa8g9GIZBN0oz/C9
	anlSd/i3zSh+BOdB7ymll7EQOxkM7OYSpjena1h+gYb7Dk7YSw+K6Uq1glng=
X-Gm-Gg: AZFdTZcXQYBb7o0ImoIRWxWEkKJD6NhmxlVIKUA6YjDVk9jZ+ocSvZj2Gr84TNPSUJL
	zrYUmMxAJ11icNBz9QICDJpTJkmG9wpD5tqEf3/1WVyY7HPtpdwKWtRo3eUqclC1MUYsGDr85gi
	uq61SPeRXG521YXd0F6zpwJG16ItlUYKb4SwhZxNSqJFqTdVQfGwX3PcQTckzSsn/t5YGTgQUKX
	Fa/I4gSydbaS2cs/iYfG0gg3PNIzsYymSkXqfbLWhq1UvGADU/ylk7kVu1DK6pTO6YzNQzqKsB7
	jVXPMUlhS49clpHiQIHDHNrUP68bLNDJnhyO7QgM2Hwhf39hDIP778UclYjbYewRdX3kzLEn5t9
	inpRbw2z553UtiKtN9gv3CImwnaHltVv99zdQiATj8cmqV+gGa3SrIecEsFm5e70=
X-Received: by 2002:a05:622a:30a:b0:55d:36a7:81bb with SMTP id d75a77b69052e-55e990b90ffmr36110011cf.31.1796980128652;
        Fri, 11 Dec 2026 01:08:48 -0800 (PST)
X-Received: by 2002:a05:622a:30a:b0:55d:36a7:81bb with SMTP id d75a77b69052e-55e990b90ffmr36109611cf.31.1796980128079;
        Fri, 11 Dec 2026 01:08:48 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm28572745e9.1.2026.12.11.01.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:08:46 -0800 (PST)
Date: Fri, 11 Dec 2026 10:08:45 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Simon Horman <horms@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        Matthew Gerlach <matthew.gerlach@altera.com>,
        Boon Khai Ng <boon.khai.ng@altera.com>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org,
        Peilin He <he.peilin@zte.com.cn>
Subject: Re: [PATCH net-next v14 1/5] net: stmmac: selftests: Prevent RXC
 from being disabled in LPI
Message-ID: <axu9nb_3I71FUfy9@lore-desk>
References: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com>
 <20261204-stmmac-rx-mb-v14-1-5506796fd39e@oss.qualcomm.com>
 <willemb.16ee6251f9e7@google.com>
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
	protocol="application/pgp-signature"; boundary="+P17ze7qVOOgN5MM"
Content-Disposition: inline
In-Reply-To: <willemb.16ee6251f9e7@google.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX7GRBlQ1kAHw2
 1S7J3bKCUOPaB7TN3LRt7c7D6cjnlnOUAT1RIwEziq/r9oAGzOK5TbYCQxKT2KuqP2t127NPjZ9
 68okvogw1sR2Nm32hjtyGgiw99VuExo=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bbda1 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=P-IC7800AAAA:8
 a=1RTuLK3dAAAA:8 a=_6MXiVESmCiYnE42HbAA:9 a=CjuIK1q_8ugA:10
 a=SLhdPdqJjNbckLEiyuwA:9 a=uxP6HrT_eTzRwkO_Te1X:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-GUID: c1G2rgujWvGNig9WTw2b64gZ7ZSpnZQW
X-Proofpoint-ORIG-GUID: c1G2rgujWvGNig9WTw2b64gZ7ZSpnZQW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX1QTFeEB/0/u2
 YIusNGbc3AK9hGJnXN/eym6Yu2XdKQl5B/gbUROD/HnmRYfonM+uphUvzuJXbhprRmffb2r4MH6
 jlAglFA49fy5b70mJoUViTuNVlA+tsVpoc9I0wA9YL79xeovjbj1jj9zF5aUsPGPSdbqk+ZRTPZ
 1mVAyzOE0EkqIT7tgLyuBlUDdKXOvlwKl7LAobBC8y6ZgGRlsGWFEvyENPYj9R7RFiTdPCmXIno
 7aDoONsSflJTRB6z4C1RlaHvfwBIdse0RnrA7QgQ/fjWodjRhJp19Xz7czByCDU0mCDfdLrSR3r
 q53jkBJq7BfeydmgrYA4om/Kv/0vLuSVQcWJ9yWcaejPWVJjhCVuN0TsoO1ffdL4uIOTBq5PgZm
 7+odv1KPvqZUHpBd7VN9UEJI/hNeKI6AndQysYEW63KR7kcFZusdpYzbPqN4OXVWsuRoMoLb4OL
 kgal9KElckqM/uw9bMw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

--+P17ze7qVOOgN5MM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Lorenzo Bianconi wrote:
> > From: Maxime Chevallier <maxime.chevallier@bootlin.com>
> >=20
> > RXC is critical to the RX path and some register banks in stmmac, so
> > it is blocked from being disabled in LPI when we know we're going
> > to need that clock.
> >=20
> > During selftests, we're in MAC loopback so the PHY may enter LPI and
> > stop its RXC. This will prevent the RX path from properly receiving
> > the looped-back packets, hence failing the selftests.
> >=20
> > As NETIF_F_VLAN_FEATURES may be empty on some platforms once the
> > software VLAN stripping is removed, the phylink config attribute
> > 'eee_rx_clk_stop_enable' may no longer be unconditionally set to
> > false, hence allowing RXC to be disabled during LPI on platforms
> > that don't have any VLAN features. This is already the case for
> > CONFIG_VLAN_8021Q=3Dn builds.
> >=20
> > Fixes: 091810dbded9 ("net: stmmac: Introduce selftests support")
> > Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Peilin He <he.peilin@zte.com.cn>
>=20
> This lacks your Signed-off-by.

ack, I will fix it in v15.

Regards,
Lorenzo

>=20
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c b/d=
rivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> > index df696e2c1528..41a8493cf9dd 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_selftests.c
> > @@ -1940,12 +1940,14 @@ void stmmac_selftest_run(struct net_device *dev,
> >  		return;
> >  	}
> > =20
> > +	phylink_rx_clk_stop_block(priv->phylink);
> >  	for (i =3D 0; i < count; i++) {
> >  		ret =3D stmmac_selftests[i].fn(priv);
> >  		if (ret && (ret !=3D -EOPNOTSUPP))
> >  			etest->flags |=3D ETH_TEST_FL_FAILED;
> >  		buf[i] =3D ret;
> >  	}
> > +	phylink_rx_clk_stop_unblock(priv->phylink);
> > =20
> >  	stmmac_set_mac_loopback(priv, priv->ioaddr, false);
> >  }
> >=20
> > --=20
> > 2.56.1
> >=20
>=20
>=20

--+P17ze7qVOOgN5MM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxu9nQAKCRA6cBh0uS2t
rD/8AP9T2axcPXmYLrE6C9WNxoaJ//rSCJgxVFIxfb1SLe69DQEAgF3sQAbuhT8R
2aPdVYGvJ/m5lEdWiGdb+8SPGeX81AU=
=4/49
-----END PGP SIGNATURE-----

--+P17ze7qVOOgN5MM--
