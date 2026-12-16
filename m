Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464423;
	b=05bMS8zGh+8TIZkT9fgJDpznel68zwouhsE/Si0yveKu7eazc8gjd8cjFOOpTjsmDiUK
	 rV3hpOTDP/fINaGpTz6KI6cAgKw+Hxyll+I1BYTkPSyqQtS6T97NkbbHiAVnPqjQwETQG
	 sb2VyDJnoQzoskonZfLsQJ9YI3/L3Y8G3VuWB66OwDQS7b1e4yNNeJc6j1QnXzwVWF3qy
	 nfBx/jnBQc5sR9zcWgNIiezG0CV27NimU67z26Y0rTkkzNNVnWP+1TrenRvvsHrBeLZjH
	 KQsSDFuqoKx/5jQ5iTt50Z31dWGxf0gOiZK02BMnbyRPH22zL5r5wbaGE0aRc6TGgFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3OfqaH4IrYyoXAyXqvNgdN69RyQzv6ucZ92p9P7euI4=;
	b=VIUJSFWDMSBEOR/AwaGQWSBnSkMQwE2N+QiZqOgMORNFl164QJndNWkYtNTmGiiQ0RdL
	 iXVhSFJFqQtBDWZZNV2vDtnFhazP+lrDT1/ncOA4y6N/VG/EO9/z9yH6tqyfsymyUe9JM
	 ZT9LcLDvuQnX9ekjVFLBlK+7WyJUu3uRZfimlLjj96jUg0rzRMC1dy6fQdzi9b8+iYel3
	 FvsWiibqZQJ2MjIr3ieLYWYksQRTts43Qmxl9fd15Bd4ZpdwSPZ2sDpvqnpbvxX8eA4RP
	 1xdasuKkkt4P6KFq5eYxWWjquC3XPuM9CZYSU7ygu/+lIwmD2mZ02Ene1pC10oTpsmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b="G+LQ58m/";
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D04606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D04606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=G+LQ58m/
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so171277a12.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797464421; x=1798069221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OfqaH4IrYyoXAyXqvNgdN69RyQzv6ucZ92p9P7euI4=;
        b=G+LQ58m/bpdbdCC65MS7bm58RRN+rtpI5h9vntmarB5ejCx62SrJOuDabCqkgDggke
         v1KJij3fcZCrGmKn9fDEwRWGW0WBhfyBNDNAAzqw5Dg3eVDmxH4A2gO0jL8rhDjyec9N
         zo6x8GGhNMlim6KZicpS+oMZywdxLbHiGSgqHPVOpKUkjJ7C07lJVtlNBoVJEmLZxoqT
         TvysylxNc/DFr7i73eAGBDibsesu8CtO83kJLgDe2FgQiOyNcoW0p93z0a21+5Sbh3ol
         q+A+ZfDsHVUmsrMOYk6hJOJ10ooJb7ER52DS1PZERBFL2A1nV2uQMFZQU7kYnyLkcsHI
         Ji7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464421; x=1798069221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3OfqaH4IrYyoXAyXqvNgdN69RyQzv6ucZ92p9P7euI4=;
        b=BxWZ+vBaQjjHL2GyBGAAHZFqoX2QZjOOZioD2jB0BBfNaDGundf8tj+pmLf2aVqhCA
         xjH/tSW2CfF3ps+hzIcCCHK1IRYy/njxX2Spxl4SP+LHZvdMj/a3yqKp3LMtZ5OPzbbn
         822qRAekXhAVt4Fiu3lPIQVoLOvIvpZO290YPjIQ2d2DjfQAP2LKdutbAsiBeUsiGaff
         mJei0EjP4Bk/XUeBRAM9pqrQQDOjwkMWMluaZPj4YzPnC5GigSg5EI1cZ8C/RnXb7tGq
         ful3XBVHFjxZZ9sy+8DY1iP24/T8mDX2o0l5EKhOK6OK8/exaT/MwgHL4hcEIs2VGpP3
         v5wA==
X-Gm-Message-State: AB4q+uGMAj1NEL+jb8T81ziPy4pExloKRwtfRCTpa1ofPDT5gWoTQC2C
	mfRffX8UVfLlxq8msZ+6ZVViE07/HfTKyHn7sL6MFBK5BQRSipq1CXBLk8b4XOAKIuyTQLte7d8
	BaN7+2a8=
