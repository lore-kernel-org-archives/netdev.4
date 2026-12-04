Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381114;
	b=Bqj2CdUX3ij1q9CyIaHcNCIAtuvsSZxAcwBzV8n3HUIkcu9Z8/QkRWALV8L9e64dg9NE
	 02NsUpYtoH7V+qz19g9F3XlD86gtkcdsdLk2/Dl7yRYeDmOyyAuhWCh0XTY6ZLpBUlLfs
	 a3wKOCx6HQdNHIH5L70iDmvtRZcY4C7FqnNUhbH47NJdZ8AtOTc14Ueu7IX7cbe3Jslx5
	 jz9N/DpvmraClL30oVX5geNMzbt5ULeI1J97rJxaw0G7Z3YSfz/8DuydM6Z4aZMT7cCdA
	 LdJRwJPzflxN38DRp3YyThZ94XpOQ/1XcOgCNwHbbgcJE7dUqxOqQxunnWcwLZ/3/Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3iDu+LMzycewERZkWzp/22WkqrXmsOn4LwBHo5ADzaY=;
	b=3Jt0Q944cPiKqY9e76dTyufNslAQ0yeqDv8pqmO+o0b2hrT2CM/7IjRvG7aPQmpIPHiA
	 dXYqEEh9fxnv2FF8iZ4qcmvQfWom841SQ91oF1mJjImyxP+vo5uV6iWLJ4q2c/E3DiIwf
	 89Bfz0eo15Gqpi3TCGg3ILIWlMVvLX0Be92xjsAKqtN/lfSMi095/PKR3EnJ2u6L3HUAv
	 2QVfZ8RN8VLUizzN/bXJNLo1wd1/AD9Xs8vTZSgoBEOwEAN+91UxfVBkJsIRHS5dlXJyq
	 jagrfOUy9WeW7wAu5oBOQvbhwVCN6u1UNEtmUB9utoAsgvG2S2YxpfaMxW3P7ojct9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmMMRnSh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqSKJliB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83894606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 10:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83894606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmMMRnSh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqSKJliB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45H3pP3647374
	for <netdev@vger.kernel.org>; Fri, 4 Dec 2026 10:45:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3iDu+LMzycewERZkWzp/22WkqrXmsOn4LwBHo5ADzaY=; b=lmMMRnShrj2g3+O/
	UYznV1a9eX9hYGb0RCU6OwKOComRZ7r7ov2dkDCsVN6YXefJeaaVuzeZamfiqmBR
	cL/EeM1Gil0G8/iI+VLt14yQyeMANFBl34IvyEFVDYiwdLR+UBjRCeUwNZLeUbQ/
	gHy50hrnjMMLspuxt3owV9cUYVAfKtrEh2y1PufF2WnDcj/c5wd+duIVEI28szbZ
	/MWXUUhP6oVH2oZTkgHsc1zmx3K9akIKAV/DTeR3tJ7QyzaVP2NGybkFNORJNP0G
	NtfTaIZm2vFKpGDmo/m6sO6KADpDmyGTbwke5H1QeA7Gt5KhQCIMEff3reEtlBhY
	Ilo/6Q==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w8yxd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:45:12 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2f2df81bbso696356137.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 02:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796381111; x=1796985911; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iDu+LMzycewERZkWzp/22WkqrXmsOn4LwBHo5ADzaY=;
        b=eqSKJliBUI5iViyddWDriIk6V9N+bBZTwZEEzf+sYVB9ojg9Gg/WL20kG5bYFxP+xr
         k+vviZ4E9EFYKDWr+BPFHrDYsW/2cylDHC60+U57fiC5ymRZpgZAGdt7WPZUNoGlNjPT
         lP+B6e/HTVHCTtEPHeVKpZBMo+/xm48zgncNFCL9TB1Gow0F7cI1FlaVmbUk204Ldek8
         0XboJvLhQMK1Zk9qjd4pF3IzuEODvaXFlUj+XSfPoZKSSenZSYLVUIBXg+3rE004dr7G
         cdHjkkGVsH0lnTZi0Abwrjw6oFy9mupXWDRv/AFjCFnJRWGIMyg4LmL7wfaidDDvmIsF
         9brA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381111; x=1796985911;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3iDu+LMzycewERZkWzp/22WkqrXmsOn4LwBHo5ADzaY=;
        b=HGNlM9bYzcA3ovBF/KXoGYUWBhCgK+W4fsXz/VmbKhrF7MN0WyVT8hLVLquOaiQsUe
         eTy3VLvvvajv8LnosuAQkxUVvMVOHYib3Qy6C0AHlAMI3MRtTWt6f5IxwycqhI18GtOE
         DNKSvBRFOrTGkZqtKqScyImXLME2TvdHPc+vhaOyEnTVTtPYkKq6cgp5pklLlTSEKOVF
         fvpHe78s33WnbKSrDPtGlPwfTro4f/12yr3ehL0ya5EynD6xCn2/q10Y3RBtK9jiSmmr
         uU6v/VEB2KoYtjW40ZECiUGfHy81bWXNcJEve7KOT9GnGZj+Onz8zMmsy873C+H7TwD/
         BN5A==
