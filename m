Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797044677;
	b=1+4ONuNTzgySPC9CN0Bl6losD/+lbG9sk/0vDuDWKJdSqThYIejyOi3XgHdKkREKUTLw
	 yJ3zN4kH4k/JQZxLHObrRet2WOcjxr8K5haW0rbjwGtKGNm4TGCkOTcMzPmlEmcuGCFB1
	 BqDsObtexwzPYUuDhaYyvHbBIfCHRgz0ffl9O15a4+fDHypjJ+D5+UYQ3gk8ri5WU7CBa
	 XaM8EuKdQO4YX+ak5bYPaYg7PBdzjLgKN9Q5LCxnAJ1Usb7hxx0IXBCxoOvh6RcBf/p0A
	 AH6YGnBEHuQDHcLXPaVxkxAbgI05SNh0pD6Vs5CB1zTY2/2borcL9CQ8qUnOAYYDv4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044677;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Fy2OizypT6xRhiPfeVy41r6VhSX7ZAAFsoMi9REJH5I=;
	b=is/23o7l3UEj74TTUGLwXP9VNKNBVYYY+04XqupjOpwfzdvbSI3uTbp0XYuoAkJM5+Cx
	 nA8GHiwtLTKwVt5el7kbZ/85yGsl4IjL+rgscUx4o+5h4upA2ojAMK2jKEhXtKcfiLD9Q
	 w/czff/FNq/7iUUoQ7jDYZlDoTS4d2/xNxUWijWAIsaq8An6Anu6/+LtAVskbMEJ1/oZW
	 BQ7phMV38+g+wzx428W0WUV0S9DtelBxOSbPdg44TCn6lmsAc/M0aH60pEtPEPMcAfMGL
	 mfbIhGUM3ikB6TNUh65qOrjQfI1VvYUi4P5d/69vOKDmSIuDVP8N0JWQC4gu3zOq+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=OV4bR93F;
	arc=none smtp.remote-ip=117.135.210.8
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A37606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 03:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=OV4bR93F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Fy
	2OizypT6xRhiPfeVy41r6VhSX7ZAAFsoMi9REJH5I=; b=OV4bR93F9YDebLrv8S
	qA92Y1/SM0RMtHtIsx8SMabZM85QdfcBqNdXatoaYOkFrZH0d723Gk4kZLGNir0d
	Xk/909QnEL01uZlli/0T3Vh/9aJxNvVVkxSp5usDOTB9U7kkBatmKew97wq5ZlAd
	RlA5y9Tgp/A7rmMePIo5ns3mM=
Received: from pbo.. (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCkvCgAXH_l+uRxrvnOsFA--.1137S2;
	Sat, 12 Dec 2026 11:03:27 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Luka Gejak <luka.gejak@linux.dev>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Xin Xie <xiexinet@gmail.com>,
	Felix Maurer <fmaurer@redhat.com>,
	Murali Karicheri <m-karicheri2@ti.com>,
	netdev@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net] hsr: unshare skb linear head before modifying path_id in hsr_create_tagged_frame()
Date: Sat, 12 Dec 2026 11:03:24 +0800
Message-Id: <20261212030324.892292-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:QCkvCgAXH_l+uRxrvnOsFA--.1137S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFy5Ar1fAw1rCF1UAr43Jrb_yoW8ZF45pa
	1rKF1kAF4kJw1rCrZxZw48uF98tFn7G3W5KrZrA3yFyF13JFW0yFyfG3W5ZF48CrW7Xrya
	qF1Fvr48tan5WFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEAR63UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlh9v9mscuX-5VAAA3M

When forwarding an already HSR-tagged frame (frame->skb_hsr),
hsr_create_tagged_frame() should update path_id on a private writable
header copy rather than mutating the shared linear buffer of
frame->skb_hsr in place.

Currently, hsr_create_tagged_frame() calls hsr_set_path_id() directly on
frame->skb_hsr before calling skb_clone(). Because frame->skb_hsr shares
its skb->head buffer with clones already queued to AF_PACKET taps (or
forwarded to another port), mutating path_id in place overwrites the HSR
tag header seen by sibling clones.

Clone frame->skb_hsr first and call skb_cow_head(skb, 0) before updating
path_id via hsr_set_path_id().

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU on mainline v7.4-rc6.

Fixes: 451d8123f897 ("net: prp: add packet handling support")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 net/hsr/hsr_forward.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
index 44f6d9c83180..7e5a0fa68576 100644
--- a/net/hsr/hsr_forward.c
+++ b/net/hsr/hsr_forward.c
@@ -336,12 +336,19 @@ struct sk_buff *hsr_create_tagged_frame(struct hsr_frame_info *frame,
 	int movelen;
 
 	if (frame->skb_hsr) {
-		struct hsr_ethhdr *hsr_ethhdr =
-			(struct hsr_ethhdr *)skb_mac_header(frame->skb_hsr);
+		struct hsr_ethhdr *hsr_ethhdr;
 
+		skb = skb_clone(frame->skb_hsr, GFP_ATOMIC);
+		if (!skb)
+			return NULL;
+		if (skb_cow_head(skb, 0)) {
+			kfree_skb(skb);
+			return NULL;
+		}
+		hsr_ethhdr = (struct hsr_ethhdr *)skb_mac_header(skb);
 		/* set the lane id properly */
 		hsr_set_path_id(frame, hsr_ethhdr, port);
-		return skb_clone(frame->skb_hsr, GFP_ATOMIC);
+		return skb;
 	} else if (port->dev->features & NETIF_F_HW_HSR_TAG_INS) {
 		return skb_clone(frame->skb_std, GFP_ATOMIC);
 	}
-- 
2.43.0

