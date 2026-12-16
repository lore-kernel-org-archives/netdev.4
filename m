Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464428;
	b=WzbD7pK/t6/cdRsGUCWoLO98bbHjGZsqfT4HdGbq9R8o72/XB49NJ/O075YWD1ICI71r
	 CiRbuVg2etRS+61+VU+ujkQzoDhqja2IFK+f4jtSumx5ytGwN8vFsK9UZPMGRfXmveSZp
	 LzFVD6X0i3rTbncAfojSy182PSaEnjspwq2yicdpg/mnvtVz5xAF2jmHeYkHJbjOReNLg
	 WyjdjzronlyxYxBmrRcGUauziisIHD+3Ff+o/tZBMweyKSd1Ry1UJyFuRda0vYcszWXQQ
	 l9e3egZZmKD2GKv4YORrpDXDS7Z7N2fS8xDla/Vcj6NSCTuGHSvO3zjtyz9754vnGnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RiXHNZrCbFJ/aoJtY1C2ZZRZ/Tk2W3+6hbi7gtdkPKQ=;
	b=Ov/SORhZ2DKuPoxAK1yY2asAtPO83H6U45QKO7+VnFZ2yFqcJ0YECDVq7chocOE33rff
	 +8HvWc93/HM36H/t8mYBDg9YYhAyPhCgUuTjDe00OeynzLdD2Brew9FILGSAXEednfByg
	 zg0JGWV8E/BqjrSN0TLutfRDmLXm43jhsGYYZ6t0Ppk7tK7IzKbNHios7h4pTMuSBwg6M
	 1ozl7xXtVB7/kTwIg0mpXsM0rc+KYZ7z6z/5CWGxhg7OPgDW2/MYp9HbuTFgrZx9dOKtk
	 O/Y8g/bxTzxdbOQbQbW48CJRALb1DcMnVF1KbPjmKazpbuEgy82bfvtfzkkjO/sw/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=NgZF5nTG;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B818606A32A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B818606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=NgZF5nTG
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso138392a12.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797464425; x=1798069225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RiXHNZrCbFJ/aoJtY1C2ZZRZ/Tk2W3+6hbi7gtdkPKQ=;
        b=NgZF5nTGdz1nedWTr0qqeXaJ33Tey5rs1plK75836KjwgUoZGSqskK5FYaQcWLmd3M
         Qzx7RPV77TpENxyIAp1WmcdJJWDZIkzGZYVdPjmmURyzt7UCNPBt1X7TDA98OmLjXhN5
         JTfpmBsvJ6H2T+VTEyFd2x6dJK16FY2tVKm8LbGkJIOyneh0TWhpF5YjVh0cBic4pLUu
         ab9aMGnvaFCglPcnOvoeroxHgjIrPdII7Eafzj3aNpxdh46DIVEf57YptWu/ltv9KXiq
         bYfjiJE7xCqA4BXs5BiDW3lH1B89ofXg8MDz2zZmEhhiIVkoJbVa2cg6IMT929+Xqzfw
         Qadw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464425; x=1798069225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RiXHNZrCbFJ/aoJtY1C2ZZRZ/Tk2W3+6hbi7gtdkPKQ=;
        b=tEX33hSjuX2pEnLo9H6GISyOJWOWSn07rRaDx1uQBgd/pBNK0ItXEAjd1byjBJBiJ6
         zduYlutat1t3P8w/3MyXYZoenAvilVVcdEsCCczWObj9RxoNWVuCqSrv+Bkqa/nq1RYz
         XL1xQhLTSWdGQB266aU9dvNyj8FyWGiYmV18doCXcTeruKX6Y2YASqnUVsCj93ikSkFw
         MQJK82qX86ScXnEClJb2b3y1Arcj/ejkmDzRp3nOULKTtVqXf/ogiDkRnKSiN5llSXal
         UfS30JV1znFt2oiPsJN8qu0CcLOOR8EShmWP0h2INJdGlcFlj30I3r+s2k+6Pv8PCkLr
         vM1w==