X-Gm-Message-State: APuU4Z+Rv3/LZViG+GOqZ4Q4UELeBK5rcFKBE5pcrL31N7I861suMQuz
	4Dp/Z2bDENtQS/yvximpzjhUQVUVc6HVhLuO1mjO3Qm85aaHhSI8h+ECTQrJfvCnJLdm6CTORvd
	HYVChMxyRU5a9bm3eFxP/PW4q4uOJwShwTapZ57QmVopa3B/z+4tTLnOsjF0=
X-Gm-Gg: AZFdTZcf17nN+EfcMiD0q71dfHViwL/86CsqwcnXkP7t8fsnMLTWw7hiUZILERpga9Y
	tWKsYmdDW+rAv12KcSJ42NedlbCHsZmBmhhqZFe3no5InaLTrkHzKD2AyeJl7b0FNVIdAffhyF2
	he+fDre3j06Jv9+uSJJT7g7uXwFrJ+crONXnXfbeIW+9sQlMWRRHGs7P+Gaozonhee1nu26G7Hi
	P3Btk4InQxyV5T7C9KbjJAAgbUnGEUWWIiiiFLoPHm35AFUya0ITLEFhFHm50gAYyRX7VrvXdGt
	oD/kxt4r4HV+WsdPTsFfCwzwt65JVKibzUbAUGCe1/BMo1Co+gjQ/RHnEvqbhEbO81PIYCuSTqX
	9tprtn5mFQau9DsKDzKjXJfGe/8oscT+tYjeFarSJZuSbOIAzvnaKGRB6M/2vZ5s=
X-Received: by 2002:a05:6102:5122:b0:7d6:83ea:1183 with SMTP id ada2fe7eead31-7daec7db9d2mr1163343137.23.1796381111361;
        Fri, 04 Dec 2026 02:45:11 -0800 (PST)
X-Received: by 2002:a05:6102:5122:b0:7d6:83ea:1183 with SMTP id ada2fe7eead31-7daec7db9d2mr1163295137.23.1796381110747;
        Fri, 04 Dec 2026 02:45:10 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b07dsm4483296f8f.30.2026.12.04.02.45.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:45:09 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:44:46 +0100
Subject: [PATCH net-next v14 3/5] net: xdp: add xdp_buff_shrink_tail()
 helper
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
Message-Id: <20261204-stmmac-rx-mb-v14-3-5506796fd39e@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfXy+KIPVIE0auS
 86DJt3FKfskk+W9VAFg9iW7ch2h6VNyDxTbUzXFCBvZ7HcXo1gE2GvfGo6f4UIERvTsvBPqKnJm
 bkMBJcbJlKEjqiE1HN58BVp/y4suvJri+miwhC4U6u6h1MaNWcIWUEEpc3LqmvTCl56wrU/kt73
 CQ3fanItyXEqqRZJ/bbiiXBuV0ldJK2aB2LBrkebVSZ9Wndl7AaC8T5xzadZMKVErBMykP9e8n9
 iAw/6pMZsROUbX6Cl//D4z2NjsCXKTLsTlQZQYeoLNpdzR+VM0pQ4ppOvna36cs2BcSxAdlsy46
 +oePvDyWS1ce6AYid80IT9I1MWG+7+1TlkC7SCvUZCR28ELOoxyyxoibHHAHPYPJogJBoRl62kT
 Sso8D74xEs53rqXkkW7cnZIWk9V4GZ0u+ILIfxPZ8n3C+kOS5pNU87Hc3RnnGq/RnHr+h+CGugG
 NH+ey9yEoBM0CRRNXqg==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b1299b8 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=NV2rGKbi5YIghCh-FX4A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX8diOeOVGxAJs
 5okQSDc9iBD+gkHZqfEFmjkU+/+XNvibAMt+DTkyGZYwN89caIwPuTVIOLHtM8VB82sv6dV51It
 YQGo43IARnvAOHF41TLp34DUqD3O3i8=
X-Proofpoint-GUID: RK5LKSenlFNKsY6lkZy9Ixv8NES_CN9u
X-Proofpoint-ORIG-GUID: RK5LKSenlFNKsY6lkZy9Ixv8NES_CN9u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040042

