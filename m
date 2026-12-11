Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984868;
	b=lowzNKx9TMX95EtDyRVOc755H1nS3rmtulOnQHqL/wAfHF1B9hchZAGleDfYHEmmgqj3
	 j3g6U4tcCEa85DXW9KkdkxvG9URi5Rca1Ke9UiSYSLw0Qukh9zUNfkojhy3mkvT88iMxk
	 z6CNJt9QuHga4WBpoEF+xobxX4SBigCH6/u32XCnLyJGaiJiDhJmV3LBXvsTrPaGwBJqC
	 SnmTPXWNZ+f4VEb7rNP1YumeVoXwGR9YhOR85ASyGhfSYTVGYUU0QHa6uIVUlQlnhz0EE
	 KWe8OT2mVnPVMtD6kdixETacsj5hyUV27Xpgu0nUVVzBiPzEAHGT8AAJcWspR7UBTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984868;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3iDu+LMzycewERZkWzp/22WkqrXmsOn4LwBHo5ADzaY=;
	b=46Ir/0vKi40chZlJfU8Dgo2nrq0SguocAr/ZguuN+eMB5X8J4XdTGfL3T/pTRODU3WWF
	 fIMMx7Ng1ACSF8s9KaXfK1Bd3K1oygXa/Pbiz6uMpCXzYd5xPntERVibTMEnRGPMx7tUo
	 hgJRwz5vdWSHsRZ2UUhL8OX69WpLkRiPg9KL8/yPI6a/fV29wBL0juLNKTUneda/7xu+A
	 8NWiF+c05QKLE8FShuvKzKbrv9L5i3tVNljEHpRoyjUEfcIA3fYyNFZGi5xeqmjQUt79a
	 j8rGt5Cq6TMHMWRLAmv+G13hUkea7uIlz5ktEejxAGBpxkVWtUSkpGlK25Y4F/zs3nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BcJNMVM+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DQoM31PM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2DF606A684
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2DF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BcJNMVM+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DQoM31PM
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pXbk2019627
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:27:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3iDu+LMzycewERZkWzp/22WkqrXmsOn4LwBHo5ADzaY=; b=BcJNMVM+G3B3S2gp
	/I8PD82KZXBxl5+slOZ78AHwEzR00QM9D6CmZRLKIZCvQ3dvFyIDBYaJaeU5vXEO
	gNn3r1oDQeH770qslvLhWT2B/ku1JBd/Xsiidn5oZnNfQuv6d4xMPgooSs3zIT2a
	9LEPiwLOYDq1fdRKSooNimVt95OJHq0GMax7uFhL9xXbDi/oA7onTvlYHODK16Ks
	7oAALwE4qMJ92NNY7K+ZjPBxEOMw+bldjpCCiC6MVKGLSN7puse7MAyZ7CYUj+Mk
	4IfkRv0uvVs7NPjx5rT4sLRWriHRDid4ckif0iQxvhEzaV2ZCt2ek/agmQ9oEHiq
	uNvBNg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1twhq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:27:47 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92106c98714so8338416d6.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984866; x=1797589666; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iDu+LMzycewERZkWzp/22WkqrXmsOn4LwBHo5ADzaY=;
        b=DQoM31PM2oRE1BYFI/6uDEeJnQe07vRh28ryXsKEaN93GBDM1QWjtm09zmzI/8ELM1
         6WE6OPrl7FENAjISPtKtYCzF7TxgswiGBzPv6uOWbo1ltTU/yxIdrJbuuqKiG/1buAEX
         ooLyfIlGIWKM/v6zf8Je89on6qhi2Wg/4F+rhowZAAVlCgOXq/P7oh9EXfKjf+fTUYnB
         tBr4Tl1eGfbAS/0hvQOFIVdVBvtb2EsuVqPcmN3O/vW/lhl6VdKf3uRB9RccWQsRwleN
         rkOwAy+Fl9nolG2J8tXeFEepAgm2xdLz88qkjwWPDMWDrqxpYRQ5BMkDjvvccEUTPOGg
         6jSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984866; x=1797589666;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3iDu+LMzycewERZkWzp/22WkqrXmsOn4LwBHo5ADzaY=;
        b=c/kryygyRltDK9z78Cl3yjqb3AUAa5utGFngHSKD/YritJ3LmPpj4+fyC4/gpCY2iE
         KV89KcEksF5bhvbmADew1ea2VCIyk1Z6SjyPUaUPVNvZFNxSKfviqWYAWvN+Ol4MFXg3
         d4v6ckpmDd3sQNLbETm/gtrml+99R0dacXeRCIaqOkiFcwAkB29Q9EXpxGXPsmue/Y/g
         86ZzAaNF/R2udd2o4qqF58+3IXBCkVJaUqGgjXIxZbKxV/0ovYfnbJUZmXQlTqIsrMh6
         OHZyZKH7ML2T0Wvoae+37y24S4z+WSqcd1urB8CdBMCd6teNnWeVaGWCPVScdjdW5hAW
         KXRA==