X-Gm-Gg: AZFdTZd2UamlsQMvWOMgdc+diQT1sy6G2areomUEF3dr8vW78/pkNJPT8Zbm3gxgI7Y
	khdjZbUwehPjY3LgPqtMEbV4BQR1tT87mjdKNKUgua5OKDpc7zKOHBLmvbXt8AbHNg30qA93LmB
	uxCivV997WxTFuJRMgKB2PL1991nWobVh3nxthxEHfGGzHWnlvUc5+4wIN3b7oyFpC9z/emfzZg
	iQymxdv4v4m069BDbuSqkQrkpukjcxM5LEp7y4F7L/16VX5jSUVbnKgvGC2FIVDkOyB+uPwzRs/
	VpD97zhy7G22/5YWczSj/JhgyHOPYB1+GVO8BydofAXL9zGFKsJeLTIhDWw9U2upMgYkyxSvSk9
	798PtGAs4auykAjPI5A7GmHdmEoFWqXdWKpoYte1XrDvmd3OW40+M5fcteMWSVb0RGe7f3yCNwT
	UwK2hOWRv0WvYQ9dgJwWZ/dXEry71QgorQsnKTYtHeUX5qDYaspUDZ74vWqN7zpG5Q1Z07ZePe7
	CTamvne0p+cSGOqQ/DjRtB1zTqHBYgCL2yllL5hQxIE4DJgnT5YIwZ7Lqnm1UJJJ3hwCzK8gIyn
	rSV5SApJhL3xzSROb3NjU0GbriwNxlNi/3YUGw8UiXP2NAijUFpWy1MF4K99YPyoxDOuiZT+wn8
	wW8X2IBeJZLynZQ==
X-Received: by 2002:a05:6402:e05:b0:6b7:bffa:6f24 with SMTP id 4fb4d7f45d1cf-6cb2ed4518bmr80331a12.0.1797464421606;
        Wed, 16 Dec 2026 15:40:21 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm2215923a12.20.2026.12.16.15.40.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 15:40:20 -0800 (PST)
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
Subject: [RFC PATCH net-next 2/4] veth: move the xdp_buff setup out of veth_convert_skb_to_xdp_buff()
Date: Wed, 16 Dec 2026 23:40:06 +0000
Message-ID: <fe16e98705ec67357d78bc8ad1314b39fac5db23.1797463846.git.tianyi@cloudflare.com>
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

veth_convert_skb_to_xdp_buff() copies the skb if needed, then sets up
the xdp_buff from it. A following patch also needs the second step for
a copy made after the XDP program runs. Move it into a helper,
veth_xdp_init_buff().

No functional change.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
 drivers/net/veth.c | 35 +++++++++++++++++++++--------------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 601019ea1e82..62dedac69d8c 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -780,26 +780,15 @@ static void veth_xdp_get(struct xdp_buff *xdp)
 		netmem_inc_ref(skb_frag_netmem(&sinfo->frags[i]));
 }
 
-static int veth_convert_skb_to_xdp_buff(struct veth_rq *rq,
-					struct xdp_buff *xdp,
-					struct sk_buff **pskb)
+static void veth_xdp_init_buff(struct xdp_buff *xdp,
+			       struct xdp_rxq_info *rxq, struct sk_buff *skb)
 {
-	struct sk_buff *skb = *pskb;
 	u32 frame_sz;
 
-	if (skb_shared(skb) || skb_head_is_locked(skb) ||
-	    skb_is_nonlinear(skb) ||
-	    skb_headroom(skb) < XDP_PACKET_HEADROOM) {
-		if (skb_pp_cow_data(rq->page_pool, pskb, XDP_PACKET_HEADROOM))
-			goto drop;
-
-		skb = *pskb;
-	}
-
 	/* SKB "head" area always have tailroom for skb_shared_info */
 	frame_sz = skb_end_pointer(skb) - skb->head;
 	frame_sz += SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
-	xdp_init_buff(xdp, frame_sz, &rq->xdp_rxq);
+	xdp_init_buff(xdp, frame_sz, rxq);
 	xdp_prepare_buff(xdp, skb->head, skb_headroom(skb),
 			 skb_headlen(skb), true);
 
@@ -809,6 +798,24 @@ static int veth_convert_skb_to_xdp_buff(struct veth_rq *rq,
 	} else {
 		xdp_buff_clear_frags_flag(xdp);
 	}
+}
+
+static int veth_convert_skb_to_xdp_buff(struct veth_rq *rq,
+					struct xdp_buff *xdp,
+					struct sk_buff **pskb)
+{
+	struct sk_buff *skb = *pskb;
+
+	if (skb_shared(skb) || skb_head_is_locked(skb) ||
+	    skb_is_nonlinear(skb) ||
+	    skb_headroom(skb) < XDP_PACKET_HEADROOM) {
+		if (skb_pp_cow_data(rq->page_pool, pskb, XDP_PACKET_HEADROOM))
+			goto drop;
+
+		skb = *pskb;
+	}
+
+	veth_xdp_init_buff(xdp, &rq->xdp_rxq, skb);
 	*pskb = skb;
 
 	return 0;
-- 
2.56.0

