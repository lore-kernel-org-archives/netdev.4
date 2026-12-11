Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984869;
	b=z7PTtGD9d2ZuuGwVWwCJSmHTZ8iG3DgUD734B8Mp48atR/DO9krLp3jIQiqAwShRAqoE
	 HKIBDqVvRY2RiCiQU97qeqr64ehz716+WnryN09JJ4KvTt0E/7NgyIZS31zJiWdRQkp4K
	 1RWEIZ9fFpl6Py3zOWkVqJooYdcrTGTxbAavbQWsuuqqmMON+mTdj5oXID06MzVNA8qMF
	 o8uXeTS4nSVPgtP4WhhsX9xdOqbT6yXz72LU7tW7nkDY2aoodM73u3zJPvT8cd6XOyjS0
	 RvIYMHpTRP6wogZd/r8av8et9vWfrgQFpQ60WP8LEIZlA67JR6IxXLhaI/NN1EVZnzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984869;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
	b=u1KnhpyU3xhgJoWSJkm4uhybaQrcedubTmkIT9SBbhWESqoOYjV5pI2XvSCiBuKQ2F2K
	 4E8qax4FHUfDOyqxNICuFW+WrP+eSlw8ZIDf1naYIl6s7VdJ8wyFZZciZ1g62UJepZ0Uq
	 b9GgZg4J4Ki9NR26Ab6/cTkwXTjhn4A6+riB4jVI13O6w+P4AW0WajItxN8Zdi4v6Ee7K
	 NoFg0lxS0v3aQr99MPeNPDKuUzh3v0geZEZhzr40cwnRnhhaSw/SQALycAM79jIqNWEpn
	 uZNtP09ZH/bkzGwGd8yCnJwH1llrfveoougQXXiewSu+0mN+6RpL9acE8cYLJ4ozxfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZJGlPQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N17fwYmj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440FC606A334
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440FC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZJGlPQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N17fwYmj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pFPu074272
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:27:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=; b=mZJGlPQe8g/S1GKp
	QxUtiglmRqxc6kloVrmKxwzEOg6/SWHQiVRE6Ui1BcRHDJQ+WTNgbmaR8QUKe8dS
	AXONDodO/f8OWd0D2Gk7xCLKjHfB0sTP31ZmJ1mRqmmeSlSLnAsf+Hx0wKccbqYr
	uSnz8bl3aPK3NU6sNxDFGy99mXBCdegOO1GuuW9JARKTY6XMBBsjUb5/0luZyzsB
	nO/EarL/FTmg8lt/IXQZva8OumVMq62V5jENH7HX+zvLUfuwtxMnLwyxuSi/96Bz
	gu3jnt5HPkAHRF64bQIizoGHHGl9DmzpToRAieAe+bIc1PExWqPdMFu5iNdQWrpR
	CNcaeQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90w6d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:27:48 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd972129so8415816d6.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984867; x=1797589667; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
        b=N17fwYmjIZmttyCYBFLvGKaztWOgxlkYWuJeeoqVw+270ejInP7koe5tIXBT435++J
         bwj5PseoCS/ihV/6FhopPHdEbBgmo0d92UNlej/ugPr1NbMJuhyBkVNhIfDIfYERTFS4
         KQhUSQIQCm1EixxMzbEYef/Re6pGKPrMWj9bkzmuLLFKccGY6oOADJIZferjNuz3xrC6
         kMml1phnBwmWCpK1ncUnWzLdGVVY6vhK3OVg1QAfdvE/gB2xP0CzWnXgCPIV7B0EK/U6
         BaS4SSl0Oe8EzdSE1YZBbSAIFV8g2dtyTPdt3ICBALLQaXKbYMufMmSL7dMjijYz/vuQ
         o8oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984867; x=1797589667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bA2dLmzqgo3bDop9DwrX5y7CzbVAF3y/Ym4vkMUybI=;
        b=JCl5UubGjJxHfM/0KGVhQx9BYSZOfN2P+mn9CH/n+mWpl2SUU3QIOWT0Kuy5DMPaJa
         LITkKIdKcebdbbsouhbAwRCY4LapsFskg8g/NOUL0oi3ShynP2ITyUMC0JcPCCGtnjPU
         xBJGEwngAnS9nAvAuOXwWEP1drMJnrUw/WTpqfBWRGmYBjplWg7DH/e4MNXNKGHq+DDm
         pDeMKivPBAsBI60faVynRnSOyhGM5IfQp2amztocyt85LMcH4nFHszDhs0763QAQtFnR
         AI2KF8d3rMAWNfECxZjeLFjmj2KrJ5IYcmQqvTT70LpwGONwczjRd9Zg5jxDc5mC774M
         cwEQ==
