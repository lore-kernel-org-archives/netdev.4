Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064373;
	b=FrGS+yGPGjs9kf7ga4ICshNfsXAFFGPkknALOBthl1N+T69XASKEFUa+ICnTvVI6q5wt
	 adQH9v5i8OPQd5Nk5zuAEy/32DyWkLR2EIga+JiJjaclwmQpPsEV/0tiVnNZV3t/NG+O4
	 uumHx5+6OIqa7mSpYpeeix2FkGHGurZxPg+ZNTH/zj0zZpmKFgBhPIZp2Q0bwCI81MhL+
	 /QIBqS4nlRbfdcNex6iZNNsaZnBThhlcvCimJ/8wVfoUYCBveLmW7M28AFtKFxrGUmlDk
	 fGTT5ku6SATj3urNaijPJ6+Ic6w2rQZz5AF1nMOYEp6Le+yWI8BAl+Bx9E8DVzG3VVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064373;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=mtP1YsgNOBlq3X2cI2UkOifiAwArtqybMaL1AmkDhUk=;
	b=l9VanNDSJ8F+/QpB8ryIPwCEJPulx4g13KiSCJuenYsvuka1wP8WOH5I83+C/c++bnvk
	 pEzEIVcE1YHykfllkIPSo7YMOUnICAK1KjTt39pzeOu7d4/iSF9QWLuhkioIzSt6Bdz/Q
	 PcxUMOKxJIuuqojEQKSRtOA+GQRS2RrcyntqUHJhXI3IRdQM3Am1PAB1AoLS6DuQ3Zbsa
	 HBnBN6t882E9c1XxnhyiTNPaDwJN0bBopyvd8W//0NLK/vNmHNB+xUQf8Ei/W5+FMzPXH
	 5R6sHEEQ6+4dGoYNLT2oFOXGhYDZdKsvsar5CEYNesTzqMwSMfoyJsG8/UUt3ta44XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=V89WEDj2;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85903606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85903606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=V89WEDj2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=mt
	P1YsgNOBlq3X2cI2UkOifiAwArtqybMaL1AmkDhUk=; b=V89WEDj2TN1hKQWJ7Y
	faYME69vgW9idPU+mkPxMNWT4oS7CrEZUkSPYhqYIgX7eelUeRmaRf234Tbc3DQR
	Gqy93Yjo5xL9x8T/I6AkeH+MppcaweDhOOAZJl1jiIJ0BlesyPKP1Pf/wzkYVtMi
	qKiSJsCaK+kCAJ4WdFQLGMmqA=
Received: from pbo.. (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSkvCgAH1ueLBh1rsxKLEQ--.37845S2;
	Sat, 12 Dec 2026 16:32:12 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: David Ahern <dsahern@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net] vrf: unshare skb head before pushing Ethernet header in vrf_finish_direct()
Date: Sat, 12 Dec 2026 16:32:08 +0800
Message-Id: <20261212083208.1279467-1-pointerliu@126.com>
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
X-CM-TRANSID:PSkvCgAH1ueLBh1rsxKLEQ--.37845S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw4UGFy8Cr18Gw18Xw47Jwb_yoW8AF1kpa
	17GFyDZrykJF4UW3y8Gas7Zayru398G343uw17Z34F93WY9F10ga4fCryUZF1jkFWkX3W2
	vr4UZry7CFWYgFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziWrW7UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlwzGTmsdBow5UQAA3H

When packet taps are attached to a VRF device, vrf_finish_direct()
should ensure the linear skb head is private and has at least ETH_HLEN
bytes of writable headroom before pushing a synthetic Ethernet header
for dev_queue_xmit_nit().

Currently, vrf_finish_direct() checks only skb_headroom(skb) >= ETH_HLEN
before calling skb_push(skb, ETH_HLEN) and writing the 14-byte Ethernet
header in place. If the skb was cloned prior to vrf_finish_direct() (for
example by a netfilter or BPF egress hook), writing into the headroom
corrupts the shared linear buffer of sibling clones, and valid packets
with less than ETH_HLEN headroom are silently omitted from VRF packet
captures.

Replace the skb_headroom() check with !skb_cow_head(skb, ETH_HLEN) so
shared or tight heads are unshared before building the Ethernet header.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU on mainline v7.4-rc6.

Fixes: dcdd43c41e60 ("net: vrf: performance improvements for IPv4")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 drivers/net/vrf.c |  2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
index 79d433f49f80..cd0bb2618546 100644
--- a/drivers/net/vrf.c
+++ b/drivers/net/vrf.c
@@ -579,7 +579,7 @@ static void vrf_finish_direct(struct sk_buff *skb)
 	struct net_device *vrf_dev = skb->dev;
 
 	if (!list_empty(&vrf_dev->ptype_all) &&
-	    likely(skb_headroom(skb) >= ETH_HLEN)) {
+	    likely(!skb_cow_head(skb, ETH_HLEN))) {
 		struct ethhdr *eth = skb_push(skb, ETH_HLEN);
 
 		ether_addr_copy(eth->h_source, vrf_dev->dev_addr);
-- 
2.43.0

