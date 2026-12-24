Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072567;
	b=U8HEpj7Aka02F3s3IWoCFBUfybirIgR9KCAaoAxN/y4f4ivbVlMG6zkEpUYS5Bk+EDRn
	 1jkCg7AzEEtIgWX1pnClHRFnrA7TpGswt04VTB/oWa54Uaj9kgqNsQBSmQeNfRvQR0vCe
	 xdaPuHz7mQeJabGat5L2NR+oOaKPd25iggMDdZo8wtFEv1BzDa5nyS2El6Qs6ml30aMHz
	 NlKd/yCTfbasPBR+OHArLJH8PwRzuhwH+agceMl6F9ziYIsnvrwoL22UM5hOUbJ26Q5Gi
	 vAGvzZ6nUi/X0L4/cH6S2Cq3qun4iWyTpybMLxB6lH66Ji+ghwkyWLZvpDLRjx0UZHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DkqZbQP6LkiY4mXp4/23Ez0GJs16OnjwkWDfzinlzSw=;
	b=2fetEYxp2mP+mwc9vSi2YsJMrhNZFWeGFcsPO+zqy94EPQkIYM7We3LXewg5bEbxti4e
	 cBmPGt94Js6GJMu/IDJgLCB5a4LgPjN/SK64PY+0dQ00UsyDRttN4O9FGFZjWWz148Ufj
	 wCrNCixC+IQF1Uga1s6cHO4MR812AV1rbkXK+p+7j3yPPTf48UH68dGHWaKR+A8K0YEIj
	 bRGfPb98z2dJZ7b/Kfq3fzH6JpHIAY41b9eOweiXYUIGpf+Sm/CUdn5cNrq5MgNl84etV
	 yeuakZYPxP8Liy0353+Dd72MrPe/Bxu98iQxX7g1V7xBudUgsTFKqkMklSQtiCXi+mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Ant3S8h2;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4161606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 00:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4161606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Ant3S8h2
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so2822814eec.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 16:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798072566; x=1798677366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DkqZbQP6LkiY4mXp4/23Ez0GJs16OnjwkWDfzinlzSw=;
        b=Ant3S8h2aIGuHUMJGMRVFjxcBSnzM/pk1hOdl1OEhhl+l9jB7kJrQMeSwEPQSiQN7b
         1NnCJkpPGq0RymO5Yb5zR5B8A0d3CTGRwAVbUolMksnqWmLFx+RHnDYqo3CE1bgA9IWs
         9vscwe6NepXFjZ2+Li5XwPEji+qAdL251ryxLFR69UE/VmGTllwMdoVP66WMnSZd5S1p
         CYn5PM/80EfVbNKT/hhUHBBn0rqujtiSupI95XX+FNs/g4kZJwpFp1KsEF2MC/TC9lBS
         3u0wl0pj7K2hCSpRuML4Gk0yjr60bH9UZ2HIE5Ut4XR1K0Ex2S+wqgDduJg5L/Y7AfQO
         qrgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072566; x=1798677366;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkqZbQP6LkiY4mXp4/23Ez0GJs16OnjwkWDfzinlzSw=;
        b=jmHTQGKUkHOIHdJFvNB8mKE6OA6dfqng8iEdC/ghMujSmTqiCbfGlXeM1WKkHHQ61i
         VTOC295d6T1sUCron5dEPAJAeSiIb0r5XYaXmwCCPsunXAtOOQnT6aSAN0aGbUQaPbL2
         zGQ133GaG0KybYpDSWtIzECzSqtpNpMjN0v9+EYrodGGquNImHP2+X7ddXIGaczly4DG
         4vDzEG1VBlv0ntcrW2QqIROKBIADQXAT30Yi7VLeT1henpOz0MkzRZPCmZTUvAVErhmX
         h2E97Aiymz9dpZm3DrMjty5gmBN37Mpi0Otse9xAnIvzB6w8ah71MoT7zrP3YVYKPNH8
         M6Ew==
X-Gm-Message-State: AB4q+uFLTz5LXRszEiP/4erWqG893HLNx2NU+u4eh+7MUCCB5UV0Mqam
	goFt2hyb4BvJaWZe2q4C0kNspoFhyyv2bTm729NgV562II7oyvQVTJEzT3vq9vJo8A==