X-Gm-Message-State: APuU4Z8gnHlsEt8NnuCnylFZmve7KAt5LeEs6XcX96BQMy9P5MyC8BfT
	UPv4NN34k9cDbJ6BjspVY6KuQ1jC48e8lANv8G2gku9J2CoNVh1oJRsZ0JYFeFKox2w1mNHCsSb
	/fXKxTIzPVOW+SlkYzINuJutz9udIN0CHp+5OaZ8SD0fuAmBWLSVNGqGIwM8=
X-Gm-Gg: AZFdTZe3P/95Ds+qWaU60JYVuZ6nLmWeWLFpN/ksstSkMkeo8ApOe8AhU+8eqrzLfpL
	x/jPMddKzJ72kLYrZHAlRtbqaKWAyerZxup79PriFcejVi8mbXS1UUfyROsKsOPTgWCTQlpO/+M
	3EpC233oIsZ8k3uNGmT7qj7vf7jZS2OCiHnpmGURc44rx0qsF1cQ7qah0CwbIA+4XEjrDFAYohy
	ebRofDBlRYYZ8Ojws7Al3bPpeyCIwOULYY3DtncSeCoc/JgNxHEHg/DD2fkYShdLftv3HP6+ZM+
	oRJnCvZ3ZeoBDd8HVP4sCSuXvTyz7D+G2l6Kgt1lN2pyeFYX2rnWxmgVgsv2/krIpJ0W7SfOz0x
	Ib/1QsAbTW6xZRpVNdp7mX7SOOnC2DhUm7x9a/L6Y62aXzaZnLNMi60yJ24YrYyA=
X-Received: by 2002:a05:622a:3cc:b0:536:2fd8:a4d8 with SMTP id d75a77b69052e-55e99198234mr36949981cf.15.1796984865798;
        Fri, 11 Dec 2026 02:27:45 -0800 (PST)
X-Received: by 2002:a05:622a:3cc:b0:536:2fd8:a4d8 with SMTP id d75a77b69052e-55e99198234mr36949431cf.15.1796984865046;
        Fri, 11 Dec 2026 02:27:45 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cad9sm4267509f8f.38.2026.12.11.02.27.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:27:44 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:27:27 +0100
Subject: [PATCH net-next v15 3/5] net: xdp: add xdp_buff_shrink_tail()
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
Message-Id: <20261211-stmmac-rx-mb-v15-3-ab1c157583c7@oss.qualcomm.com>
References: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
In-Reply-To: <20261211-stmmac-rx-mb-v15-0-ab1c157583c7@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX08bkokBdJg5r
 LJMlCke++l3P4+D9Db1jYYSAtTor7PKMfYTiJYCgLLj7H8rw+5F5INgV86HXnpft1QwKnMZ8MLB
 ZAxO+53FD9KXG8usB/VpSc/4MPzy7NPS1PbMIoNiIwUFlobaXnK1v/UXjSlHxmuU+INjLvkNYCt
 MujKAJG9hS6AUYjbB43mAb9mI5OUK45DCFv3rcNhlfD89vqGMcNuXa/wZBI4fJygUV9b39IElMg
 JE3m/9Gxr0UajO8ZSvnnY57wpGGtJB9b3YIRXw+ckJVO5aqLRGN/8eL+Ru4VnfiEdV6gnjH1/IZ
 34x4rz27R7ZSxEoF4zZnmiPLs0aMrbCiq64/eDRtRi5xeXZ+FKOOGeXq/pJBbNV9vDmpJaSKzY8
 emZDh8qIVWbtya0iadIdxSNs48mO7pg1d0mXoSGZR5WD/jdmVcCRvxxohJB64xauiEeCUyiw6/O
 9MQJl+HLvDcZsloW4dw==
X-Proofpoint-GUID: ak9ey5F3WXkcLUA_VLvjjmc9iHHu6T8K
X-Proofpoint-ORIG-GUID: ak9ey5F3WXkcLUA_VLvjjmc9iHHu6T8K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX6hbOGLZL1QVc
 7NyIq5LL51cHHj4mtdXCFSSGCaTRjqv0pP9leIgtLaLjzy24QRnT9ssWaDWbbV6u1G0yuIT6NiW
 wSWDFNmPMWYb6Ro1/jhkpKytlGK02TU=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bd023 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=NV2rGKbi5YIghCh-FX4A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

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

