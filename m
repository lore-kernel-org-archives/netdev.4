Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588269;
	b=zN61wzrjKRTprPWpiPk1f/08lAWjK1Og4UiJ9PKyxXANwQEhPVg7LeoeRQB8REZVGgZg
	 RU69lm/M2uvUlSizqFUwUFwVFm+ZdyGAMThOVztV2UTvXFqDGufvrM6TWdFVTQZwRca1+
	 3W1Kh68ym+s5vFuejhoF481hFkQ0r8LMPo0GxeqnCf5d+v4UXSQ4EV5Nj0aK9v8XhqvFJ
	 Lxo/VGlfUSpE/ew48+qkzvhVmLJSAx7iQ9fkszLIEbdcIGmMivqYtr/gK6ospxF9Z4H4v
	 htZqQg6nKiMTJAxR6WxzUyV/y4Cyd+9aqNuNKXSPiidv7kWl3wMXz3qA9iH3ssptq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vZj25EjktTqbyvOoccQU6YtNzrSxbIDvv2njvVr0VdA=;
	b=hG6+UosOXNWWXcTZytiwDVULeOQwUJLlPKn1c3e9gC6IEsjYsE6oamTBS5bGitPf6n5n
	 Nzc48cVSnxO3DypywtOqUssWejc7XAXzPp6S0yRHiKnGRbcyd1nExid3rCL26Z9PSTTRz
	 trbkLT9uwhJJqXsdDXiwTvf8whjkDk1f9VJald9S4gOjjKWpwRnnHPhr352npUF7XdLsY
	 u8fHt+fzatWipzaKyIvBnLtp+xxUjV2J7/fGUsT1Xz0GALIK4ts98j9PtdZ3QeyjUllr/
	 o9LOMA+nO+lWhb9c4GrEP/vA67f5geCnWaQEpHhO3CflZAgFrUEBkFWaiqPSo6vZrvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EEenoEjW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YJwM+Za+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDC4606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDC4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EEenoEjW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YJwM+Za+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QgNd3768038
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:04:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=vZj25EjktTqbyvOoccQU6YtN
	zrSxbIDvv2njvVr0VdA=; b=EEenoEjWxqDfndCieUCR6ciZACXsfFffgDPqU/Fv
	zgQ8s+7gJBEZMBSpMu3T4ULzUc5JOKZLmxCA2G/cFWiEfWo50GoPeHCsOgF1w0Wj
	VbkOyjKAbbkbRlH1p0NXwhxNOt5NzGyPgMpn8C6UaQTayBQVK7uA8ZXYbMPQkLqK
	9Fxhs7izPcr+GDguY1TaIsSWnmgKin7YprUpDjSrGv4eBvAv5/MlNrXDo2dMtPfz
	VWWyyJCZAKbcXyLMH02fyHdQyyZVDKYSrp3WDuKuooLKgeMeAkwgT2yVrzZbOs4l
	CbAqPwgGMbYIaKhCR66FxoJb70TzsupvHczigHfxm4x5Bw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v6mm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:04:27 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a189df53acso1200813241.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588266; x=1798193066; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vZj25EjktTqbyvOoccQU6YtNzrSxbIDvv2njvVr0VdA=;
        b=YJwM+Za+a07e8bsk9cRD5nCyB21uLRn5BESTyyEhnUNgfIzsNkrMhHczS6Ywgh1w1b
         Pqbk/7Hpq+pIPeHwZSYTcSaXa8VI77O+hp6VDIRi+GFo/ppIxJ6Bh8BiM28PCD/BddNI
         FQZKapCr3JdWcR5VRxbdNELsZyUIwpNNuEuiCWmHcMamMaZOCSoWgccx5TFQGRAg3IoV
         5K3g7EIpCippQSM/gCggZyAn+wO1XFanV7tUqsQx+gY77fAXoyHrQp9Pf5ChlppLTckZ
         CLVgafWAO9EDGXu3hnMuGWwc+Pmf/HTZgjahemg/au0V3mXm96KgxPqigLXkBp3wei/9
         Y59w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588266; x=1798193066;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vZj25EjktTqbyvOoccQU6YtNzrSxbIDvv2njvVr0VdA=;
        b=W7FaSFtoYHYNSG99dVU/i7VpC7Dv1fxZn7s9o9L0+uJa3sNXjuJZw2VOr67R+dRabU
         I5FlZ9pb3tvZ69kx+SEqpkOk4RH3hoRVAvFl8okDWCtkCGVz9Ppzj+xjskavUj/2Mnq0
         mRoOcKmSdNf8nVAV6ZoG2XvQ9wkBrF2tOg4zwqI56onsHV+SzZ6/Qw5lCorvAtRkTPRM
         vpM1yBztA+TF7vsNB7kTZhyZ7E8EPpLxS2l000HbvNCDP62OyYnIH0rhI9lAYfY+Cfo+
         Vm15nYh1QTIYK8hkdAp/xtATweJSOod41AtdYI47uC76WEeqC3OXKyV82fsJDG8tt0MY
         ukdg==
