Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588356;
	b=RBpgxbLq3sXOJ1aA587ocH5DVdVIXhyqG44eWSmiH7Z9UZoWuBVD8MX7m4Yy4yZ0xyKg
	 YJEMpJ3vbutnkO/PhBpiHypgBndxiee+LXz40c4hUHFOvPCwZP75j09QhXKm7ooy7H6nR
	 ljNpZEbZy3PZbnUjWYAEQOgHWgi3VnKT27k3gzH9mkm3P0r9CYJ8aia8VoNTDUQKL8BYZ
	 IL1oVso1sUCB7FJ3ORIf8gfyh/0iYjZ/5U3rXc4wtx3pQ+4As4covfz50cF2zMlnxmLoS
	 QW7s7k3gJzrx/aKTiiyLy7Ki4a22wLnw8DXmotWqT4PvLGkBybtqeu2gGDZTTOVbxPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LcXgkVjXe5pRR9uegUBKU7BoGXKAAaQ0UeLg9KXdiD8=;
	b=ytSN7c9PQ7bEDHloY8wrwhrGwHIHigav8duNLEyLIkce35gSZ+Li5HGJpMjU5zL8EF2J
	 SQbKLcOU3fPGwYb7FX+YdpHvQsuNq0R8HRkxE3+pMUYXhvnc0QmLWfsA/hv4L6d936n4g
	 QAVtKZVqJEfNfaDUWZyt11YUljUB5Bv0ZzwqnWEApTuL85x+YSw6OMQInh6y/D7k79B7f
	 6N48d0HUXe027bRDfBphDH00xeRmf5QfOUd7NPWtAck2utMpzvfGqowNn0OQ268oA5qT0
	 WBJTMiU9N8SXvwYd4nzqQZroAdDqkh1ayECLTSj9MbP2tUSHLK5B7qaM2fF08nd9DIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNUPCvKh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UchiyQbv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F43606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F43606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNUPCvKh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UchiyQbv
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7s9479506
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LcXgkVjXe5pRR9uegUBKU7BoGXKAAaQ0UeLg9KXdiD8=; b=WNUPCvKhHt2pDnqm
	24dJ7mYFewuSjsaFtoXOzix3hdKA8NdKMjsPG0qkImonfKzPL1Uony6icX876lNP
	L/82KbPkA7dTnEz/po8X54IRNJnY3fsB4KMHHZ9LpmmnZojRT1wAkl/8vLU7/WeQ
	o6lMIvpt5uE/fIW3laX7kaBj6/4mZIeemc0/YwPMKtdQ41MueeULkQO+GFXkYUL4
	Ri6XDzvtbDeeB0z0JKbJxidib7iUIvRpwNjuLttoqVEBxPIcQEBL2fa5Tnp2zM49
	VtX60vWVq3LpUmz3ZTzKxQQCpvjYEdZx7k/f1FUZlo12h6chI1e5DF/k2H6m+L/f
	bFfxFA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb46w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so389276785a.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588354; x=1798193154; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcXgkVjXe5pRR9uegUBKU7BoGXKAAaQ0UeLg9KXdiD8=;
        b=UchiyQbvhkgHgs2P2muIPc8t/QIKIYBu0XEFG8pzXpfl3H4cXmW2naS1L8auv4MtkT
         El6TtHzwHw0JFCOH+usrfMx7n/iHR3V3+aIfg59rHC9QVR1glw2s3zy6fALlBmxiuUYs
         ltOpckg9FVSHgidAuCHyIXRgTXjndbDNGZF4SkcBakJ/ZFNXUTYLP1z01WNuEPp0Pamt
         KpBxdYQCNSNeASrX2G7WfyFeyEue5vFUEcv0jiLqd3pkv68KLfGbnGlS+duh75m2NKTM
         mY3c1uK8lPU5h04EZbfAPUSV1FgmjuwwypPb3JChm8IATgYsITHQOyy+bsKUb7NMMzVa
         78Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588354; x=1798193154;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LcXgkVjXe5pRR9uegUBKU7BoGXKAAaQ0UeLg9KXdiD8=;
        b=dGBqaJwb8Vb7jOZ731LCtPcNw+5cT6Qh33dZfsJlu+wp0ApPXqsMobEYVsZMb08J6Y
         xIDsSTIcRmrmzdpsyqgVkjO0sIv7NWeXxm1ByEg3QwyC9DiImMl338E63zuW1rrWPWP2
         JfqTsYHmc74O7jKWvtHRP6D9LDXzkgzOxhPwO3IuT48As1egytqTOB4TZq6MhGqFodOE
         yl5DSvKXxQXRR9epIpnI3c8xfbLOm6dRAfJoQ8FSdCjbZtxpO97YfXa7k7oBSraRGIBN
         2G4CvvUqiWOAjMvZZv6JQ9jGiBwLwEraa0Zkjg9YhT6N8Cr+DZojQ/Y8oQYLVNFpuw2g
         h/EA==