X-Gm-Message-State: AB4q+uHWVX2FAeU3PCJdukXUIl8aZwgQVl3E65RD9INd8mjxEjMYUeCM
	7wenFFkFS0LI0vXom8IcBsX8kHl0LoVmx+KyPheCSdJ3tSaqrz2C1dnMWtSgWgLRLuwBEBZNpLD
	c9M8O9xc=
X-Gm-Gg: AZFdTZd4yBhlNzrJeqoaAR8PUaQgqZRjH9eu0yjzOXzzUC8SUd8ZTX3Odo5/q4MDsky
	1o/lRZ7gT6BakR0h5Dhp9w0uxPAxj2kI4MsA35V5z72HAWgF107AN4oyHtqmrFzdz55jUrqj3OA
	knXugBMuqKm9+XNCPax3TvsUTx/Zis9ddcq/q7gJaubJMm4uxKdyDGOuwyaV/lYdSgzYLGIjTsK
	wtZZ1JKD5+b6s8gJ0HMWhJHieM6Sg+OXEBeC9UZFXAczBtfSloEj3V2uf05Y1e6exwTGlqseaQ3
	7pi2V6WpJ8Toj1kISPUYn7968/DrQuw8CUw+dDatR2aHCcJR6J1qMJwMGw9+QK8+hNMotjLybsy
	Ie2+K8+0/Pe1W0+mObAnsJoiQT9MgKx45N3a3u3LCH92pjDBgmFIJdxHXPs0EYw7rFcTwy5FJg3
	Y6iXkR9zfUVzJz7FhLryoDbq7xZ+FBktyoJ/jgtH/I+xTyY+caF6AynSNsuJ6I3//MTI4JbvugG
	5Q3eqvylTpj3p9fQr/6swWEbD2gonuEf2Ud/D9q0T9CHwhFYQMV54vQJmBR3FGZTafdktEf1i3h
	w2OtQ23uox2pJU1ZAodit+NjMOT9PEbxTGO/IvBXqrqMME1X7cqLpjAA4P+zPf0KPLEx
X-Received: by 2002:a05:6402:11ce:b0:6c3:ad9d:f3d4 with SMTP id 4fb4d7f45d1cf-6cb36247d0cmr55800a12.44.1797464425603;
        Wed, 16 Dec 2026 15:40:25 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2215923a12.20.2026.12.16.15.40.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 15:40:24 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	Slawomir Stepien <sst@poczta.fm>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	kernel-team@cloudflare.com,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [RFC PATCH net-next 3/4] veth: copy a kmalloced head only for XDP_TX and XDP_REDIRECT
Date: Wed, 16 Dec 2026 23:40:07 +0000
Message-ID: <40121d1897f2d213b3b88f650f30430bb243b107.1797463846.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1797463846.git.tianyi@cloudflare.com>
References: <cover.1797463846.git.tianyi@cloudflare.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Native XDP on veth copies every locally generated skb into the
page_pool before the program runs. veth_convert_skb_to_xdp_buff()
copies an skb when skb_head_is_locked() is true, and this is true for
every kmalloced head. The copy happens even when the skb already has
XDP_PACKET_HEADROOM of headroom and the program returns XDP_PASS or
XDP_DROP.

