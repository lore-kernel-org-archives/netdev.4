Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988002;
	b=BouR2RuafTWxFCLL0h54Ds/dPiUhuE9n01Z5vztbLtFHg82pvtp01EFgtCyl8hph8KbJ
	 vx63gjiYfp1NAo/SoBgMB8Bdj+TalkQNGeHGS9ImuBPEIw4il+SYEQc6tekUofCH5aQ5E
	 3PlWa8eZpiEYi4Q2yAeSte0Gaqys8YsmrJ57MnBECWe75R4Cobam/BMIlV4NAeCg99y+G
	 Q+Jy5FOjUbSFKXCUXR3FuMRifJcZ6rKkr4k3l0x6eD4y6B2vh3h3Bt0T5o9Ri9PguxB1A
	 UQq0vvQCuo6n6ciPBBoixS/w89NVjf+DaM7EHQeqrW4MOQSkjjApr4DGh9gb9BioTjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988002;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9NBAxkMcOLoRcOq+s7IPUIl6JDpIBhPFrjjLAXN08pw=;
	b=kT2k0pk3dFyPfSTkXrFLpeua5O2olk69PEHGxKbi1lobQ/wRTTv1P+P7YX25etIJTxR9
	 JJglBLyak3Hi/WgVKiN9raUnRvC7ku58aJ4ve70oExLarhwXX3dLPC1bKIs83niITGYw5
	 lZkTYzMUBVj0Zmb4Xrd/gGg/eZ+HZtUrWnlyvy5DKHMbzsSBrfpXwcfpjncvYjvWyx4qt
	 qCSXpCxA6DvegufWJQCAcl4PAwDQP5AZe06xENarlHlqyF7DJyWOR/U+xCJA70wmjlYLo
	 Tb9DSNMo/c97SbvDdG4h1iUx7nijhAtK3TuNOhLk0tefR9En3/ZgCrn4n/AYMTYirXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X7O3EqrK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FPGtgV7L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3498B606A32E
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3498B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X7O3EqrK;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FPGtgV7L
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5oF1483843
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:20:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9NBAxkMcOLoRcOq+s7IPUIl6
	JDpIBhPFrjjLAXN08pw=; b=X7O3EqrKoWiqVyicBWNV0dWHUKCoKB5KNWFtkc8s
	nV/rfsydvCXAQ+6adNV8mRNzZExmzGwS1SefyRP3JHlrycUoQDxyG/6k1PYkPVBn
	XImNHmgkSoib2++sfTWy/8o+T38NKjwRzNwgvyW9uVar/qNzTV/rpt9dFBk3mAcq
	cgx0B0XV+8v56RVnMvT2+z7buSQ0nvnuCnDGKIn0PTQRtSV/7Z9hSI6WQQyccjKf
	0slIrsA3uRj87XfjDJ9lcwGxsEs4ac8owUl493o/T4pYX/3v0wxhxn0SUasHRt1x
	eyalCDQLznIXtZ3wI03iT4+Ujj2aAwk5ttuAxHi7fSjxGw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukh219-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:20:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5383d650f2dso20839821cf.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988000; x=1797592800; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9NBAxkMcOLoRcOq+s7IPUIl6JDpIBhPFrjjLAXN08pw=;
        b=FPGtgV7LyQc0A6v9fo7JA6qcpyLCKjDTMrumDawWAiT6gOfbroI531qRUEIwEe0yxT
         6iuZWfwS6d4CI4uChoohqMtruvt57YS4uKquTz3D77XDDGxcirbuMe7xO0tC27Ib4E/X
         0TJWDubhSjgdDlxdHTvi+Q6S5ar3A+sjnkotGx7k3iB1NlEYO54tJk1nvKYugYD3ZPzB
         B2my3NJe90qPGzj7l6RALwWuH3FEPtPvz0CcEW6FMmX8J7Zwjc4i2D+E0qSxqfiTVZCe
         veASda3sI+tJy2J71AAvTgPccXQBFwg46UNAgRUcpf5osFDytHpI8akZQAdFPpgvkQAS
         lBXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988000; x=1797592800;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NBAxkMcOLoRcOq+s7IPUIl6JDpIBhPFrjjLAXN08pw=;
        b=YBg/g22/QLq/BWJvz+zk9CslzwdHONeKz9HQGKh/naWmoIQMlABrzsk7Fay77RN7n7
         3XdoXtCFXsjkYUCnYvhecj1chC5EoZWDIUWO8NjErXZfTH8C4cK22QmMJOxXJclnPmtH
         eCwZYBP6wxpmbFR/VwHSJ8RLO57G3k/+OaZxlo+S0s9LPkXas8QeFHGv0AcQGVSoZT17
         y9pHNeW8Kfqm0wBl5qqu+DG71x3aEyQFGgc63Zxbi4HexlUbADmrCCqyBuccCDQufInw
         n4RIt9SzxDtvYvwW5I9jFV1Hm/fE99+cpc8xl+1SHkSB6yyWZ+zzhozB/xkwY9ljtNl1
         gDRg==