X-Gm-Message-State: AB4q+uE5Gk79I7C/PgG6kF2yShePq0J6U/sF6qsLW8JW/o3CDUXOTMMA
	FLAWcGJsmXi/3HU52nKSaNtjsDTtRJ7o2fXCWVIFBS0z9y1bGRMfehy2N5V6xxNLDnXSIwR9KEa
	dloeV5P/IotpRi17bLXSKPx11r/w6eeMf68QXaHH9s8iNAQNPJd0cRq8zOK8=
X-Gm-Gg: AZFdTZfS0SiC8cP3yl90aNKAHuSJOQRDMOPaGpvyOuDflyRAzMGzdwYxa97Mwfp4+ii
	fg5rd0n4A5OwNw/Jqxt9dBgR8iKf6OZ7O18z/6wRTEWfdOv1Kra5zSa3M14XIxgAjIikd0NJjdA
	kw/gf4ax4ooL/He+tqFlpy+An/oHcd5fXDTBiYQnChgH6SkEzwJ3rv/V2dDcYn8l1Vl3jIEFJAU
	wsncp/nh8YCBY+4FMFiO9RJ6B5Lklnrefdp+odua/HgqY4mRtju/YFQ6fBi3FnaEC+YYC3hR9UQ
	z0q4c7I5rH+feNe8k0KPXNlA+3Rl0rnHV8xGxP6d6iKGgXhAq28FYw5AM0jBNb1Q4GqPgdvMfik
	g1YeWcrrOucfN86Zwhm+i4XHVeP2R8HegCcAfkmq1BCaVL2OMWmVYEcwI9Vro2YNBJ/zf8o4+QI
	8=
X-Received: by 2002:a05:620a:448c:b0:94d:91ed:ef1c with SMTP id af79cd13be357-9504d8f8625mr323077485a.22.1797588353374;
        Fri, 18 Dec 2026 02:05:53 -0800 (PST)
X-Received: by 2002:a05:620a:448c:b0:94d:91ed:ef1c with SMTP id af79cd13be357-9504d8f8625mr323069685a.22.1797588352506;
        Fri, 18 Dec 2026 02:05:52 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm30320635e9.2.2026.12.18.02.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:51 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:05:40 +0100
Subject: [PATCH net-next v16 4/5] net: xdp: add __xdp_return_buff() helper
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-stmmac-rx-mb-v16-4-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
In-Reply-To: <20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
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
        Russell King <linux@armlinux.org.uk>,
        Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        bpf@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX3DttHwBHlZ9+
 qyqbDTmBU4OFBWWIXlx8nIJPQxzYY21kipj/mdZhY6zkESkDMvsa7Et1nyr7Pgw7jn3lHcygF5P
 IxFuFg8Mt4xp10pCm8OQzaoa5z22kld8wiGH4KdLy3OgQFb8lQP5UmKXKdC1gj1GQUqEMaGTerk
 JDcqYyp8LcuSG3BxC0n0GyUYyRuoJ8sWYE1R6vfikaER76JVFKuRKW1mJQa0eUi4ZWxtyn9LGFO
 FTR8RamsV3KrDAkzfw4R6EoocfUqqICuBdDeZGTjs0A0OJy7V5ZRI+7yLHJlh+QZu/WJAphOdPr
 HjGyDc5GS7bjr1q3xriJnlfpW0Ichk/1M+/E/WSyIP196pNRuUJb2C7o5qP8bh4/Fx17slsj52V
 gVO7uCAxTxtQOmv83fIDA42FCUFiwXUg7O33NlUM69S/PpDg+aKvVRW313rxrOKe9EIlLPvACc7
 747rVc01LcMl2ibN22w==
