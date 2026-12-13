Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170181;
	b=289jZSpPPf0PnHUIV4R9Xk6T7Ieh9BWT6MbjB1nLN3x+1TbMppZEecjit759LIDIHpUz
	 ID21jECI9lzg7LG3ZmeSJsMOEv/0z1AG0JA7IDNMOygJn17vFiqXJAzjxklfDXQrSc8Gd
	 X84bHwWNA7BQZQyblsi7s9/AAxqxuRtTs9Y2CqzatW1gJlzcGt5EAUZ8C3zvw6rFAXpu1
	 WHyW3rTIbmKLY9aYwfWJbfnuW+iYTCT6yUfZNMqRh9OzsHbmjS3NKDfIK4AjErJrFLJJQ
	 +8lX1mtyrBTtMeOSSQw13lMW2AzemAcgRFE38skY9pOPfaZ+/I3wsTBZVZ0WbI+x5OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170181;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=dYmSHcqUQWg0Y1TxKTLB8Ra/LdfuIo/OK2lQmDYpEAo=;
	b=oR3i01TUsrRhf2S3kDkur/oRcGBv8GwOTggOfAGHA7iqi58zvFd6yRonV+hRh8yp6VUo
	 Sj3zBM6KzEDD36CFhDSRgBGwVDovJ91Y7iuqQWFyYUs5YLS9I5FxFjsBXFojeLD4HLvUN
	 X9iIZ/zj2pLYkOoT3jOeRTQWtmfJiBNI4RReYdrrXfNARDp0okWWN8gdyCwMwklsjU3AN
	 rqeyGMh/DYIsCJm2S4Dz7605xdszQLxwZlSSy1XjaSgiUE5/p9hNyqWqgNH/FHfOYuDDf
	 ROhwGY3vOfWY8H/WB9r58Fm4ItU+awIF75XiO21VCXoWDly4EqmaISQ0Rp0K0id1voA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cyber.gouv.fr;
	spf=pass smtp.mailfrom=oss.cyber.gouv.fr;
	dkim=pass header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=ma7oRApZ;
	arc=none smtp.remote-ip=51.159.188.251