X-Forwarded-Encrypted: i=1; AL+hErGyFRulFZCD/DJxq4vnyH6HFMm/gQrWbPJ9/vGxe6V+zehrTDeohgILdZ22oea7fphfXqedFQM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDZCeyaNQiSKDATVzsY9dnf3qQ8yYhyTRCDzHAFFbE7gBuP76d
	d6SbVnFFEnLMYYbeWPVJdPVRaLpfeZ5lT1oyeCF7yDiSNlnBuck0vDYoaqPUJNBNSqPcc8eqrnu
	kWKfb3fuY1aTSTrcaeHIqxCKbk27fgkZD61jBmTioMQBE57Z/BpjX5x7Ards=
X-Gm-Gg: AZFdTZcj8tAp5HPqGZQKRSfolhmFU/QIcPh2bKG49t873nWdIqGVf4Y1H7YTva/scTR
	TrO/nglwCOaT/++98zkp2nMoqgMuDYayh5pLbPAkdFPDOsvHZIN1YxmTg4CdNpCnLcF3sWlvKU5
	sRA3lJXQjSc49ZEaXQYE/9O54FQi9MFPLIa0OElsBaQkRIMUcTHxr9munkXgR0KBHUEzEFP/ccX
	eEzIqce56fn5ic6a58VT4hjfwFnK2qaCK18Fi54cqOrwpT1Qb82+5NCFIQhEg8Riz+y6ZvoQRkp
	NPahL2ZGYERIrXJCH5RJjbu8Ru/N0Ff+Vh7pNen/QQSyQcd9Mc7ZamICAH1ELdfIVNRVtcfejM5
	blDs9EajoCZ9TT1nE0urNtOLfPU3tOUfSLgrmb8odipEn/yIx5cFkVelpXzDiIoXm21vulwNAlR
	E=
X-Received: by 2002:a05:6102:549f:b0:7db:b8f0:ea7c with SMTP id ada2fe7eead31-7dd6c39540fmr2326010137.33.1797588266345;
        Fri, 18 Dec 2026 02:04:26 -0800 (PST)
X-Received: by 2002:a05:6102:549f:b0:7db:b8f0:ea7c with SMTP id ada2fe7eead31-7dd6c39540fmr2325972137.33.1797588265620;
        Fri, 18 Dec 2026 02:04:25 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm12152686f8f.49.2026.12.18.02.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:04:24 -0800 (PST)
Date: Fri, 18 Dec 2026 11:04:23 +0100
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
        Nicolai Buchwitz <nb@tipi-net.de>
Subject: Re: [PATCH net-next v15 5/5] net: stmmac: rework stmmac_rx to
 support XDP rx multi-buff
Message-ID: <ayUFJ8yFd_UPvXqj@lore-desk>
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
 <20261211-stmmac-rx-mb-v15-5-ab1c157583c7@oss.qualcomm.com>
 <willemb.fc4534897a03@google.com>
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
	protocol="application/pgp-signature"; boundary="7LPRV1NYcHB+txUt"