Only XDP_TX and XDP_REDIRECT need the head in a page. They send the
buffer as an xdp_frame after the skb is freed, so veth_xdp_get() takes
a page reference on the head (see commit 7c10131803e4 ("veth: Fix use
after free in XDP_REDIRECT")). XDP_PASS passes the skb up the stack
and XDP_DROP frees it. Generic XDP also runs programs on a kmalloced
head.

Copy a kmalloced head after the program instead, and only for XDP_TX and
XDP_REDIRECT. Before the program, copy only a cloned skb. The copy
starts from the xdp_buff, so it keeps the changes of the program,
including the metadata, and the headroom that the program left. If the
copy fails, veth drops the packet and counts it in rx_drops.

The copy must fit in one page, so that it stays linear for a program
without frags support. The program therefore gets XDP_PACKET_HEADROOM
of headroom and a frame of at most PAGE_SIZE, as after a page_pool
copy. A kmalloced head that does not fit in a page is still copied
before the program runs.

This also changes how GRO merges skbs after XDP_PASS. The copy used to
give each skb a page frag head, and skb_gro_receive() added that head
as a frag. Without the copy, skb_gro_receive() puts a kmalloced head on
the frag_list, as it does when no program is attached.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
 drivers/net/veth.c | 46 +++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 62dedac69d8c..742c8de4f537 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -783,13 +783,22 @@ static void veth_xdp_get(struct xdp_buff *xdp)
 static void veth_xdp_init_buff(struct xdp_buff *xdp,
 			       struct xdp_rxq_info *rxq, struct sk_buff *skb)
 {
+	u32 headroom = skb_headroom(skb);
 	u32 frame_sz;
 
 	/* SKB "head" area always have tailroom for skb_shared_info */
 	frame_sz = skb_end_pointer(skb) - skb->head;
 	frame_sz += SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
+	/* A kmalloced head gets the headroom and at most the size of a
+	 * page_pool copy, so that veth_xdp_copy_head() keeps it linear.
+	 */
+	if (!skb->head_frag) {
+		frame_sz = min_t(u32, frame_sz - headroom + XDP_PACKET_HEADROOM,
+				 PAGE_SIZE);
+		headroom = XDP_PACKET_HEADROOM;
+	}
 	xdp_init_buff(xdp, frame_sz, rxq);
-	xdp_prepare_buff(xdp, skb->head, skb_headroom(skb),
+	xdp_prepare_buff(xdp, skb->data - headroom, headroom,
 			 skb_headlen(skb), true);
 
 	if (skb_shinfo(skb)->nr_frags) {
@@ -806,9 +815,11 @@ static int veth_convert_skb_to_xdp_buff(struct veth_rq *rq,
 {
 	struct sk_buff *skb = *pskb;
 
-	if (skb_shared(skb) || skb_head_is_locked(skb) ||
+	if (skb_shared(skb) || skb_cloned(skb) ||
 	    skb_is_nonlinear(skb) ||
-	    skb_headroom(skb) < XDP_PACKET_HEADROOM) {
+	    skb_headroom(skb) < XDP_PACKET_HEADROOM ||
+	    (!skb->head_frag && skb_headlen(skb) >
+	     SKB_WITH_OVERHEAD(PAGE_SIZE - XDP_PACKET_HEADROOM))) {
 		if (skb_pp_cow_data(rq->page_pool, pskb, XDP_PACKET_HEADROOM))
 			goto drop;
 
@@ -826,6 +837,29 @@ static int veth_convert_skb_to_xdp_buff(struct veth_rq *rq,
 	return -ENOMEM;
 }
 
+/* An xdp_frame holds a page reference on the head, so copy a kmalloced
+ * head into the page_pool, with the changes made by the program.
+ */
+static int veth_xdp_copy_head(struct veth_rq *rq, struct xdp_buff *xdp,
+			      struct sk_buff **pskb)
+{
+	u32 headroom = xdp->data_meta - xdp->data_hard_start;
+	u32 metalen = xdp->data - xdp->data_meta;
+	struct sk_buff *skb = *pskb;
+
+	/* skb->data_len is 0, see veth_convert_skb_to_xdp_buff() */
+	skb->data = xdp->data_meta;
+	skb->len = xdp->data_end - xdp->data_meta;
+	skb_set_tail_pointer(skb, skb->len);
+	if (skb_pp_cow_data(rq->page_pool, pskb, headroom))
+		return -ENOMEM;
+
+	veth_xdp_init_buff(xdp, xdp->rxq, *pskb);
+	xdp->data += metalen;
+
+	return 0;
+}
+
 static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,
 					struct sk_buff *skb,
 					struct veth_xdp_tx_bq *bq,
@@ -857,6 +891,12 @@ static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,
 
 	act = bpf_prog_run_xdp(xdp_prog, xdp);
 
+	if ((act == XDP_TX || act == XDP_REDIRECT) && skb_head_is_locked(skb) &&
+	    veth_xdp_copy_head(rq, xdp, &skb)) {
+		trace_xdp_exception(rq->dev, xdp_prog, act);
+		goto drop;
+	}
+
 	switch (act) {
 	case XDP_PASS:
 		break;
-- 
2.56.0