X-Forwarded-Encrypted: i=1; AL+hErFqnFilu/F2jkikveJDxe30atN1orc9z+oXNj08ggdc7V6wBIVqqoMc63b2+Ns9fWbdEuLKGwE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yqrCd5D0UMHRVe9ntlz9oC5vSq0GI5QDs8IilT+Ye7/Ziq6y3
	7PgEmMAJAoXFS9y1oDDcOkVqUNzGGJiCf5mbk/D01qKhn5LBbZlxoqZHCcdoV6CTKvoWREDPjcd
	M/cGRlr5Q4Qpt4jKyWgbleO1tA1/3cINB4mBKWb89eNEfwAf4kQM0Jnx6E48=
X-Gm-Gg: AZFdTZccazw3rWuIrxz4tMHmEyxsu7JQG0PWWGXs69HmS25N0avTfdUN5FRVLmQKbvZ
	Ouj97TVaoPpCIxI/NtBE2c/znGUAF3qowlRJsqgYu8EuzhBkhRun6/+dhsLnZQEtvSL6t5XVG4e
	yqWzT+YRvSvYK0GDO3I4tkoiCL8oX6Q7uhI3YzyQ2711lVPVNeRjCUcZZZRdsZuTM9euyN+HiNv
	IxgTuUQX39b4KVcIW2zce87OgW2YApTkpWkQeGXubA0SbptK1dXV55KpC6fxlzhInBNIkEJ77xn
	G3jtvKeQhYvD2iH0Mj6kOG/ep0Kv7gojQs4iYSekjpg25jVx1Fx3dU59v30GN+un2wUtkcRsUTO
	M6RVNZTEa+AnPUaoO+CbsncNa9OxqhGWaM/Urr+2huAdA0DqRAR9TW4YtdvIzX54=
X-Received: by 2002:a05:622a:1923:b0:55b:9d8d:f299 with SMTP id d75a77b69052e-55e991c10c6mr41473181cf.21.1796988000081;
        Fri, 11 Dec 2026 03:20:00 -0800 (PST)
X-Received: by 2002:a05:622a:1923:b0:55b:9d8d:f299 with SMTP id d75a77b69052e-55e991c10c6mr41472881cf.21.1796987999430;
        Fri, 11 Dec 2026 03:19:59 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430ba3eesm4701203f8f.59.2026.12.11.03.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:19:58 -0800 (PST)
Date: Fri, 11 Dec 2026 12:19:57 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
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
        Ong Boon Leong <boon.leong.ong@intel.com>,
        Chen-Yu Tsai <wens@kernel.org>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net: stmmac: bound XDP and XSK TX buffers to the
 descriptor length limits
Message-ID: <axvcXbljcgA4zy4u@lore-desk>
References: <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
 <84048069-8688-419a-9383-78b14d35db0a@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="xkPv41D+ShzLYTe5"
Content-Disposition: inline
In-Reply-To: <84048069-8688-419a-9383-78b14d35db0a@bootlin.com>
X-Proofpoint-GUID: LJVVNY0o9HK9YxgrqFwAMd4A1Py29mvO
X-Proofpoint-ORIG-GUID: LJVVNY0o9HK9YxgrqFwAMd4A1Py29mvO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX1bAkdkJVkgjy
 0TbWU1F/m5+C44gt2CyoXgen0Th6XoFSQN3CnJcc6ToZbFdHmKu5rskvETmtj18CRCjiqcoJgCp
 gMWw3cbs7Te025OAt93wYLGcgu/e3ZD5lVGHZ8QSDxRU19BQR4v32kilpbAiIOw0bcvAfl69e86
 aJwwtZh62N/E9Iu9ATLw+VRnWrlD4+zBhMlXVxhkBtKHVtLb+QGohoCvsmPD8+xelT+NLrPsCly
 Hx+gQONKODw5JV38W1w+1N5ao4GYWwJU/qXZ/6ormSv37zQpua4bea2JfTNyTHVupK5ZLa0U5HK
 xxAZIz+ziIoB9aberDAZTEow9uJzUDc+yYIsYSGDCCs3VM1wZqhPrnBdoCw1DYigAMbkHKYcBFe
 TFnKEaRpHwiy1Mg0M+LCmzZmHgwNz12InPIG2OlDIv/UPekCXoDnVx6mQHzqHwGu0NPi3KCH9MH
 rxf1Hb+ipNV47QoNZQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX1v3flhiWtwvL
 WwfDUPw7rHgFdKYG5/caxP6kAEyChTCkS6X4z3HhhdYbhoYeSLjMz1RXT3qfmHRww2XgkcVMz5K
 tSzdavxHpg5ctfZdPR7fnBqRS4wy0sA=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bdc60 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fDYQC1jktOvuSN2pcpMA:9 a=CjuIK1q_8ugA:10
 a=rX6V7aOQd_lc2Vc3n4AA:9 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044

