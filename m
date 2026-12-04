Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381116;
	b=eXkRdkhkg/ufNTPPdSrsXyjOnP6xr6CosexMeOdDrdPxdZUuqrx4wHSHrligxIb2TwEx
	 5KE15yn6CdNu7A9YebYFp8oQlH2o1m7u/lwFSeY7bGjuPCeUGQqEl8M8R/6g7+xt6tHoV
	 xab9hk5uBhVrztwpi/oUBtu5cpyTi8j60C2CYhjiFB2SdPEmy5ya/RLJ+g7E/kayCCXGC
	 00MIBYShPnXc73aFl+L9Y9A29CE3LYqAK9FdIoxctoKSkg4jzK26hGEN/SUokqA5kGYwk
	 5B2IyTnFPLgcT4bf7l/VkeMK/VGnpkQm3q9scsmShaVZ/zU8P5SRS6Q8ghZ1mYezrMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381116;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
	b=r827S9DoghwwppNQISdxlAYS3lqEmoYW5Cn1OzMIxcqzajmg8mIUZvyw4niKJzJsmqIP
	 BWuoPT6UIRMyrgkVZ0KdjWkEpfAvJAkgEEVx4xKdEzmRpOVue2DcOpfnyp0XM7Eb1uv3C
	 6Cj83h6jk1fhuN6FiLe0xXvseONjYgkf5rIEGtGT8EBE3kz6uATr2BEUzSsIohDpq4kjF
	 7/3FV+NgdeOW6zXKf5Qe8EsjxHUfAhkXUHK57tm7qMINKshv0vFk6oFMlSGaLbdjsgDfX
	 GJJ+BzcHRKMiOm21NcIcipc+BsSN7lRCoaPq4A7T+NQOE/G6lN53DDBvw3GRKvlCZRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jy8mI2I5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A5gW6q3c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BE8606A336
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 10:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BE8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jy8mI2I5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A5gW6q3c
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GI4S2911623
	for <netdev@vger.kernel.org>; Fri, 4 Dec 2026 10:45:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=; b=jy8mI2I5b0udjshe
	/wVsnso3vQXRO71OGC/txGsHg+oph9+Jxxs4ZOBpBugfw/G2ZNsLGi5DI9E/SWjx
	L9CENYsjr4L5gp+alamctKZ4DzAca3Rhx4SBTcUUJrVDwY6b8+mEPYyNOl7a4EX4
	8JxhWEPTUU6lA1mHbCuPZPftIz0Xrwkjgf/CSwgsCKKzHNZi6/YIVZTUUEawBcGu
	FWrVflB9UtqM5CR19yFPVXltj6wRN+eOPgGPQn3iGRthOJZmtGzVIX0extxr+jfZ
	ujGkTTcR1VskGFYcTHvNd9jqea4Vjdj7ei7hl+Mh6hKBA0GogRnQEwDMtAuxfwaY
	sWAq0Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qrxx9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:45:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so104550985a.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 02:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796381114; x=1796985914; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
        b=A5gW6q3c3MusIbYcGVMRT4WXEp7AAX0UQ+xmVeL7vmOwUg3JlQ4UtxYHdsbx+/wyH5
         0QWtWnAQIYQFCOQFqthHtCUzakg7H0uCFUJ4gYkLOHIRtaoVlsfrmpJMtYg5tzeeJWuP
         RM+mDmFnpQnpYVhLh/A+0r3bNMLQKNtX3prUJyoJX20GCYrT73NCBNDbF1eOrwcLy43u
         Mlanhzkdol7j4njWdEwI+s68KG7dpZ3p510pmoKlTIj/Pg6wCEzDli7t1gCI3jmJiIix
         7Q0LK6NnsWilfdmK2vhhyzWTIZ3IPBYST7j+vWo57xbZAnXbSq/U2wduSrS9Kriy/aUB
         WN9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381114; x=1796985914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
        b=fxGbe6Z8X0Xf43+KfrZB6M0xFS49EmXCBM5qz0Dp4nqvR3wbcEKLjxfPab0INAiy5O
         vJsA+jVmtRwsLpl9tZbO+9RbmzQO4xlrqpWyaIOPK6bcA+JKuC+wXKw3G6PrdyUNA6VY
         BV20RYWCAHCDXhYYAZjDRr/20r+HLOlEtYWjmxkqjNEmFOd2PBpf1d92Fd/Ycmvbppx8
         8yBHF4C8WUFIF6tHX4hpxd6VS8/N/ZfcI0+Mq2Nhirf0epT6SH96taat7JTabAi7FWfv
         0GdWAI6+Ts1OZ/e/mGDB/Br41W28uweOL+eKZSNgOnk65z5591bKb1MH93mxfM1XUQXp
         cSPA==
