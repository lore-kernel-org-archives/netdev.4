Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731494;
	b=1viDSwvGCrN3NMbF/55WIc3LTG9Ehkd6qV7muH8T/KEk7WshhuMAHPAZXg4zP7yUF+nS
	 Stq0CiA2WyJJGEs+JZkJKXsaHZ4ko5iVZb3VLB9tl63pYZWVfQ4drJmXddkDG/Yxr6wPN
	 /YS++BI3fJUPc2VR3QHegAR/EGkelIJoNu3wzpmg6dVsdOWnJtIp6Ylk0NUYZVkJFaltS
	 JwkWI5Wid5bNxrDPq4npHqeZX/xGcLiaBBiytOtNWwc/jz/uU3P06uPKlvQuRPUH++pP6
	 l26b5HevkTZp51coAUv99M0vrPMTb+kXBMBJJ0SZFDNz8Di+kjoZ7eGzUpEq25fA4hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DIYZKF0ow+2HY5XPI4moIv2mEQTcf/qMxP8xf5UfoqM=;
	b=LCja2RMZabKFdEbxxDyLIpj38t2L/RlrYdHAxaXJSv+147sgtc1LWO2gwR9lhEJUhM6N
	 CGvi8PSEus4h4Y4I44avzWcvwApH/U2kODYNVsOwIwp0zCy/3nnsu3+3PQonmIV82VMrE
	 WNcEOS6+ncox/Ta6MFET8noa/Pi5dYlXBkIyR5G00TNBXVKROK0db+g1tr3UbIv+EsXeu
	 QMAZ8GElG5fOoIk63vyRCPF0YMRnx3uWEiADPS3otHiKONn656qwXJfpKbBTagJZKAASd
	 8B22pWMMzKyFLpT2mQxydO72KeIYCaelKwGs5ibL4sg4M5qPG4qOFEtM28bXYvwuxbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgC7gomo;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5437B606A692
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 15:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5437B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgC7gomo
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso5265777f8f.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798731493; x=1799336293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DIYZKF0ow+2HY5XPI4moIv2mEQTcf/qMxP8xf5UfoqM=;
        b=FgC7gomoPqOmDjo9yPjohR5M9KluTaakH9QUH+tu/fDVuPsyoO/SBGv5vibcNh3ugU
         27T92Y7ECDYj2Z8pS4FoZnmtIUy7pvSPmYX58vUolAzBynV0hoZ+uK7kD+t88AAFvRRz
         Eka/yeYlNSWylNsW2E2fqfcCrRJCACbspjm8yj5pp5xPSFbFc1Nu0uNH/TIKXGBEdpK7
         w+3G5zgqKitoZLQ2yYuoh9rB/aYnRSnrNl4HP25XeMmAHclp+NNr3a7v7QZ8wJ3gpuHI
         LljBQGNET8AX5EQB+EPpwwX2a+5b2MQB6YMaA2y/q85O3ZndWL41gnSTUKzTk5zxWuN7
         2cOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798731493; x=1799336293;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DIYZKF0ow+2HY5XPI4moIv2mEQTcf/qMxP8xf5UfoqM=;
        b=mKLYcbD+su6XYlfkejsMxkQeYecAXZ4NlZFbfjbcvRXfO81/xuZOMwRbMTOj9EsflB
         yBaFl857rH/rwWLjta9H7RelJCs6XU/uHV0sfNyWfwLC4ryKCLG7ikc3VJ1Leb47edkp
         KP4yhQNoCCvpVkyP8j9UjJstwacV/xffWNo6A5cepkJYG6IxEcUL9nlkEZ9NNp13+IUL
         u12uG1PQNeKjqI/pc7qrur5kjMMMC3oxa6/Sj9/XsWramO+LKgTEvh1rvUhY8LPcsggj
         LJ591CBXr3zPdNojsmVp8ssCXKfmfwIQ0qxxChZ55BiRRBsi/ZsyRdBTC2SgpQjn97Ll
         o2Yg==
X-Forwarded-Encrypted: i=1; AL+hErFzk0tETVVPeHaYU6ANXe5OFyklNPmX+KeUZd/HgR6/atboavN3JRaeMF3VhWoG6JvEh0zupbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmLXGdaseRURkIa6Qs+oOMbifxo6JEyr+oAZnT8vy+yFZU/mcX
	NimSy8Ww4hNAWUIu2euTW/Najlavr/tMilk5yjIQZvWfrXN2JPeHc953