X-Gm-Gg: AZFdTZeWx5ljEDabRrsZZIf/R1I62q16arWDbj28wK5cjCOkSk3eKTHTShuhXIqrOZ8
	BFq8nOXa7IIXfxMfcWkGBEXrVTFKA2ji8d4E8weia6+eT+PxaVpKZ4pLQUMLxNlKd2dEw9b1hnn
	L1sivNnrqjdcnxLZuE9yogXrdrdLhNwmebD8pBZpot8t8JAkuu52Nqt02+U9wu+yDizKQCTRvtM
	TD486M2Z6E8NN3xdIERcj8Iekt/TpTE0UENQSkNTcW3isgrG9HdKvAPppREDcWYYYQefnug5CWk
	a+7iCo6M8YHbjwREX71JUh+7XIcQfWP693OL3rE7cIOkFqgPzaRYGLwv/Yw9R66MADNgET0gk58
	fo2zd7ELUNTMYg4Ly68XR5YtZ0eHJoA1VFgolNRnZeIArAqU0FdGMZN51cE+dEtRIkNnuzm2Vow
	txp7LkO5QpWr/ellD0QVgTVsSK8c9G0txFWJdru0owdTT5LBPq5sqm4Vq6JhIpyGiirU1LsJRLk
	pIpwC1NkPRVOjfyT7EWFT1W8Ni9e/+YeVCkkXNHGFB1b32boNuEoJ2i2IA2ZuVBcEiJgQ2U0Dyh
	aeViG1RVQwuSVHLG0l67zn97PLjy0muxWEgvgnppyy0/cQ4ikAZwj8rwhs/AGG0zExh1lFiw7De
	A3RBJBynaEYY=
X-Received: by 2002:a05:7301:9c81:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-38b27970086mr9436319eec.30.1798072565829;
        Wed, 23 Dec 2026 16:36:05 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm46063383eec.10.2026.12.23.16.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:36:05 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	co+13e83f91cbf498cb@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: do not parse a link layer header that is not in the skb
Date: Wed, 23 Dec 2026 17:35:54 -0700
Message-ID: <20261224003554.3267917-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

dev_parse_header() calls header_ops->parse() without checking that a MAC
header is present.  eth_header_parse(), installed on every ether_setup()
device, copies six bytes from offset 6 of skb_mac_header(skb)
unconditionally, so on an skb with an empty MAC header it reads past the
frame into the neighbouring slab bytes.  packet_rcv() and tpacket_rcv()
put that in sockaddr_ll.sll_addr and packet_recvmsg() copies it to
userspace.

Callers used to be safe because dev->hard_header_len bytes sit in front
of skb->data, but that is only checked when a header enters the stack,
not where ->parse() reads it.  tc act_mirred pulls the MAC header off
when it redirects to a device that expects the network header, and
__dev_queue_xmit() on the target then does skb_reset_mac_header(),
leaving a tap with skb_mac_header_len(skb) == 0.

Only call ->parse() when the MAC header spans dev->hard_header_len;
callers already treat a 0 return as "no address".  hard_header_len is the
bound rather than min_header_len because ->parse() reads fixed offsets
sized for the whole header: ipgre leaves min_header_len at 0 but
ipgre_header_parse() reads offset 12..15.

A reproducer taps a gretap device fed by two mirred hops and reads
sockaddr_ll.sll_addr back out of recvfrom(2).  With a 96-byte frame
carrying frame[i] = i the disclosed bytes name their own offset, which
pins the read to skb_mac_header(skb) + 6 with mac_header == skb->data:

  step 1: geometry check with a 96-byte frame (frame[i]=i)
      g16 : sll_halen=6 sll_addr= 14 15 16 17 18 19
      g15 : sll_halen=6 sll_addr= 14 15 16 17 18 19

On a 16-byte frame the same six bytes land past the end of the frame, in
the slab object holding the skb head.  Freeing sprayed 700-byte AF_UNIX
skb heads into that slot returns their contents, including a struct page
pointer:

      round  38: sll_addr= ff ff c0 5b 45 00
                 == struct page * 0xffffea0000455bc0, a vmemmap address
                    for a page the reproducer owns

With the patch sll_halen is 0 and sll_addr stays zero on every device.

Cc: stable@vger.kernel.org
Fixes: 70cf3dc73132 ("net/sched: act_mirred: Pull mac prior redir to non mac_header_xmit device")
Reported-by: co+13e83f91cbf498cb@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
A PoC triggers the leak on a stock latest upstream kernel.

The missing check is much older, but before 70cf3dc73132 act_mirred only
pulled the MAC header when m_mac_header_xmit was set, so a redirect to an
ARPHRD_TUNNEL device could not empty it.  That is why Fixes: names the
mirred commit and not 1da177e4c3f4.  Happy to switch if you disagree.

 include/linux/netdevice.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e7a91d3febc0..4c4e36d86d0f 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3585,6 +3585,10 @@ static inline int dev_parse_header(const struct sk_buff *skb,
 
 	if (!dev->header_ops || !dev->header_ops->parse)
 		return 0;
+
+	if (skb_mac_header_len(skb) < dev->hard_header_len)
+		return 0;
+
 	return dev->header_ops->parse(skb, dev, haddr);
 }
 
-- 
2.43.0