Content-Disposition: inline
In-Reply-To: <willemb.fc4534897a03@google.com>
X-Proofpoint-ORIG-GUID: myBfxBoJlhJ-H1S0c9U4pJ7o8LEcghEt
X-Proofpoint-GUID: myBfxBoJlhJ-H1S0c9U4pJ7o8LEcghEt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX3JKO1wLpYpPu
 XmSZel5GhFfJy+iN3FXbI0jVp/lQ7+p5P5aCkz2LiwjcAL5Kc7y4mxCFyGxLo9yBWqIH/KCeBhb
 DLaH/JyEouf/qWEbfnRjU8yivWJ+LCd+Lq0MY+kTb6Ntdj3ZhSSiLHVcpJlA3V4GxbifSU4Da7X
 2heEDt5Y5l84vwFLtmPruAqH3zrZ3Kq5esQ2MqLUHzUR+RQ5laWc289rHZ+QN+MxfE0IGkxC3lR
 0xLyoWvWHF5GEuss375BjPmGeUALXC2gnF8C1QD6ZeDKt5itkAbv/e/Ivvx/UarDsv/Us4UojPG
 435Ot44jcCBgz2M0tzT8ew9Rx+zx/H71e8XTltyZ2D1Qo9fH0i7y/nF1twM2IzPicuLL02iH1/F
 uOxzyYnNSIiFUBte50mGFJOUkvMoInh92GaYIP6pDPBTk/wShEproaaYpWgF9esYTWVcwj9JQ03
 LPtugSX6FTFy9fuLx/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXwMZ3KKWAF0i6
 7T2+vl59uNc7Wr8xOewyhhiRHcbQKEqqlEhC+zamy1juN3xJALFJC3BcUL++ec8jIVCuYSCAfkK
 c2LhpFmzm2CD/IddV0w55TFk/OkKF+o=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b25052b cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=ZnDB64l4Pp3En1nZq7MA:9 a=CjuIK1q_8ugA:10 a=kIqIVbsMIKFJdV146f4A:9
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

--7LPRV1NYcHB+txUt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Lorenzo Bianconi wrote:
> > An earlier commit dropped frames split across multiple descriptors, or
> > using a second buffer, while XDP was enabled. This prevented the
> > per-descriptor XDP path from re-parsing frame tails and from applying F=
CS
> > handling to truncated buffers.
> >=20
> > Rework stmmac_rx() to accumulate all the descriptors that make up a fra=
me
> > in an xdp_buff, so the XDP program runs on the full (possibly fragmente=
d)
> > packet instead of just the first buffer. Frames split across descriptors
> > or buffers are now passed to programs loaded with BPF_F_XDP_HAS_FRAGS;
> > programs without that capability continue to drop fragmented frames. Wh=
en
> > the frame is not consumed by the program, assemble the skb from the head
> > buffer and the collected fragments with xdp_build_skb_from_buff().
> >=20
> > Note that XDP still rejects an MTU larger than ETH_DATA_LEN
> > (stmmac_xdp_set_prog(), stmmac_change_mtu()) and disables SPH, so an
> > ordinary frame fits in a single buffer. This path is therefore exercised
> > by frames that do span several descriptors (for example jumbo frames the
> > MAC admits through its jumbo-enable bit) and is groundwork for extending
> > XDP to jumbo/SPH; it does not enable XDP jumbo support by itself.
> >=20
> > For the same reason, NETDEV_XDP_ACT_RX_SG is not advertised yet, so
> > userspace does not attempt multi-buffer XDP setups that the MTU and
> > program checks above would reject.
> >=20
> > To do so, store the in-progress xdp_buff in rx_q->state instead of the
> > partially built skb, so the accumulated head and fragments survive a NA=
PI
> > poll boundary (mid-frame dma_own or dirty_rx break). The state is saved
> > only while a frame is in progress and cleared once it completes, leaving
> > it untouched when the poll does not process anything (e.g. netpoll invo=
ked
> > with a zero budget).
> >=20
> > In addition:
> > - register the xdp_rxq with the fragment allocation size, so
> >   bpf_xdp_adjust_tail() can grow the tail of fragmented frames;
> > - build the skb with xdp_build_skb_from_buff(), which passes
> >   xdp->frame_sz to napi_build_skb(), so skb_shinfo() lands on the same
> >   shared_info the fragments were accumulated into. xdp->frame_sz is the
> >   page_pool order-N allocation size (PAGE_SIZE << order, with
> >   order_base_2() rounding num_pages up), so the head truesize grows from
> >   num_pages * PAGE_SIZE: on 4K pages 12K -> 16K for an 8K buffer and
> >   20K -> 32K for a 16K buffer. This is more accurate but also affects
> >   non-XDP traffic and reduces the effective socket receive buffer for
> >   jumbo MTU users;
> > - carry the XDP metadata written with bpf_xdp_adjust_meta() into the skb
> >   from the accumulated xdp_buff via skb_metadata_set(), preserving the
> >   existing linear PASS path behavior and extending it to fragmented fra=
mes,
> >   so TC/BPF programs can read it through data_meta;
> > - attach fragments with xdp_buff_add_frag(), which initializes all the
> >   shared_info fields and takes care of the pfmemalloc bit;
> > - charge fragments the whole page_pool page size (xdp->frame_sz) as
> >   truesize instead of the old dma_buf_sz; with SPH/buf2 most frames car=
ry
> >   a fragment, so skb->truesize grows by roughly 1.5x on 4K pages and 2x=
 on