Received: from oss.cyber.gouv.fr (oss.cyber.gouv.fr [51.159.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7C7606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 13:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D7C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=ma7oRApZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=oss.cyber.gouv.fr; s=default; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Sender:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References;
	bh=dYmSHcqUQWg0Y1TxKTLB8Ra/LdfuIo/OK2lQmDYpEAo=; b=ma7oRApZq6kwfpzl0Lvt/JTcS5
	uQ0YpVAwJww5vPC1TrQXyXi0nh9nFIE5ZUcXgnE25Zf39cygMI/trXMm7npgOskh865+6m+Y9h9Eq
	ux+Co33AIj6mOR8Y0LwbSudRBEK2wZLJUQj3smyVcaL/suFI5Cdt9hRomiJgpO2nC1ISxn61Yerzh
	hPVq/YujIVImITMaJkmPW0k0viVkaCPLSnQ9K36vYxgOKX7hrJN5C0KY3vkf4+u0cZLDfX1hXIM/t
	RUWdjxYzuUxf5fnJSwmOE6B4OJ504unIKJgjlKlNh2YPmmhsIM1SyHBWhqTvzeHODSoGG9HS9mAue
	3q5vSsEA==;
Received: from [151.115.150.205] (port=42874 helo=gepetto..)
	by pf-012.whm.fr-par.scw.cloud with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <Jeremy.Jean@oss.cyber.gouv.fr>)
	id 1xck3g-00000002Q0S-1xBd;
	Sun, 13 Dec 2026 14:56:12 +0100
From: =?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	stable@kernel.org
Subject: [PATCH net] tipc: bind decrypted per-node packets to sender identity
Date: Sun, 13 Dec 2026 13:54:09 +0000
Message-ID: <20261213135409.3851810-2-Jeremy.Jean@oss.cyber.gouv.fr>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - pf-012.whm.fr-par.scw.cloud
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - oss.cyber.gouv.fr
X-Get-Message-Sender-Via: pf-012.whm.fr-par.scw.cloud: authenticated_id: jeremy.jean@oss.cyber.gouv.fr
X-Authenticated-Sender: pf-012.whm.fr-par.scw.cloud: jeremy.jean@oss.cyber.gouv.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 

For PER_NODE_KEY traffic, the outer TIPC encryption header identifies
the sender and is covered as AEAD associated data. A valid tag
therefore binds the encrypted payload to that sender. However,
tipc_crypto_rcv_complete(), only records TIPC_SKB_CB(skb)->decrypted
as a Boolean, without binding that result to the sender identity.
During reassembly, tipc_buf_append() keeps this Boolean from the
first fragment after removing the MSG_FRAGMENTER wrapper, so it is
also applied to an inner message whose msg_prevnode() selects a
different RX context. A reassembled MSG_CRYPTO/KEY_DISTR can
therefore install a new RX key for another peer. Subsequent packets
authenticated with that key are accepted as coming from the
impersonated peer.

When PER_NODE_KEY is used, compare the authenticated outer identity
with the direct inner header after decryption. At encrypted
reassembly boundaries, also require the inner source to be the link
peer that supplied the fragments.

Fixes: 1ef6f7c9390f ("tipc: add automatic session key exchange")
Cc: stable@kernel.org
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
---
 net/tipc/crypto.c | 18 ++++++++++++++++++
 net/tipc/link.c   |  7 +++++++
 2 files changed, 25 insertions(+)

diff --git a/net/tipc/crypto.c b/net/tipc/crypto.c
index 4409bdb70fe9..7530377e71a6 100644
--- a/net/tipc/crypto.c
+++ b/net/tipc/crypto.c
@@ -1892,7 +1892,9 @@ static void tipc_crypto_rcv_complete(struct net *net, struct tipc_aead *aead,
 	struct tipc_crypto *rx = aead->crypto;
 	struct tipc_aead *tmp = NULL;
 	struct tipc_ehdr *ehdr;
+	struct tipc_msg *hdr;
 	struct tipc_node *n;
+	u8 peer_id[NODE_ID_LEN];
 
 	/* Is this completed by TX? */
 	if (unlikely(is_tx(aead->crypto))) {
@@ -1968,6 +1970,22 @@ static void tipc_crypto_rcv_complete(struct net *net, struct tipc_aead *aead,
 		goto free_skb;
 	}
 
+	/* A per-node key authenticates one sender, not arbitrary node headers. */
+	ehdr = (struct tipc_ehdr *)skb_network_header(*skb);
+	hdr = buf_msg(*skb);
+	if (aead->mode == PER_NODE_KEY) {
+		if (ehdr->user == LINK_CONFIG) {
+			if (msg_user(hdr) != LINK_CONFIG ||
+			    msg_data_sz(hdr) < NODE_ID_LEN ||
+			    skb_copy_bits(*skb, msg_hdr_sz(hdr), peer_id,
+					  NODE_ID_LEN) ||
+			    memcmp(ehdr->id, peer_id, NODE_ID_LEN))
+				goto free_skb;
+		} else if (ntohl(ehdr->addr) != msg_prevnode(hdr)) {
+			goto free_skb;
+		}
+	}
+
 	/* Ok, everything's fine, try to synch own keys according to peers' */
 	tipc_crypto_key_synch(rx, *skb);
 
diff --git a/net/tipc/link.c b/net/tipc/link.c
index 6427c69f8929..9e373a87197f 100644
--- a/net/tipc/link.c
+++ b/net/tipc/link.c
@@ -1247,6 +1247,13 @@ static bool tipc_data_input(struct tipc_link *l, struct sk_buff *skb,
 	struct sk_buff_head *mc_inputq = l->bc_rcvlink->inputq;
 	struct tipc_msg *hdr = buf_msg(skb);
 
+	if (unlikely(TIPC_SKB_CB(skb)->decrypted &&
+		     msg_prevnode(hdr) != l->addr)) {
+		pr_warn_ratelimited("Dropping encrypted message with invalid source\n");
+		kfree_skb(skb);
+		return true;
+	}
+
 	switch (msg_user(hdr)) {
 	case TIPC_LOW_IMPORTANCE:
 	case TIPC_MEDIUM_IMPORTANCE:
-- 
2.47.3