X-Gm-Message-State: APuU4Z/zRNdoeOboG1FvvctrqavtpXVMamxipp0rXoZBWjfDDijjZUpp
	DAV7VvU4FYww7+U0T0/aKyv0IICcDIdaszjXtrZM+Xp+Q/NLQ1zej6uCuBP+EPiAgTPPcBgNq3W
	roQ+lf1c/dc64zjKaU7QuBlCxgqOpXVBkUxbwVvwUcJMId94JZjUS9UzxkYI=
X-Gm-Gg: AZFdTZff0cOxWMY9K+OU97TYrlsNXI6t9K01PvQpV6EsB+yC3r8/KmokbtQXzpAsPz4
	MxotBGIvjf4NReNBEcMT7F7U5/TCBHJn1uvkSG4uxKH7PIagw3VSguelBsPEr0ivhFy3pTc5Wqm
	qI9ZoKcv0yIUTTOo1YjBJ/KFMi1jy67kbkWybegl/7HoaJHp/yULj9kItqYwWMIBMeZNbcbiE7O
	z/IdNHb8C+uZEUUAN0HO9jeqg3WXiDBMT8rHqQyMdkkvfgTH59WhZ1yBEvr9UmK/BvoqPR0CJad
	y3LLW76CvIfdg1xzKg8W0QqEqABgV8f9P3V9lkeg04J1IFirX10Ptf8h5iN+rzrViqaReMuKUyn
	YBnBSzakE7LGpMwS2j9a42+h1ekxK04rDmsenCdTygSM/Lt/u/3q14lQbuZwfFBM=
X-Received: by 2002:a05:620a:4503:b0:93f:2eaf:64cd with SMTP id af79cd13be357-94a82e06d1emr203214385a.50.1796381114106;
        Fri, 04 Dec 2026 02:45:14 -0800 (PST)
X-Received: by 2002:a05:620a:4503:b0:93f:2eaf:64cd with SMTP id af79cd13be357-94a82e06d1emr203208185a.50.1796381113619;
        Fri, 04 Dec 2026 02:45:13 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm27451495e9.4.2026.12.04.02.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:45:12 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:44:47 +0100
Subject: [PATCH net-next v14 4/5] net: xdp: add __xdp_return_buff() helper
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
Message-Id: <20261204-stmmac-rx-mb-v14-4-5506796fd39e@oss.qualcomm.com>
References: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com>
In-Reply-To: <20261204-stmmac-rx-mb-v14-0-5506796fd39e@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b1299bb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=EPvaxb3vtNQ3FCvCQEgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX9N9oX9qcAFeD
 66T/suQWIAJH8l1GcWXnwZ0kqH7tAQ+jZwWZfAh5MEBoqtWDKC3yhPAtwnT26pdHtY9mVtrCA5J
 V5x7diZn4NIiBH/ZmGI2P+aJGG5K3X1Bxe4AcjfLjbvM3LjhzUC+MasOwPyOGiD6hInF3LmymRE
 cUww9NtsTpTf1HMUS8nBrB0LI4K91SaPZYzGg8WibRd9HfwK8rdcZwbyCuEmrDG2IAF5+utSsny
 A45Zvw5Jd6qEONhmM3o5x45546825N20NLq6VPCdrDyJ8P7yrmnmKVXEIVaE+/tyCx7YzrpeHPU
 MOlGDMYj06a8zuwO/DyL8RovgjxhQ6/1gOhkNOLYwsHDa59Uaz/WS6FAgIp0Obo2jXy+PypdVLP
 RUo62kTb0SBZTazHcNoHhljl9+ka+gR8v+ubJKJcCwE5RkvDHLRnwruE637jdpOhqNU/01sLn3K
 hpeCuD0HHUkMnA2wckQ==
X-Proofpoint-ORIG-GUID: NOHmyyPqNWNI3Ki2oUe9MGpmEpbXxJEB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfXxehZFk0Mr6Er
 DaPMCROJNUzEkdGTiuZyKAr3BQ1kr+JDSNwQRrOJXLeO8JfZ6krLTS5D5jCWdmlTe8StMnMG9Ne
 tgIAEx4WVz6BkCGIjl3iQTRPCKXY/Qc=
X-Proofpoint-GUID: NOHmyyPqNWNI3Ki2oUe9MGpmEpbXxJEB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040042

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
index 02289028044c..f0946500c487 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -457,7 +457,12 @@ void __xdp_return(netmem_ref netmem, enum xdp_mem_type mem_type,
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
index 055931263413..f35ae7e118f5 100644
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

