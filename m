Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362334;
	b=XjsVsvuJsOCcZ28cWucvCMzmxujy+f3jzVZ+Ljp7nodSCMJe7EwDQ/4Gqb34kPSTqDwR
	 V7ij6Zw1xLEJ0dY7Myl0sFAmDmGu3U7bPNkNS5yI7ESU93mXhu3sk5WyEss0iuOxYIcva
	 O4SNNoWXLSHFFm/LfklZj/o1KifUrkwrtcPi/lh3KiRvPdtV9hX5xsMR5zYcp7IBJD/Jk
	 E9MZ/eRd46WZ8YHOvXIDI+QA0yEIiPon47cxH4rSZKtAWtxNrc9ObiJ6zq9uQPNLi7xKw
	 2bkZBZcupEYsbbG62YdHY4MleZEidGby9RxVO202xeUNWv8w4iEVpJ09eAA9eUQ1qUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0ORb1rER5+GJahbko5mw60+v0DGd2fXWOq/7jR0cibE=;
	b=nOJS45RtxiLOSl5tQi39mcvFSVR45dTWC4/1sBTH0wwdulKJCLqJDfiILUEMM+PvVD0o
	 ctMfU2SAq66+vu0ehlMOtRexGp8F63j9uSfXmdNvRqq2AFkvNsRDGZ0oRG7gNkebROhvf
	 kxYGWJaKmDxtqr4ehI9ZCe0v3r9WDLMph8e3U16u1mGC6xEyO4VxX4RgPc4bWqdVG6gha
	 qQXpwP+vvcxMYs8YLFsIXhJeda/Kr9KQNBGlxz2tS2jiSZgqpG3BDbdSRxhDHTN4gJpdZ
	 6NLsmsB1zEBjLFKEbGvdNNnVr7WdWMx5Rpuh5xGM7JRow/OzcXA9stQ/T2RHbAbOjYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVNIk5UK;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16201606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 05:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16201606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVNIk5UK
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1560442c88.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 21:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362333; x=1796967133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ORb1rER5+GJahbko5mw60+v0DGd2fXWOq/7jR0cibE=;
        b=kVNIk5UKTCvGUDId+7PEMfJqzIdDkcpF7i6og+0S7Wo8W1ueQ8y65pp9TRSnysQ2oA
         YPZ5sGj89/br3xUai7PUbwuRTmf4n6hXO1VuVR5eY1XaGdw/mherwbcpo3R0Oy9xV9xi
         kJqYiIfJQwlzrbx4Fksr0O0Ysz7Wfhm5rqCFVIs09GOwiC+DgTKfBcQq7a8fLZfqJhIV
         E+DTMW6aL1mGEkIIRP9rqQWqOq09n0Gui+qKvZJ4sRxSGejf2iZjdduxmrR1zSYk/Uy+
         C0uQnAgVB10BiUne2absMWtIpW2QPZHImktfDpA0eVASvr+3aFT+vxhYHtpO/yb8wRZE
         iUlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362333; x=1796967133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ORb1rER5+GJahbko5mw60+v0DGd2fXWOq/7jR0cibE=;
        b=kRmkHBwp36aIRvOjjVohHHN0CLmWA5vEiCD9VQs4Yq2ev0K8Oz+L6/bWLWyLDn0ov/
         pVGe4PimGXlSB8sVLi7eHvkPc/8sNswGKeLC4bql6aglw92TONOD3rFrro7KqqDzCkcf
         FEh26JPrFl1KDX6pI4JA00bn8UTobqTjPKJ0g3AVcTOghODbT1X4iVBQg6ZMsy8x5ElM
         n12N3suJL/pdsOY1FdWiCHn6Tr8Cxv6etxzRwjOotqOlBIaE46wUhngXb+1qiRUJCt00
         oNSxKkBjM6WrmNEpNSdlDwO3x/SBKDm/SGA/FozlUjREFa42adkclbThObzq67wa6o2K
         x3Rg==
X-Forwarded-Encrypted: i=1; AL+hErH/VCdfu7enB+PQtdU73TvCLq9T6a3YNb8e348UiBQjQcHgwH0Olzk1Stz8+qjNM2R8B/9SwMM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O3gt3+faDrvvV914rN4JrG6OXTRVQV7aojgKauW2ASCRzrnW8
	fJbUh3CL/FPZx7ZhE80PyCbHsawXIJeCyPoKJPKZFmA+iz5HaK3EAr89gHqIxKDb