Move the XDP tail-shrink logic out of bpf_xdp_adjust_tail() into
net/core/xdp.c so it can be shared with drivers. The frag helpers
(bpf_xdp_shrink_data_zc(), bpf_xdp_shrink_data() and
bpf_xdp_frags_shrink_tail()) move along with it and are renamed to
xdp_buff_shrink_data_zc(), xdp_buff_shrink_data() and
xdp_frags_shrink_tail().

Add xdp_buff_shrink_tail(), which handles the linear case too and is
exported with EXPORT_SYMBOL_GPL() for driver use. Unlike
bpf_xdp_adjust_tail(), it takes the number of bytes to remove as a
positive value; bpf_xdp_adjust_tail() keeps its signed offset ABI and
passes -offset for the shrink case. Negative offsets are rejected.

bpf_xdp_pull_data() keeps using the frag helper under its new name.
Behavior for valid offsets is unchanged.

This lets stmmac use the common helper to strip the Ethernet FCS from
the xdp_buff it accumulates for a multi-descriptor frame.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 include/net/xdp.h |  3 ++
 net/core/filter.c | 80 +++----------------------------------------------
 net/core/xdp.c    | 89 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 96 insertions(+), 76 deletions(-)

diff --git a/include/net/xdp.h b/include/net/xdp.h
index 07231adfb5f8..02289028044c 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -388,6 +388,9 @@ struct sk_buff *__xdp_build_skb_from_frame(struct xdp_frame *xdpf,
 struct sk_buff *xdp_build_skb_from_frame(struct xdp_frame *xdpf,
 					 struct net_device *dev);
 struct xdp_frame *xdpf_clone(struct xdp_frame *xdpf);
+int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset);
+bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
+			  int shrink, bool tail);
 
 static inline
 void xdp_convert_frame_to_buff(const struct xdp_frame *frame,
diff --git a/net/core/filter.c b/net/core/filter.c
index 88b8604133da..979a6b452fd2 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4439,88 +4439,16 @@ static int bpf_xdp_frags_increase_tail(struct xdp_buff *xdp, int offset)
 	return 0;
 }
 
-static struct xdp_buff *bpf_xdp_shrink_data_zc(struct xdp_buff *xdp, int shrink,
-					       bool tail, bool release)
-{
-	struct xdp_buff *zc_frag = tail ? xsk_buff_get_tail(xdp) :
-					  xsk_buff_get_head(xdp);
-
-	if (release) {
-		xsk_buff_del_frag(zc_frag);
-	} else {
-		if (tail)
-			zc_frag->data_end -= shrink;
-		else
-			zc_frag->data += shrink;
-	}
-
-	return zc_frag;
-}
-
-static bool bpf_xdp_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
-				int shrink, bool tail)
-{
-	enum xdp_mem_type mem_type = xdp->rxq->mem.type;
-	bool release = skb_frag_size(frag) == shrink;
-	netmem_ref netmem = skb_frag_netmem(frag);
-	struct xdp_buff *zc_frag = NULL;
-
-	if (mem_type == MEM_TYPE_XSK_BUFF_POOL) {
-		netmem = 0;
-		zc_frag = bpf_xdp_shrink_data_zc(xdp, shrink, tail, release);
-	}
-
-	if (release) {
-		__xdp_return(netmem, mem_type, false, zc_frag);
-	} else {
-		if (!tail)
-			skb_frag_off_add(frag, shrink);
-		skb_frag_size_sub(frag, shrink);
-	}
-
-	return release;
-}
-
-static int bpf_xdp_frags_shrink_tail(struct xdp_buff *xdp, int offset)
-{
-	struct skb_shared_info *sinfo = xdp_get_shared_info_from_buff(xdp);
-	int i, n_frags_free = 0, len_free = 0;
-
-	if (unlikely(offset > (int)xdp_get_buff_len(xdp) - ETH_HLEN))
-		return -EINVAL;
-
-	for (i = sinfo->nr_frags - 1; i >= 0 && offset > 0; i--) {
-		skb_frag_t *frag = &sinfo->frags[i];
-		int shrink = min_t(int, offset, skb_frag_size(frag));
-
-		len_free += shrink;
-		offset -= shrink;
-		if (bpf_xdp_shrink_data(xdp, frag, shrink, true))
-			n_frags_free++;
-	}
-	sinfo->nr_frags -= n_frags_free;
-	sinfo->xdp_frags_size -= len_free;
-
-	if (unlikely(!sinfo->nr_frags)) {
-		xdp_buff_clear_frags_flag(xdp);
-		xdp_buff_clear_frag_pfmemalloc(xdp);
-		xdp->data_end -= offset;
-	}
-
-	return 0;
-}
-
 BPF_CALL_2(bpf_xdp_adjust_tail, struct xdp_buff *, xdp, int, offset)
 {
 	void *data_hard_end = xdp_data_hard_end(xdp); /* use xdp->frame_sz */
 	void *data_end = xdp->data_end + offset;
 
-	if (unlikely(xdp_buff_has_frags(xdp))) { /* non-linear xdp buff */
-		if (offset < 0)
-			return bpf_xdp_frags_shrink_tail(xdp, -offset);
+	if (offset < 0)
+		return xdp_buff_shrink_tail(xdp, -offset);
 
+	if (unlikely(xdp_buff_has_frags(xdp))) /* non-linear xdp buff */
 		return bpf_xdp_frags_increase_tail(xdp, offset);
-	}
 
 	/* Notice that xdp_data_hard_end have reserved some tailroom */
 	if (unlikely(data_end > data_hard_end))
@@ -12851,7 +12779,7 @@ __bpf_kfunc int bpf_xdp_pull_data(struct xdp_md *x, u32 len)
 		xdp->data_end += shrink;
 		sinfo->xdp_frags_size -= shrink;
 		delta -= shrink;
-		if (bpf_xdp_shrink_data(xdp, frag, shrink, false))
+		if (xdp_buff_shrink_data(xdp, frag, shrink, false))
 			n_frags_free++;
 	}
 