X-Gm-Gg: AZFdTZfPKyA57b08BR6dpDSkyvZWyM6KNFmBEYTebF1SYAPAoP5+5+mbw23Bj1/jBwj
	wNlJ9RyEKnVXjEvJlTwanAjkWgz/4OQXUpIvTBt+sXQLYjK5Ju4krb/Br+1bzFn3Wg/Yk/pwF7M
	a1Z/tmx3Q561nc2T1uDvV1Nn838KzpQXT8F0arX/V+Rq1y1BBa8hMhKzMKdHILaATmAtQ1fxyXG
	uT+mc+epJxlS6xaslUjljSAw1qVM5poJV/gLBSRZF7ilG6RpGixBGLNtubkjlv7rC8z5xWhKDPA
	URGISHx7UDJ2a7HIV15Ne0HHtZQn2uuAT+KHX5dsF7Sy0Yg3zoUIuiV/XncRFTOmmuOWSB/ZEpl
	X7qY9vb9HjubvKs8G/eaacVkNIbB2ScH3us+UJ3tCoVTLg5AS3tMI4Df4xYm5E9iHyQJ/0L2e9f
	1jd2Qca2du1mkLbCoBipxr/mvR6HJA666/H5U5KnMk5DnYKRbm8A+GGomeobLkyH7gD1cWAtAJD
	Bwaezm0KHlYLpNTYlVKw4c4QVyNsWmNdHl6XLPw2XwsIN1qP2Pk2b6CBZXZsxaa9qOozcwpKAI4
	933yIsHEvPtXgekEAFEkzFQYuu2EF7LEebZYjvWzqxjWn8GcDjb5SRVEsRPZRfk5Nq7f39PPrSZ
	zERwd5U5xaI3JknWK0SINHw==
X-Received: by 2002:a05:6000:1868:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4effbcba6f2mr47869928f8f.16.1798731492596;
        Thu, 31 Dec 2026 07:38:12 -0800 (PST)
Received: from fedora.router.cpe ([178.252.165.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm64134390f8f.26.2026.12.31.07.38.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:38:12 -0800 (PST)
From: Nima Shirzady <shirzady.1934@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Nima Shirzady <shirzady.1934@gmail.com>
Subject: [PATCH net] net: bridge: orphan a prefetched socket before forwarding
Date: Thu, 31 Dec 2026 19:07:34 +0330
Message-ID: <20261231153734.410780-1-shirzady.1934@gmail.com>
X-Mailer: git-send-email 2.98.0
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

bpf_sk_assign() can attach an RCU-borrowed listener to an skb at tc
ingress. Such a socket is held without a refcount and is only valid
within the RCU read-side section.

The bridge rx_handler runs after tc ingress, so an skb that carries
such a socket can enter the bridge. For a unicast forward, and for the
last port of a flood, __br_forward() forwards the original skb rather
than a clone; br_forward_finish() -> br_dev_queue_push_xmit() then calls
dev_queue_xmit(), which queues the original skb past the current RCU
section. The skb, and its sock_pfree() destructor, can then run after
the borrowed socket has been freed, i.e. a use-after-free.

setup_pre_routing() already orphans such an skb ("Must drop socket now
because of tproxy"), but only on the CONFIG_BRIDGE_NETFILTER path; the
native forward path does neither. skb_do_redirect() and act_mirred
orphan a prefetched skb for the same reason, see commit 47a06e426ed8
("net/sched: act_mirred: orphan a prefetched socket before redirect").
A clone never carries a socket (skb_clone() clears skb->sk), so only
the forwarded original needs orphaning. Orphaning earlier, before the
rx_handler, would break local delivery, which consumes the assigned
socket synchronously within the RCU section (br_pass_frame_up() ->
netif_receive_skb()); __br_forward() is the single point on the
forwarding arm that every non-cloned skb reaches.

Orphan a prefetched socket before forwarding, as the sibling paths do.

Verified with KASAN (generic): a cls_bpf filter on a bridge port
ingress assigns a listener to injected SYN frames via bpf_sk_assign()
with no action attached, so the frames continue into the bridge, which
floods the unknown-unicast destination to the second port with the
original skb. A plug root qdisc on that port buffers the forwarded skb
indefinitely. Closing the listener, waiting out the RCU grace period
and then releasing the plug frees the skb afterwards; without this
change KASAN reports slab-use-after-free in sock_pfree() from
skb_release_head_state(), with it there is no report.

I investigated this issue with the help of an AI assistant. Prompted to
sweep the forwarding paths that can carry a socket prefetched by
bpf_sk_assign() for ones the act_mirred fix did not cover, it identified
the native bridge forward path and drafted this change; the KASAN
reproducer described above was also written with its help. I reviewed
the analysis and the patch, and verified the fix on a KASAN kernel
myself.

Fixes: 7ae215d23c12 ("bpf: Don't refcount LISTEN sockets in sk_assign()")
Cc: stable@vger.kernel.org
Signed-off-by: Nima Shirzady <shirzady.1934@gmail.com>
---
 net/bridge/br_forward.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/bridge/br_forward.c b/net/bridge/br_forward.c
index 321e634955..e2d70637e3 100644
--- a/net/bridge/br_forward.c
+++ b/net/bridge/br_forward.c
@@ -14,6 +14,7 @@
 #include <linux/skbuff.h>
 #include <linux/if_vlan.h>
 #include <linux/netfilter_bridge.h>
+#include <net/sock.h>
 #include "br_private.h"
 
 struct br_fwd_dst {
@@ -110,6 +111,11 @@ static void __br_forward(const struct br_fwd_dst *fwd,
 			kfree_skb(skb);
 			return;
 		}
+		/* A socket assigned by bpf_sk_assign() at tc ingress may be
+		 * held without a reference, don't let it leave the RCU section.
+		 */
+		if (skb_sk_is_prefetched(skb))
+			skb_orphan(skb);
 		br_hook = NF_BR_FORWARD;
 		skb_forward_csum(skb);
 		net = dev_net(indev);
-- 
2.98.0