X-Gm-Gg: AZFdTZe+YZvO5FvY0NwJ+T3SJyAmviXWXjpKDDDdpO2dGszhAoD9H+flMG/GCWDHvbZ
	AM1xdg/uyHH7bEaoMQqfdPS8445vc4G0qX/vbA8yssZ4sqBrFGx2X0E00IA+P/jvstD+6CcVAdS
	Gpmv1YxBTmsMXh+ajU0jE1EYWpWh6ONBkxud6ReQOIlgW14qcYRpYxSEuCOMuqhixMViycdr8R/
	pj3XHrV0P42iH5CXzUlSIX9tJpsNVUGetYgKjoxZyf/U2EVMrXeSPmUy7UO8eQECLnTCv0+U6OQ
	mpg4+PQCKit8Yg7iT2IrsEAAJYWp4B3X9USjHbSOyDerfmP2AMq06ulpb8+W0M4mPRWs0szpNiK
	dWu0Vohm4rzK7zt9MbshAiMQn3CrY5uN2SkEWMDYdvDcu1+2EXrZ443V0HtG4JRDNo+g7JrflpX
	LbdN/HBwbRoM0mu2DL9LiXWCpA9knpyn+AxA3ap/z/cIbH1f6sLGbSq6iiaZ6An5OCU6qKx3LFm
	U/E4vo9+bsqrkwWbne3LkAzJsDX/H+DlC43BndQHMjcZNW881VZI3snlImH+uNOzms4XeblBi/o
	EIweaui/bLhz8ay8P56lkOO92rmUatbDBqyJSZ25a4sQPVDZep4HzlaIzvl81LxvjLQ=
X-Received: by 2002:a05:701b:4191:10b0:1b5:b713:5e09 with SMTP id a92af1059eb24-1b5d7119a9amr1165228c88.26.1796362333109;
        Thu, 03 Dec 2026 21:32:13 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm3888939c88.2.2026.12.03.21.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:32:12 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ying Xue <ying.xue@windriver.com>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net
Subject: [PATCH net v2] tipc: check the monitor record length before reading it
Date: Fri,  4 Dec 2026 14:32:08 +0900
Message-ID: <179636224074.1014632.10566081812466493344@gmail.com>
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

tipc_mon_rcv() reads member_cnt, gen, ack_gen and len from the domain
record before it checks that dlen covers the record header. A node
whose monitor is not active sends its STATE messages without a record
(tipc_mon_prep() leaves dlen at 0), which is the normal case in a
cluster below the monitoring threshold, so the receiver reads these
fields past the end of every such message:

  BUG: KMSAN: uninit-value in tipc_mon_rcv (net/tipc/monitor.c:499)
   tipc_mon_rcv (net/tipc/monitor.c:499)
   tipc_link_proto_rcv (net/tipc/link.c:2301)
   tipc_link_rcv (net/tipc/link.c:1773)
   tipc_rcv (net/tipc/node.c:2174)
   tipc_udp_recv (net/tipc/udp_media.c:389)
   udp_queue_rcv_one_skb (net/ipv4/udp.c:2433)
  Uninit was created at:
   __alloc_skb (net/core/skbuff.c:716)
   tipc_msg_create (net/tipc/msg.c:104)
   tipc_link_build_proto_msg (net/tipc/link.c:1857)
   tipc_link_proto_rcv (net/tipc/link.c:2311)

Read the fields only after the dlen check.

Fixes: 35c55c9877f8 ("tipc: add neighbor monitoring framework")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype. The reproduction steps are in the
v1 mail linked below.

Changes in v2:
- Order the local variable declarations in reverse xmas tree order
  (Tung Quang Nguyen). No functional change.

v1: https://lore.kernel.org/netdev/179553307368.1670514.4694378910047786259@gmail.com/

 net/tipc/monitor.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/net/tipc/monitor.c b/net/tipc/monitor.c
index 0164a034b57e..1465ef1764e2 100644
--- a/net/tipc/monitor.c
+++ b/net/tipc/monitor.c
@@ -481,25 +481,26 @@ void tipc_mon_rcv(struct net *net, void *data, u16 dlen, u32 addr,
 		  struct tipc_mon_state *state, int bearer_id)
 {
 	struct tipc_monitor *mon = tipc_monitor(net, bearer_id);
+	u16 new_member_cnt, new_gen, acked_gen, arrv_dlen;
 	struct tipc_mon_domain *arrv_dom = data;
 	struct tipc_mon_domain dom_bef;
+	bool probing = state->probing;
+	int i, applied_bef, new_dlen;
 	struct tipc_mon_domain *dom;
 	struct tipc_peer *peer;
-	u16 new_member_cnt = mon_le16_to_cpu(arrv_dom->member_cnt);
-	int new_dlen = dom_rec_len(arrv_dom, new_member_cnt);
-	u16 new_gen = mon_le16_to_cpu(arrv_dom->gen);
-	u16 acked_gen = mon_le16_to_cpu(arrv_dom->ack_gen);
-	u16 arrv_dlen = mon_le16_to_cpu(arrv_dom->len);
-	bool probing = state->probing;
-	int i, applied_bef;
 
 	state->probing = false;
 
 	/* Sanity check received domain record */
-	if (new_member_cnt > MAX_MON_DOMAIN)
-		return;
 	if (dlen < dom_rec_len(arrv_dom, 0))
 		return;
+	new_member_cnt = mon_le16_to_cpu(arrv_dom->member_cnt);
+	new_dlen = dom_rec_len(arrv_dom, new_member_cnt);
+	new_gen = mon_le16_to_cpu(arrv_dom->gen);
+	acked_gen = mon_le16_to_cpu(arrv_dom->ack_gen);
+	arrv_dlen = mon_le16_to_cpu(arrv_dom->len);
+	if (new_member_cnt > MAX_MON_DOMAIN)
+		return;
 	if (dlen != dom_rec_len(arrv_dom, new_member_cnt))
 		return;
 	if (dlen < new_dlen || arrv_dlen != new_dlen)
