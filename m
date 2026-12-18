Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588353;
	b=tbmgYXhzQGDQntBvEV+hptZVpBcU/y3dFkkshuE0zebyG6bLxwuj/UWmv8VQCwYcxkyU
	 gXQcRYhLOpxtkG+dRz+HPAd8amJ7DP1HLDB6URJHnSpal7TVpewhmwKUIw3+VKCG/ilyb
	 FjGUcJgwe8Xujn6ybMf96zrGZQS9BOjclrWMPnYBn1plIOObIhTFH6sxRY8z2pfh6qTHw
	 mbpnYqq9l7nl2mOzlxTqOlwbR/D8Xi4puHMOI2Mi+3V9qqv1s4XiOsJeoahtE3r7ymfDl
	 WSP+XwyKOk43tdEpoM4mJn8InlbfKAaG2zeivS9CPF0fazkMCJTIXp8TOFpJzhfvwow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=55sWu633cmlljfSmd9uWNuqDQhbVYGAZ+DsnrZQ+dtA=;
	b=XRDCQG9wkKp9BK+aDDDbGXdz+m03E3WFYSFfrjRVrvqt0uSxwCwYGvgh5LgLaH7NK2Bj
	 edQOkjQjK2t67nYUg5l4u4IgQ+83LeyYvRN2N2sQS2KM2mlgWzA0lJQm1K7QQq5PlpOL+
	 Nao9sROuUiv3e6IN/Tv5ZbxFbJepNVJHHBZaG0t+GIooVepBt8lBDRzmepKW2RYgYO6hN
	 Fbauvs3CzOI08ni1nVVqnOrMQiZjKibmcI3MwuyHvMIbs4JVuw1reJS58BQOdBMOOEU0I
	 bA0X3xYTYPAeWf3iAQv4rHGkYVL1BpXMvYoFsw9olyC7AfpjDnGHu01ledfDSyrMtCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA8F3YM2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C0hauIUw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA41F606A689
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA41F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA8F3YM2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C0hauIUw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Ppgx4064042
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	55sWu633cmlljfSmd9uWNuqDQhbVYGAZ+DsnrZQ+dtA=; b=FA8F3YM2611TSw2R
	U++BvikVsRfgOqe2hlz2A0rFz+9Qd8u6fqygaJMMguc5Lq+LP1A13O+mIoOjX3w+
	b7BDmrCP4GDoaWy7LRfqIRjcKwmcp8FhvbTevVbKH6rrBsRZhqpekPNY/1mkD8Zl
	niI5J3KjFBajClEB/TdOgRqsTrCr+BOh/s5rNZUSHD64qoPm9H6RorTT357hzREH
	li0Ua+uTwCSzRSnhHw/dbnNs9ERbNgy6NR9KhlmPVpFs2LBOj7HoH9TedBwg0mTa
	3IfWIfkP7Yd3yBDZmPL+6bs24BloS3IjSoaYkduzrio/QuaGE6jeqUhI6I5Ev4W8
	O2jBQQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9cka-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:05:51 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f047fc136cso521405e0c.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588351; x=1798193151; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55sWu633cmlljfSmd9uWNuqDQhbVYGAZ+DsnrZQ+dtA=;
        b=C0hauIUwLP1cOoDWWAhwROF5+W61oWsJayqA/XBkrslY7GTBkxIVMG1qTkTR2FEHJj
         37Y6DcNZSIHPnOyx5+kcjZZxaXapuRxZngNi7CY/LXfHeslBjuj9YjzyFvYQuxBnb+RM
         3EibsX7YdjpDEvEgEOMSGIjmGQ2p3Z+GfzEW9jWEM6kvc9QNFx4kLUfLAyeNRcaP32b7
         1AvJt/YQ3MdjhQ0/A7XRTikFK1+5gAmAPk+gyWOImA5RkA/lHoLHt3V9WfmBZ/6HPWWo
         75x6CReQE82fgK53WB3HjhEyMxG3F4uUTfBh6dleHVqP/WUk0lfvIczB8Y6Jtha/XNm0
         cpAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588351; x=1798193151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=55sWu633cmlljfSmd9uWNuqDQhbVYGAZ+DsnrZQ+dtA=;
        b=XT7WrOivNUk1w4TmWNjgIoqsnWpcnVJHmN0Na4PIzU9nHrcy8Iwb5eMKfMb1JkQPya
         LVHPwLFx/nHRpdt8XVIcHDre16ypxBty0jLDqrzJ8xj1gV6qNIUZVh3WBq/fgvAN1guC
         KulA/tEwKmfMozrJ12bANrP0ZoRwwLO7WOdVStt7MkqgSpImhHF2wAo7uj2JiMgDXkpw
         fIASmD+KccmzOVUYrSR0z6RjQ+R+HTznw35+Ohfuxcj22bBM8jP+cyww11p3o+JSDQqA
         TQ337qQlEnsdjnDAIDja5f19EJ6QwI2HO6kQYTR3INWi0tmqkdbMXkOc364hhri34qi9
         wU6g==
X-Gm-Message-State: AB4q+uFbvdH70MNlLDAt2Z+7Rs5jNR9ghx95+sySxn8QqwnA6dJDrDPM
	J2647h1r0yP34YPIbvpdjkgGxuwbDm73fLHpE014pmckH6XJHJcISMMnq/3OEIf0Wez+8zozCYi
	XbC4AEVEtGkYWCffz5KMBjntnHVYM/sNUvHbIgcT++FaB2yyL534t1z2TFY8=