> >   64K pages, which reduces the effective socket receive buffer. The new
> >   value is more accurate now that a fragment is a full page_pool page, =
but
> >   it is a behavior change;
> > - release the buffers collected in the xdp_buff with __xdp_return_buff()
> >   when a frame is dropped on RX errors, instead of relying on
> >   dev_kfree_skb() recycling the skb frags; the latter no longer applies
> >   now that the head and fragments live in an xdp_buff rather than a
> >   partially built skb;
> > - drop the whole frame when it would exceed MAX_SKB_FRAGS, where the
> >   previous skb_add_rx_frag() calls were unbounded;
> > - strip the Ethernet FCS from the accumulated xdp_buff with the common
> >   xdp_buff_shrink_tail() helper for both linear and fragmented frames,
> >   instead of trimming the skb or the first descriptor length.
> >=20
> > Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
> > Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> > ---
> >  drivers/net/ethernet/stmicro/stmmac/stmmac.h      |   3 +-
> >  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 230 ++++++++++----=
--------
> >  2 files changed, 108 insertions(+), 125 deletions(-)
> >=20
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net=
/ethernet/stmicro/stmmac/stmmac.h
> > index fa9ef4212982..d77e442249ab 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > @@ -133,7 +133,8 @@ struct stmmac_rx_queue {
> >  	dma_addr_t dma_rx_phy;
> >  	unsigned int state_saved;
> >  	struct {
> > -		struct sk_buff *skb;
> > +		struct xdp_buff xdp;
> > +		unsigned int n_descs;
> >  		unsigned int len;
> >  		unsigned int error;
> >  	} state;
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 69eb78a7fcc7..d6c9bfa25338 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -2197,8 +2197,10 @@ static void __free_dma_rx_desc_resources(struct =
stmmac_priv *priv,
> >  	else
> >  		dma_free_rx_skbufs(priv, dma_conf, queue);
> > =20
> > -	dev_kfree_skb_any(rx_q->state.skb);
> > -	rx_q->state.skb =3D NULL;
> > +	if (rx_q->state.n_descs && !rx_q->xsk_pool) {
> > +		__xdp_return_buff(&rx_q->state.xdp, false);
> > +		rx_q->state.n_descs =3D 0;
> > +	}
> >  	rx_q->state_saved =3D false;
> >  	rx_q->buf_alloc_num =3D 0;
> >  	rx_q->xsk_pool =3D NULL;
> > @@ -2318,10 +2320,6 @@ static int __alloc_dma_rx_desc_resources(struct =
stmmac_priv *priv,
> >  			 SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
> >  	num_pages =3D DIV_ROUND_UP(dma_buf_sz_pad, PAGE_SIZE);
> > =20
> > -	rx_q->queue_index =3D queue;
> > -	rx_q->priv_data =3D priv;
> > -	rx_q->napi_skb_frag_size =3D num_pages * PAGE_SIZE;
> > -
> >  	pp_params.flags =3D PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV;
> >  	pp_params.pool_size =3D dma_conf->dma_rx_size;
> >  	pp_params.order =3D order_base_2(num_pages);
> > @@ -2353,6 +2351,10 @@ static int __alloc_dma_rx_desc_resources(struct =
stmmac_priv *priv,
> >  		goto err_free_buf_pool;
> >  	}
> > =20
> > +	rx_q->queue_index =3D queue;
> > +	rx_q->priv_data =3D priv;
> > +	rx_q->napi_skb_frag_size =3D PAGE_SIZE << pp_params.order;
> > +
> >  	if (priv->extend_desc)
> >  		rx_q->dma_erx =3D addr;
> >  	else
> > @@ -2364,7 +2366,8 @@ static int __alloc_dma_rx_desc_resources(struct s=
tmmac_priv *priv,
> >  	else
> >  		napi_id =3D ch->rx_napi.napi_id;
> > =20
> > -	ret =3D xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id);
> > +	ret =3D __xdp_rxq_info_reg(&rx_q->xdp_rxq, priv->dev, queue, napi_id,
> > +				 rx_q->napi_skb_frag_size);
> >  	if (ret) {
> >  		netdev_err(priv->dev, "Failed to register xdp rxq info\n");
> >  		goto err_free_dma;
> > @@ -5546,8 +5549,8 @@ static int __stmmac_xdp_run_prog(struct stmmac_pr=
iv *priv,
> >  static struct sk_buff *stmmac_xdp_run_prog(struct stmmac_priv *priv,
> >  					   struct xdp_buff *xdp)
> >  {
> > +	int res =3D STMMAC_XDP_CONSUMED;
> >  	struct bpf_prog *prog;
> > -	int res;
> > =20
> >  	prog =3D READ_ONCE(priv->xdp_prog);
> >  	if (!prog) {
> > @@ -5555,7 +5558,8 @@ static struct sk_buff *stmmac_xdp_run_prog(struct=
 stmmac_priv *priv,
> >  		goto out;
> >  	}
> > =20
> > -	res =3D __stmmac_xdp_run_prog(priv, prog, xdp);
> > +	if (likely(!xdp_buff_has_frags(xdp) || prog->aux->xdp_has_frags))
> > +		res =3D __stmmac_xdp_run_prog(priv, prog, xdp);
> >  out:
> >  	return ERR_PTR(-res);
> >  }
> > @@ -5885,6 +5889,25 @@ static int stmmac_rx_zc(struct stmmac_priv *priv=
, int limit, u32 queue)
> >  	return failure ? limit : (int)count;
> >  }
> > =20
> > +static bool stmmac_build_xdp_frags(struct stmmac_priv *priv,
> > +				   struct stmmac_rx_queue *rx_q,
> > +				   unsigned int len, struct page *page,
> > +				   unsigned int offset,
> > +				   enum dma_data_direction dma_dir,
> > +				   struct xdp_buff *xdp)
> > +{
> > +	dma_addr_t dma_addr =3D page_pool_get_dma_addr(page) + offset;
> > +
> > +	dma_sync_single_for_cpu(priv->device, dma_addr, len, dma_dir);
> > +	if (!xdp_buff_add_frag(xdp, page_to_netmem(page), offset, len,
> > +			       xdp->frame_sz)) {
> > +		page_pool_put_full_page(rx_q->page_pool, page, true);
> > +		return false;
> > +	}
>=20
> Two more LLM points to consider:
>=20
> [severity: medium, confidence: high]
> Every stmmac fragment comes from rx_q->page_pool with uniform size
> `xdp->frame_sz`. Passing `xdp->frame_sz` here populates
> `sinfo->xdp_frags_truesize`, which `xdp_buff_shrink_tail()` (Patch 3/5)
> does not decrement when FCS stripping frees a trailing 1..4 byte
> fragment on a frame with `nr_frags >=3D 2`. As a result,
> `xdp_build_skb_from_buff()` charges the freed page's `xdp->frame_sz`
> (4 KiB to 64 KiB) to `skb->truesize`.
>=20
> Passing `0` for `truesize` here lets `xdp_build_skb_from_buff()` use
> its `nr_frags * xdp->frame_sz` fallback, which stays exact even after
> `xdp_buff_shrink_tail()`, `bpf_xdp_adjust_tail()`, or
> `bpf_xdp_pull_data()` releases fragments (unless Patch 3/5 updates
> `xdp_frags_truesize` itself).

I guess we can just pass 0 as truesize to xdp_buff_add_frag() and will comp=
ute
the skb truesize properly in xdp_build_skb_from_buff(). I will fix it in v1=
6.

>=20
> > +
> > +	return true;
> > +}
> > +
> > @@ -6144,21 +6116,28 @@ static int stmmac_rx(struct stmmac_priv *priv, =
int limit, u32 queue)
> >  		if (!stmmac_get_rx_hash(priv, p, &hash, &hash_type))
> >  			skb_set_hash(skb, hash, hash_type);
> > =20
> > -		skb_record_rx_queue(skb, queue);
> >  		napi_gro_receive(&ch->rx_napi, skb);
> >  		rx_packets++;
> >  		rx_bytes +=3D len;
> >  next:
> >  		in_progress =3D false;
> > -		skb =3D NULL;
> > +		n_descs =3D 0;
> > +		count++;
> > +		continue;
> > +error_free_frag:
> > +		if (n_descs)
> > +			__xdp_return_buff(&ctx.xdp, true);
> > +		in_progress =3D false;
> > +		n_descs =3D 0;
> >  		count++;
> >  	}
> > =20
> > -	if (in_progress || skb) {
> > -		rx_q->state_saved =3D true;
> > -		rx_q->state.skb =3D skb;
> > +	if (in_progress || n_descs) {
> > +		rx_q->state.xdp =3D ctx.xdp;
> > +		rx_q->state.n_descs =3D n_descs;
> >  		rx_q->state.error =3D error;
> >  		rx_q->state.len =3D len;
> > +		rx_q->state_saved =3D true;
> >  	}
>=20
> And this one:
>=20
> [severity: medium, confidence: high]
> `ctx` is an uninitialized local struct (`struct stmmac_xdp_buff ctx;`,
> with only `ctx.priv =3D priv;` set at entry). If the first descriptor of a
> multi-descriptor frame reports `discard_frame | rx_not_ls` -- which
> happens on every multi-descriptor frame on dwmac100/dwmac1000 via
> ndesc_get_rx_status() and enh_desc_get_rx_status(), or on an
> extend_desc error -- `in_progress` is true, `error` is 1, and `n_descs`
> is still 0 when execution jumps to `read_again`.
>=20
> If the subsequent descriptor breaks out of the loop on `dma_own` or
> `next_entry =3D=3D rx_q->dirty_rx`, `rx_q->state.xdp =3D ctx.xdp;` copies
> uninitialized stack memory into `rx_q->state.xdp` (and the next poll
> copies those uninitialized bytes back into `ctx.xdp`). Although
> `n_descs =3D=3D 0` guards every dereference, copying an uninitialized
> struct is undefined behavior and triggers KMSAN. Guarding the struct
> copy with `if (n_descs)` on save and `if (rx_q->state.n_descs)` on
> restore avoids it cleanly.

I do not think this is harmful since we always check n_descs, anyway I will=
 fix
it in v16.

Regards,
Lorenzo

>=20
> > =20
> >  	stmmac_finalize_xdp_rx(priv, xdp_status);
> > @@ -8539,9 +8518,12 @@ static void stmmac_reset_rx_queue(struct stmmac_=
priv *priv, u32 queue)
> >  {
> >  	struct stmmac_rx_queue *rx_q =3D &priv->dma_conf.rx_queue[queue];
> > =20
> > -	dev_kfree_skb_any(rx_q->state.skb);
> > -	rx_q->state.skb =3D NULL;
> > +	if (rx_q->state.n_descs && !rx_q->xsk_pool) {
> > +		__xdp_return_buff(&rx_q->state.xdp, false);
> > +		rx_q->state.n_descs =3D 0;
> > +	}
> >  	rx_q->state_saved =3D false;
> > +
> >  	rx_q->cur_rx =3D 0;
> >  	rx_q->dirty_rx =3D 0;
> >  }
> >=20
> > --=20
> > 2.56.1
> >=20
>=20
>=20

--7LPRV1NYcHB+txUt
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayUFJwAKCRA6cBh0uS2t
rDn4APsFhCx/58Uf4CU2JL2My1ZmXbIdJjcQVDkCFL7xZuaG2wD/UlBpyy6xpw65
eb8gdjHd2KTBWEIt2d6UuNQoqjDEFgY=
=Uj3h
-----END PGP SIGNATURE-----

--7LPRV1NYcHB+txUt--