diff --git a/net/core/xdp.c b/net/core/xdp.c
index 1d679e8fd649..055931263413 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -673,6 +673,95 @@ struct sk_buff *xdp_build_skb_from_buff(const struct xdp_buff *xdp)
 }
 EXPORT_SYMBOL_GPL(xdp_build_skb_from_buff);
 
+static struct xdp_buff *xdp_buff_shrink_data_zc(struct xdp_buff *xdp,
+						int shrink, bool tail,
+						bool release)
+{
+	struct xdp_buff *zc_frag = tail ? xsk_buff_get_tail(xdp) :
+					  xsk_buff_get_head(xdp);
+
+	if (release) {
+		xsk_buff_del_frag(zc_frag);
+	} else {
+		if (tail)
+			zc_frag->data_end -= shrink;
+		else
+			zc_frag->data += shrink;
+	}
+
+	return zc_frag;
+}
+
+bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
+			  int shrink, bool tail)
+{
+	enum xdp_mem_type mem_type = xdp->rxq->mem.type;
+	bool release = skb_frag_size(frag) == shrink;
+	netmem_ref netmem = skb_frag_netmem(frag);
+	struct xdp_buff *zc_frag = NULL;
+
+	if (mem_type == MEM_TYPE_XSK_BUFF_POOL) {
+		netmem = 0;
+		zc_frag = xdp_buff_shrink_data_zc(xdp, shrink, tail, release);
+	}
+
+	if (release) {
+		__xdp_return(netmem, mem_type, false, zc_frag);
+	} else {
+		if (!tail)
+			skb_frag_off_add(frag, shrink);
+		skb_frag_size_sub(frag, shrink);
+	}
+
+	return release;
+}
+
+static int xdp_frags_shrink_tail(struct xdp_buff *xdp, int offset)
+{
+	struct skb_shared_info *sinfo = xdp_get_shared_info_from_buff(xdp);
+	int i, n_frags_free = 0, len_free = 0;
+
+	if (unlikely(offset > (int)xdp_get_buff_len(xdp) - ETH_HLEN))
+		return -EINVAL;
+
+	for (i = sinfo->nr_frags - 1; i >= 0 && offset > 0; i--) {
+		skb_frag_t *frag = &sinfo->frags[i];
+		int shrink = min_t(int, offset, skb_frag_size(frag));
+
+		len_free += shrink;
+		offset -= shrink;
+		if (xdp_buff_shrink_data(xdp, frag, shrink, true))
+			n_frags_free++;
+	}
+	sinfo->nr_frags -= n_frags_free;
+	sinfo->xdp_frags_size -= len_free;
+
+	if (unlikely(!sinfo->nr_frags)) {
+		xdp_buff_clear_frags_flag(xdp);
+		xdp_buff_clear_frag_pfmemalloc(xdp);
+		xdp->data_end -= offset;
+	}
+
+	return 0;
+}
+
+int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset)
+{
+	if (unlikely(offset < 0))
+		return -EINVAL;
+
+	if (unlikely(xdp_buff_has_frags(xdp))) /* non-linear xdp buff */
+		return xdp_frags_shrink_tail(xdp, offset);
+
+	if (unlikely(offset > xdp->data_end - xdp->data - ETH_HLEN))
+		return -EINVAL;
+
+	xdp->data_end = xdp->data_end - offset;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(xdp_buff_shrink_tail);
+
 /**
  * xdp_copy_frags_from_zc - copy frags from XSk buff to skb
  * @skb: skb to copy frags to

-- 
2.56.1

