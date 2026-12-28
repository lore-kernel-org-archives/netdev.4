Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497737;
	b=K9WUDEEBB9vdw2q7ed73JOqzDfagwPFhXFhaRi0NHvAtZHbmefN7+zlYlgJton0Sa7SK
	 d/E5o99zKwaQoby4SfkKPX95jYfH9ojSgHssoo8UC+ZeTDwdU6MjbHtqMmc3dwVOtSajB
	 Iib2jJww0TwSB+dU5m+WaOeMZs6Ath5UQ8kf83OrXlRfvI6LeloQ1gBYqxrg9ZdU/YrWv
	 IgMPyfpkZOjvH5a5j/i4OC+GIeB+mSdCUhxRv1hSw1mbFPbXB7Ue08TIbGneOG8+sPRze
	 E+fLjWBx3XPxkRk4f5mPQ5D1mGR8riYmab7cMcp0l+logNsGWmSkD/cbmB846iqHmTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497737;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=9a7bsNL6AEEZYBzvPGjDHyT0w9LAfWT3OA+iNErLwqI=;
	b=wlxCVLrxuWDhbU7wOMkC2hkoUtUVumGqH6JcvsW6uFG93xXVy8ciRl2ALTER/pDC0YYy
	 XujAXOPZy0k6D/Lasy/r55wNCi9Pkmn4w8MbODiGnSVdEOMWtUzNTtAkrFBrMicYgK8Pd
	 j1dCf+m/L3wV3lmyciKqcl1v38AVYLEedP86De4dpS0XWzTPJXBXOD5T4wAM60aWzrTRq
	 3pbJI9gx4cqTbr6SPmcBkTZOlyrfCWU4foDqpcqeGXyp/K2swnkhfhYXaOUoVX+Rg3nB0
	 Wc+YvX0Ft+GSaTMUoMEJMuQwHqNDL5Ld0nwWYdeo+vkNIFTGhqnAihOwo2mfwkTXEDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=UzYPim+y;
	arc=none smtp.remote-ip=136.175.108.153
Received: from mail-108-mta153.mxroute.com (mail-108-mta153.mxroute.com [136.175.108.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF313606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 22:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF313606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=UzYPim+y
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta153.mxroute.com (ZoneMTA) with ESMTPSA id 1a2bed17838000b42b.01e
 for <netdev@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:42:08 +0000
X-Zone-Loop: 5a80a6851f1a202885729c29499ba61f3fd71e713ac8
Received: by filter007.mxroute.com (Postfix) id 4jyrtl6WBbzWZhk;
	Mon, 28 Dec 2026 22:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=9a7bsNL6AEEZYBzvPGjDHyT0w9LAfWT3OA+iNErLwqI=; b=UzYPim
	+ytbKkbWNZEu6eKMntzW1Xdkaa1VdLMTvionIppismuCKMa7vVoB1s7nFHywvoPZdE1C1tAM+6P6I
	yjPsskgZeU41xw68qP1vZRZT1XDzuWsv/HLUKcnuekmFI4+kw6rUVS3D624Rdl1w2MfgfupAqEBKF
	8HMQUv9AhXBQsWZhMb3RqwnKiyK6G9S4QTp49tPcWKhbE4lZmuBrR2osP48K7i+k6x5EC32MvQivs
	9/6kyp46bPMFScfFNEOZ2nKjVFZkwar/mktW1BCCdr4jhUAwG3TS8tTIQn2oAq1Q9d4g510kGi1rq
	d6enr3LIa2Sa3gqbTFgMOawQ0VRQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiJPo-00000005vJJ-09dU;
	Mon, 28 Dec 2026 23:42:04 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH net 3/4] veth: turn off the peer's checksum offload while XDP is attached
Date: Mon, 28 Dec 2026 23:41:06 +0100
Message-ID: <20261228224107.3297441-4-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224107.3297441-1-valentin@devling.xyz>
References: <20261228224107.3297441-1-valentin@devling.xyz>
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
X-Authenticated-Id: valentin@devling.xyz

XDP_TX and XDP_REDIRECT turn a CHECKSUM_PARTIAL skb into an xdp_frame,
which has no checksum state. The receiver drops it for its incomplete
checksum. With XDP_PASS, after the program removed the outer header, the
stack could accept a wrong inner checksum.

Turn the peer's checksum offload off while a program is attached, like
GSO. TCP with XDP_PASS gets slower: sendfile() by about 40% in a KVM
guest. Completing the checksum in veth, which must come before the program
moves the headers, would cost sendfile() less but send() more.

A program that changes a packet now has to update the checksum, as on a
NIC. Two cases get worse. On a second veth, after GRO, a program that
replaces the outer header by one of the same length hides a wrong inner
checksum. A tc program at the peer's egress that removes only the IP and
UDP headers can damage the packet, as on any device without checksum
offload.

Before v6.12 this also needs commit 10154dbded6d ("udp: Allow GSO
transmit from devices with no checksum offload") and commit d96016a764f6
("udp: Compute L4 checksum as usual when not segmenting the skb").

This patch was written and tested with the help of an AI coding
assistant; I reviewed it.

Fixes: 948d4f214fde ("veth: Add driver XDP")
Fixes: d1396004dd86 ("veth: Add XDP TX and REDIRECT")
Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 drivers/net/veth.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 9dcc723b07..ae2f79c550 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -37,6 +37,10 @@
 #define VETH_RING_SIZE		256
 #define VETH_XDP_HEADROOM	(XDP_PACKET_HEADROOM + NET_IP_ALIGN)
 
+/* Off while the peer runs XDP: xdp_frames have no GSO or checksum state */
+#define VETH_FEATURES_NO_XDP	(NETIF_F_GSO_SOFTWARE | NETIF_F_HW_CSUM | \
+				 NETIF_F_SCTP_CRC)
+
 #define VETH_XDP_TX_BULK_SIZE	16
 #define VETH_XDP_BATCH		16
 
@@ -1545,7 +1549,7 @@ static netdev_features_t veth_fix_features(struct net_device *dev,
 		struct veth_priv *peer_priv = netdev_priv(peer);
 
 		if (peer_priv->_xdp_prog)
-			features &= ~NETIF_F_GSO_SOFTWARE;
+			features &= ~VETH_FEATURES_NO_XDP;
 	}
 
 	return features;
@@ -1650,7 +1654,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 		}
 
 		if (!old_prog)
-			peer->hw_features &= ~NETIF_F_GSO_SOFTWARE;
+			peer->hw_features &= ~VETH_FEATURES_NO_XDP;
 		peer->max_mtu = max_mtu;
 
 		xdp_features_set_redirect_target(peer, true);
@@ -1665,7 +1669,7 @@ static int veth_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 				veth_disable_xdp(dev);
 
 			if (peer) {
-				peer->hw_features |= NETIF_F_GSO_SOFTWARE;
+				peer->hw_features |= VETH_FEATURES_NO_XDP;
 				peer->max_mtu = ETH_MAX_MTU;
 			}
 		}
-- 
2.53.0