X-Gm-Message-State: APuU4Z+hBchwHGh0KfdxaYY9UQe7d8wbEdjqpEE88KM0NM04PmjspkT+
	m0POU/+dUzreQvLNrsLB22FlZlGgH0rPY3kmfrKA4TS3M1rXGaHRPLczbJTGTdQjlt46Z4z+wlD
	H7WGlEGBFo4ycPdGpI9qRuK/G3HYcLR7B6MWAsljgJGvpAJuwpfeZIvwaKVo=
X-Gm-Gg: AZFdTZdlKq4AyPylnhxj+2PS1sXlwuYFTc+k34ucoPU7zCYA4e6VPBFmvewAyRpr/nE
	qyKWb9se/Yc5lmVtPCPDKGU3enq/xKFaP1fGn2JQphWqdT8JJTsqO3F6sT5bBkqqMYzM2ZbKBJD
	ZDcLPB3/b/6/wcK0kou+FsrwiP3Al5y5gx7c82i5mj5nalxV0XlgjqCqTZs00Ui3RccjkaR4TEb
	DIZYdyjMFD/S+RirvCdtHowo7uUJtmfm97RRShsLAGsmTRTMXmbY1j5ZL0zwpIi0O1II6R+GRVB
	42untcWz96K4QJXRWEuxdoM+5wrELIBLEY7Zcqm7UTNVC3oHKCbsVdb/Pmhp4wD+KPFXRz4J2ca
	FGq91GC04HIymJmHDLHbG7IVKajHC68WUqPxr483a1+RANkVMSPIM6pJXKncJTbQ=
X-Received: by 2002:ac8:5a54:0:b0:55a:5056:d3c1 with SMTP id d75a77b69052e-55e990ee94dmr42050421cf.13.1796984867431;
        Fri, 11 Dec 2026 02:27:47 -0800 (PST)
X-Received: by 2002:ac8:5a54:0:b0:55a:5056:d3c1 with SMTP id d75a77b69052e-55e990ee94dmr42049901cf.13.1796984866820;
        Fri, 11 Dec 2026 02:27:46 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm4852293f8f.28.2026.12.11.02.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:27:45 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:27:28 +0100
Subject: [PATCH net-next v15 4/5] net: xdp: add __xdp_return_buff() helper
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
Message-Id: <20261211-stmmac-rx-mb-v15-4-ab1c157583c7@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXxyVjeNwb14dv
 kmbP16K0nmtvgIi965Zo3FnqIjHW19sXXGAXazdgzP4Py3YHRj87gPF5gZWkBigWzt1qcoNKE45
 HIsfOqvavVna95kA+InkoLhVCE8ddiQ=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bd024 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=EPvaxb3vtNQ3FCvCQEgA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: DxHD583o-1fg2hsH3hIjF8mCEWU7Of0K
X-Proofpoint-ORIG-GUID: DxHD583o-1fg2hsH3hIjF8mCEWU7Of0K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX1zt6z3mPP3ke
 TdYFI3hp5mF7rHjZ8lRV6chmDnqcYqzgS+KAVhFPlYluMVDGnHXAZYO5+IaU5LrPjw40ZOmz6ml
 SUWbjSxlGQeX1qXOToD/DisvAfvmEA02K+ceynx8ckVZjRbWwa+0SBv4qrUjUwDTiHZbhMu0dzb
 +U+O6XPxl94rwwkudNpjeMTbR6bazP4Fk9ijN9CzAGI0Pnpbjz2Lyv1pOzjp4FeLuo28b6iEsGE
 bpe3GodIgPnERH5osw8ab1y81UjWdXcZQfqAkwyf1iNSy6XDunoFmRAd3aHUpqKLABXTNJ7q5Cj
 Ar2ahrUox87lVkYw6OTpvXbPbcPWc8XJskboyGxAjWqWtdrC00xKzDZ+p2cnmRUNRcD98UP+XTV
 V1beIvF2HZBOyAkscJkZRQcQnTC9rhGPNYDWCSXs27ISg/XfRqq7t+U79jMMFrIdlu72jajXEQA
 ZrcNAwrSmUgtG//ap8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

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