X-Proofpoint-ORIG-GUID: MwpF-T8C_Vnn-FqY_d1k1krlJkJ-lDqX
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b250582 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=EPvaxb3vtNQ3FCvCQEgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX1AmPDq3QGOLZ
 Lbpz3HRKuqA3ZVgteJ4EOCY/8jloP+l3yONUSTVnF/PRm54f6gKJle0YJhpyRaQTP7tc+/9MP3S
 zWSZZiq/Xpu2vC1Mxd8NEqWnZlAK+Ko=
X-Proofpoint-GUID: MwpF-T8C_Vnn-FqY_d1k1krlJkJ-lDqX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

xdp_return_buff() always releases the fragments and the head with
napi_direct = true, which is only valid when the caller runs in the NAPI
context that owns the page pool. Drivers also need to release an
xdp_buff while tearing down or resetting a queue, where NAPI is not
running and direct recycling must be disabled.

Split the implementation into __xdp_return_buff(), which takes the
napi_direct argument and is exported for drivers, and keep
xdp_return_buff() as an inline wrapper that passes true, preserving the
behavior of the existing callers.

This lets stmmac use the common helper with napi_direct = false on the
teardown paths.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 include/net/xdp.h | 7 ++++++-
 net/core/xdp.c    | 9 +++++----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/include/net/xdp.h b/include/net/xdp.h
index f01fd13e547d..66458e3789a9 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -470,7 +470,12 @@ void __xdp_return(netmem_ref netmem, enum xdp_mem_type mem_type,
 		  bool napi_direct, struct xdp_buff *xdp);
 void xdp_return_frame(struct xdp_frame *xdpf);
 void xdp_return_frame_rx_napi(struct xdp_frame *xdpf);
-void xdp_return_buff(struct xdp_buff *xdp);
+void __xdp_return_buff(struct xdp_buff *xdp, bool napi_direct);
+static inline void xdp_return_buff(struct xdp_buff *xdp)
+{
+	__xdp_return_buff(xdp, true);
+}
+
 void xdp_return_frame_bulk(struct xdp_frame *xdpf,
 			   struct xdp_frame_bulk *bq);
 
diff --git a/net/core/xdp.c b/net/core/xdp.c
index 7f9f4cb7dbd3..8b4cf859658a 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -546,7 +546,7 @@ void xdp_return_frag(netmem_ref netmem, const struct xdp_buff *xdp)
 }
 EXPORT_SYMBOL_GPL(xdp_return_frag);
 
-void xdp_return_buff(struct xdp_buff *xdp)
+void __xdp_return_buff(struct xdp_buff *xdp, bool napi_direct)
 {
 	struct skb_shared_info *sinfo;
 
@@ -556,12 +556,13 @@ void xdp_return_buff(struct xdp_buff *xdp)
 	sinfo = xdp_get_shared_info_from_buff(xdp);
 	for (u32 i = 0; i < sinfo->nr_frags; i++)
 		__xdp_return(skb_frag_netmem(&sinfo->frags[i]),
-			     xdp->rxq->mem.type, true, xdp);
+			     xdp->rxq->mem.type, napi_direct, xdp);
 
 out:
-	__xdp_return(virt_to_netmem(xdp->data), xdp->rxq->mem.type, true, xdp);
+	__xdp_return(virt_to_netmem(xdp->data), xdp->rxq->mem.type,
+		     napi_direct, xdp);
 }
-EXPORT_SYMBOL_GPL(xdp_return_buff);
+EXPORT_SYMBOL_GPL(__xdp_return_buff);
 
 void xdp_attachment_setup(struct xdp_attachment_info *info,
 			  struct netdev_bpf *bpf)

-- 
2.56.1