X-Gm-Gg: AZFdTZdtL3nouy1I+EDZXUW87noJHqlsS9dI8BUA4nI1rPoE3jckHVToW0LYuJLEkvk
	evu7K+vvjVWZdJuvHsuORc1ZTNiNPWGU5EWsklBO2tY3acjPvBSx9SqFk5u07VxePHsXqpKZjtT
	Nu3JqxGZce3SozvXdx0S5OvHrCFcRhXhJfbRLLY6DGnZeHFOQyJpBjpzxJg9efTwVD5wkSoBBql
	tD5OO8UPomA90MuTT5Oc7mVTq77ujs8nw+hIGFmdsS08uFF6i0Jrm5u+a0xbqZ4wjaURJ6naxMy
	DZSOnZL4kplSZk5IIVAr/u7ldYY5VQOHXiLOP4XteJ35lnLHrD1+M/ktt3lHgUB0h4w6Vg8W6bz
	6QH8LD7k7UEsSUNO4NBVvAAVDaPSGnj8Gr0oZBhebHtky8+jmxh6atwzWHLeDRGyEwNsjDBlpTx
	s=
X-Received: by 2002:a67:e7c6:0:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7dd6c18b698mr2264180137.6.1797588350785;
        Fri, 18 Dec 2026 02:05:50 -0800 (PST)
X-Received: by 2002:a67:e7c6:0:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7dd6c18b698mr2264157137.6.1797588350231;
        Fri, 18 Dec 2026 02:05:50 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm17585781f8f.11.2026.12.18.02.05.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:49 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:05:39 +0100
Subject: [PATCH net-next v16 3/5] net: xdp: add xdp_buff_shrink_tail()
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
Message-Id: <20261218-stmmac-rx-mb-v16-3-7b4c8bcc18c3@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX4JBwbARzEZ75
 4vEhKc62NG6vkAbLORdZudC682/elpuVuQ7ZiXrnf904FngVBLH0h7KN+JsCUUawarcWR8KA6rk
 3ypH2i/9j8ORk0TlLK9GqhqEdp6vV8U=
X-Proofpoint-GUID: eRo4nIKh2oUdI80gommdve6XInqOxPZx
X-Proofpoint-ORIG-GUID: eRo4nIKh2oUdI80gommdve6XInqOxPZx
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b25057f cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=NV2rGKbi5YIghCh-FX4A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX5SSNyyy91FLK
 pF911fNfmv6uGpeO47DYVm425tP3QoZT+uklE70cvJ8wvjOZcOb6BwoH97WkEKRxQf35f//Vs2l
 wNZ4bBtZ3CjC00pMFe4PFPuUHICJ34p7wERFkyEjPJ3NDhiEP43jqO9kCVCoylMrSZoXSOzSG3o
 fXFgdm6RheJx43hk5pM/xdstjc9FKzx8IfUQIWECKlKUbI2Z8YZUQJByC5bRr58nvdJB+UahAAB
 AJ8UO4FnX+v3SZwvTIF0m76FqFaPljtmN2EetlIbfudQ3JE6glV3KRqx+aBQ15jlqO0l3zdaSfz
 193MiX2kRJhh+BEaVnnQwID1ZIzW3lhFoieQWhnpjQkzr2+Hf9XHAaKf7cics60FRM4G6uZjvFG
 uXibQ5vVFmK1YA/k2vxAKII7BtEsCmFRfpRj3vOdC1n9yiPw9+j4kKS2a3t5l9Mjie4kNRZWEUR
 7ssu4A86CYmktBjJ6mA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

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
index d0269a995b16..f01fd13e547d 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -401,6 +401,9 @@ struct sk_buff *__xdp_build_skb_from_frame(struct xdp_frame *xdpf,
 struct sk_buff *xdp_build_skb_from_frame(struct xdp_frame *xdpf,
 					 struct net_device *dev);
 struct xdp_frame *xdpf_clone(struct xdp_frame *xdpf);
+int xdp_buff_shrink_tail(struct xdp_buff *xdp, int offset);
+bool xdp_buff_shrink_data(struct xdp_buff *xdp, skb_frag_t *frag,
+			  int shrink, bool tail);
 
 static inline
 void xdp_convert_frame_to_buff(const struct xdp_frame *frame,
diff --git a/net/core/filter.c b/net/core/filter.c
index 0b53d44f6f26..752669af2bd2 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4448,88 +4448,16 @@ static int bpf_xdp_frags_increase_tail(struct xdp_buff *xdp, int offset)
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
@@ -12860,7 +12788,7 @@ __bpf_kfunc int bpf_xdp_pull_data(struct xdp_md *x, u32 len)
 		xdp->data_end += shrink;
 		sinfo->xdp_frags_size -= shrink;
 		delta -= shrink;
-		if (bpf_xdp_shrink_data(xdp, frag, shrink, false))
+		if (xdp_buff_shrink_data(xdp, frag, shrink, false))
 			n_frags_free++;
 	}
 
diff --git a/net/core/xdp.c b/net/core/xdp.c
index 33a6740b411f..7f9f4cb7dbd3 100644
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