--xkPv41D+ShzLYTe5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 11, Maxime Chevallier wrote:
> Hi Lorenzo,
>=20
> On 12/10/26 17:48, Lorenzo Bianconi wrote:
> > The XDP TX paths program each buffer into a single TX descriptor and
> > store its length in the buffer1 length field. The width of that field,
> > and whether a second buffer is usable, depends on the descriptor type a=
nd
> > DMA mode:
> >=20
> >  - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
> >  - Legacy enhanced descriptors use 13 bits in chain mode, capped at
> >    BUF_SIZE_8KiB. In ring mode a buffer larger than BUF_SIZE_4KiB is sp=
lit
> >    into buffer1/buffer2, but the XDP paths never program des3 (the buff=
er2
> >    DMA address), so the DMA would read buffer2 from a stale or zero
> >    address.
> >  - Legacy normal descriptors only have 11 bits (BUF_SIZE_2KiB - 1), and
> >    ring mode has the same buffer2 problem.
> >=20
> > Neither TX path enforces these limits. Lengths that are too large are
> > silently truncated (chain mode, GMAC4/XGMAC) or misprogrammed (ring mod=
e):
> >=20
> >  - stmmac_xdp_xmit_xdpf(): an XDP_TX program can grow a frame with
> >    bpf_xdp_adjust_tail() up to the RX page size, which exceeds the
> >    normal-descriptor limit with 4K pages and every limit with 64K pages.
> >    A devmap egress program can grow the head of a redirected frame the
> >    same way, up to the source device's frame size, after the MTU check
> >    in xdp_ok_fwd_dev() has already run.
> >  - stmmac_xdp_xmit_zc(): the length comes from the userspace XSK
> >    descriptor, which the XSK core only bounds by the UMEM chunk size
> >    (up to PAGE_SIZE).
> >=20
> > In stmmac_xdp_xmit_xdpf(), check the head and every fragment against the
> > maximum buffer length for the current descriptor setup. If one does not
> > fit, drop the frame and roll back the descriptors already programmed. On
> > GMAC4/XGMAC, also reject frames whose total length does not fit in the
> > 15-bit TDES3 packet-size field, as a defensive check.
> >=20
> > For AF_XDP zero-copy, dropping single descriptors in the TX loop would
> > desynchronize the in-order XSK completion accounting. Instead, refuse in
> > stmmac_xdp_enable_pool() any pool whose chunk size is larger than the
> > maximum buffer length. Binding then fails with -EOPNOTSUPP, for example
> > with 4K chunks on normal descriptors.
> >=20
> > Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
> > Fixes: 132c32ee5bc0 ("net: stmmac: Add TX via XDP zero-copy socket")
> > Fixes: 74c553648fb8 ("net: stmmac: add XDP multi-buff support for TX si=
de")
> > Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> > ---
> > Changes in v2:
> > - Add missing TX max buffer length check in AF_XDP path.
> > - Link to v1: https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fi=
x-v1-1-061724dd4624@oss.qualcomm.com
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/common.h      |  3 +++
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 33 +++++++++++++++=
+++++---
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c  | 10 +++++++
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.h  |  1 +
> >  4 files changed, 44 insertions(+), 3 deletions(-)
> >=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net=
/ethernet/stmicro/stmmac/common.h
> > index a972bee66504..d7eea0629806 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > @@ -525,6 +525,9 @@ struct dma_features {
> >  #define BUF_SIZE_4KiB 4096
> >  #define BUF_SIZE_2KiB 2048
> > =20
> > +/* Maximum frame length encoded in the TDES3 packet size field (GMAC4/=
XGMAC) */
> > +#define STMMAC_TX_MAX_FRAME_LEN	GENMASK(14, 0)
> > +
> >  /* Power Down and WOL */
> >  #define PMT_NOT_SUPPORTED 0
> >  #define PMT_SUPPORTED 1
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 39a65e9753ab..e446a289480c 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -5294,19 +5294,31 @@ static unsigned int stmmac_rx_buf2_len(struct s=
tmmac_priv *priv,
> >  	return plen > len ? plen - len : 0;
> >  }
> > =20
> > +int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
> > +{
> > +	if (dwmac_is_xmac(priv->plat->core_type))
> > +		return BUF_SIZE_16KiB;
> > +
> > +	if (!priv->plat->enh_desc)
> > +		return BUF_SIZE_2KiB - 1;
> > +
> > +	return priv->descriptor_mode =3D=3D STMMAC_RING_MODE ? BUF_SIZE_4KiB
> > +							 : BUF_SIZE_8KiB;
> > +}
>=20
> This conflicts with Chen-Yu's work, we shouldn't need to do the "- 1" thi=
ng
> anymore :
>=20
> https://lore.kernel.org/netdev/20261208145335.2357050-1-wens@kernel.org/

ack, right.

>=20
> Can you look at his work see if this works well with this current patch, =
and
> maybe rebase onto that ?

I think the two patches are not in contrast. I will repost a new version as
soon as Chen-Yu's patch is merged.

Regards,
Lorenzo

>=20
> Maxime

--xkPv41D+ShzLYTe5
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxvcXQAKCRA6cBh0uS2t
rPfnAP9zN1qG5Qf+7dcwlQjVsgTnp/1JBDM2DRo9darWWu67egD/Saz5QtnsjiyV
9msO7CQVhc/0Hac022YZtxU5NMLtuAM=
=M+4u
-----END PGP SIGNATURE-----

--xkPv41D+ShzLYTe5--
