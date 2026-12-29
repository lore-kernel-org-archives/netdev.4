Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562470;
	b=xxfQjTmI9ml8gm+7SmeJrtYwdo51LJvsTZoNr9ui+4xgzSvKDR20B21ds92KIlB4S981
	 HjSs+2MMibZ7bXOnjdg/RhXGtdhOiPn/YPhmj5qeLZSSNFiCd9N2tjgVgfaIuzGdaKE5c
	 UUExi5Tc/b3txsf7SuOrNfSFdW4uovYN9dCM+pOoyY9sVIJAtJxZYHtF+xdwjIXe6wf+p
	 pe9P4Lx/wDyUBvJEc6Afu880rdke0vQ2nwcre4RyIrNhm7IbEaS5cfsua31Zfeotrc3Ks
	 fJNJYro/LcLkzW+nG4Bd5fgGapq1IydWOZDAhlZ2NOxoYBZktYxLRhP8/+anNbBcZew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=muFwC7GdsiueW0EpCrI/aTVypELhw1H6Wi5/GTgVwu4=;
	b=eoh3z0AXG4BnFYrisIOSpEljA//DZyQ81F8EUI74zEdBKrf4ikRm7G6hvkAxa/I3Gq6y
	 hfaQJchgWeuGGtQYHLdsE8RzT+63k75TFnHQmsHdIf3F+9jdCPKdLDHKG2c2U2E5p12i+
	 1E6W+AvRdqAILw2X3Pz2vhRFbQse0wrYvck1yW+lBkRzIiQW2QeNOBU07QHP04N9JgXBN
	 Bq6r1M0aBPPJ9Tx7w2Lf/p5zhZ3EhOBnu1NV3k8FvyzHR6Bg6H1Q0/mO1Ki7wuTH0uS4g
	 bBf9OAjr1pAn5bU0MHaYvDjBSYQtsuy0raifn5YRA9/xMmNpotc3obY1jqpKYx0CbnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mxe05R17;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405BD606A689
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 405BD606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mxe05R17
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95370f75f10so1251824185a.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798562469; x=1799167269; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=muFwC7GdsiueW0EpCrI/aTVypELhw1H6Wi5/GTgVwu4=;
        b=mxe05R17qBOXNhA0pxdxSOi9qbps8n1rAJ/mf75SL1QOE1eUHtAbmagip9iS7sEFbo
         TQBIJHY0hl5nMc9Moz4nMaVV5EkHw3wGeD5fSnINu4QKGRttRl0f/PwjnuzwpMvOG/ay
         s0TsrI7PX0sJBz2S1R5wsWTJvvw9GcWNnd+umXydiKngvp6+BCsfPFa8sRi1jrh6dhm0
         T+2Hi5yjWE3Cih/6gn7fXE5a6EWCABOWqp80TwdSAfAU47qlXiQ9v4vs5/YOh9fottZ/
         cT6qlbi1liF8ErYfAyHiTPQuwl4wYq7xnKK0iRQIA6/vE2kd/MI+46Dy0pdCGAzUhJnh
         HC1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562469; x=1799167269;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=muFwC7GdsiueW0EpCrI/aTVypELhw1H6Wi5/GTgVwu4=;
        b=MRRCvgaMr3Y4Em4BsqINN1LRMY98TblJeC13GGf0rWDwmFenC4SycnsL4vG33QZb6O
         FbZTRkanKdPGYDHISJcLr3zHYXZsj0LwYSbEA8gqtSubRYf+Wh/p7oFWHGMaAzvXNgMh
         IusVl8bBZuoUZmVVaYD+N7puLdpU8ndqrvDYGk3glsEZlOdNHLJitb+pRUxCFGAtE6vg
         PWvyWFd5pycRskVVGkeq62RgjbTh0JIkO+LFAV/9VyvuxqeOV0U8FVmmjKrRXRDZFT3M
         ycVbo0L0KO9kDbC9l4kAjakPPIXuFwgxrIvSaD68SyXcRLR22PsYFlwaswo5Ohr9kMV8
         7Hyw==
X-Gm-Message-State: AB4q+uGQ9OVQsN6LD3hckXrP8HpHZ7nJ3UERlokl4wiEem2i0T5tfK7B
	Rr15s9NVexpK2VsZUuGOBj69ZgV+KhyQiv1PgsnBH/tZZW4zpSUHKPrWHcVxuuYxAoB5cumaJb9
	gYjXxQBvn4cvGKdUD/eKpuzl9GLr05adcP6+PASrXq5SQ6jhpskQQpkBWk5wCXcMteFkq62OmHf
	ybvbIs59OCT7f7jlop+XuOsasBC1JDStfr/gnKWtmLSQ==
X-Received: from qtii6-n1.prod.google.com ([2002:a05:622b:286:10b0:54d:80db:e558])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5f4b:0:b0:560:2dfc:148b
 with SMTP id d75a77b69052e-5608f48d99emr407120041cf.46.1798562468663; Tue, 29
 Dec 2026 08:41:08 -0800 (PST)
Date: Tue, 29 Dec 2026 11:36:39 -0500
In-Reply-To: <20261229164035.659440-1-willemb@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229164035.659440-1-willemb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229164035.659440-4-willemb@google.com>
Subject: [PATCH net 3/3] packet: fix VLAN TCI extraction on SOCK_DGRAM
From: Willem de Bruijn <willemb@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"

vlan_get_tci() locates the outer 802.1Q/AD header by checking
dev->min_header_len == dev->hard_header_len. This not a sound
predictor of VLAN tags.

The function returns zero on failure and callers unconditionally set
TP_STATUS VLAN valid flags.

As a result,
- Headerless devices (e.g., tun, rmnet) may read payload[0] as TCI
- Ethernet devices with hard_header_len != ETH_HLEN (e.g., smsc95xx,
  rndis_host) may report TCI 0
- So can non-Eth devices, truncated frames, and zeroed TP_STATUS_COPY skbs

Instead,
1. Check ARPHRD_ETHER / ARPHRD_LOOPBACK at offset ETH_HLEN directly
2. Return bool so callers only set valid flags on success
3. pass sll_hatype in packet_recvmsg() without an RCU lookup

Found by inspection and Sashiko AI review; reproduced on tun and tested
with af_packet selftests.

Fixes: 79eecf631c14 ("af_packet: Handle outgoing VLAN packets without hardware offloading")
Signed-off-by: Willem de Bruijn <willemb@google.com>
---
 net/packet/af_packet.c | 65 ++++++++++++++++++------------------------
 1 file changed, 28 insertions(+), 37 deletions(-)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 22e644798070..278e1b7fd496 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -547,34 +547,25 @@ static void *packet_current_frame(struct packet_sock *po,
 	return packet_lookup_frame(po, rb, rb->head, status);
 }
 
-static u16 vlan_get_tci(const struct sk_buff *skb, struct net_device *dev)
+static bool vlan_get_tci(const struct sk_buff *skb, unsigned short type,
+			 u16 *tci)
 {
 	struct vlan_hdr vhdr, *vh;
-	unsigned int header_len;
 
-	if (!dev)
-		return 0;
+	if (type != ARPHRD_ETHER && type != ARPHRD_LOOPBACK)
+		return false;
 
 	/* In the SOCK_DGRAM scenario, skb data starts at the network
 	 * protocol, which is after the VLAN headers. The outer VLAN
-	 * header is at the hard_header_len offset in non-variable
-	 * length link layer headers. If it's a VLAN device, the
-	 * min_header_len should be used to exclude the VLAN header
-	 * size.
+	 * header is at the ETH_HLEN offset from the MAC header.
 	 */
-	if (dev->min_header_len == dev->hard_header_len)
-		header_len = dev->hard_header_len;
-	else if (is_vlan_dev(dev))
-		header_len = dev->min_header_len;
-	else
-		return 0;
-
-	vh = skb_header_pointer(skb, skb_mac_offset(skb) + header_len,
+	vh = skb_header_pointer(skb, skb_mac_offset(skb) + ETH_HLEN,
 				sizeof(vhdr), &vhdr);
 	if (unlikely(!vh))
-		return 0;
+		return false;
 
-	return ntohs(vh->h_vlan_TCI);
+	*tci = ntohs(vh->h_vlan_TCI);
+	return true;
 }
 
 static __be16 vlan_get_protocol_dgram(const struct sk_buff *skb)
@@ -1025,13 +1016,17 @@ static void prb_fill_vlan_info(struct tpacket_kbdq_core *pkc,
 			struct tpacket3_hdr *ppd)
 {
 	struct packet_sock *po = container_of(pkc, struct packet_sock, rx_ring.prb_bdqc);
+	u16 tci;
 
 	if (skb_vlan_tag_present(pkc->skb)) {
 		ppd->hv1.tp_vlan_tci = skb_vlan_tag_get(pkc->skb);
 		ppd->hv1.tp_vlan_tpid = ntohs(pkc->skb->vlan_proto);
 		ppd->tp_status = TP_STATUS_VLAN_VALID | TP_STATUS_VLAN_TPID_VALID;
-	} else if (unlikely(po->sk.sk_type == SOCK_DGRAM && eth_type_vlan(pkc->skb->protocol))) {
-		ppd->hv1.tp_vlan_tci = vlan_get_tci(pkc->skb, pkc->skb->dev);
+	} else if (unlikely(po->sk.sk_type == SOCK_DGRAM &&
+			    eth_type_vlan(pkc->skb->protocol) &&
+			    vlan_get_tci(pkc->skb, pkc->skb->dev->type,
+					 &tci))) {
+		ppd->hv1.tp_vlan_tci = tci;
 		ppd->hv1.tp_vlan_tpid = ntohs(pkc->skb->protocol);
 		ppd->tp_status = TP_STATUS_VLAN_VALID | TP_STATUS_VLAN_TPID_VALID;
 	} else {
@@ -2289,6 +2284,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 	__u32 ts_status;
 	unsigned int slot_id = 0;
 	int vnet_hdr_sz = 0;
+	u16 tci;
 
 	/* struct tpacket{2,3}_hdr is aligned to a multiple of TPACKET_ALIGNMENT.
 	 * We may add members to them until current aligned size without forcing
@@ -2467,8 +2463,10 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 			h.h2->tp_vlan_tci = skb_vlan_tag_get(skb);
 			h.h2->tp_vlan_tpid = ntohs(skb->vlan_proto);
 			status |= TP_STATUS_VLAN_VALID | TP_STATUS_VLAN_TPID_VALID;
-		} else if (unlikely(sk->sk_type == SOCK_DGRAM && eth_type_vlan(skb->protocol))) {
-			h.h2->tp_vlan_tci = vlan_get_tci(skb, skb->dev);
+		} else if (unlikely(sk->sk_type == SOCK_DGRAM &&
+				    eth_type_vlan(skb->protocol) &&
+				    vlan_get_tci(skb, dev->type, &tci))) {
+			h.h2->tp_vlan_tci = tci;
 			h.h2->tp_vlan_tpid = ntohs(skb->protocol);
 			status |= TP_STATUS_VLAN_VALID | TP_STATUS_VLAN_TPID_VALID;
 		} else {
@@ -3617,7 +3615,9 @@ static int packet_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
 	}
 
 	if (packet_sock_flag(pkt_sk(sk), PACKET_SOCK_AUXDATA)) {
+		const struct sockaddr_ll *sll = &PACKET_SKB_CB(skb)->sa.ll;
 		struct tpacket_auxdata aux;
+		u16 tci;
 
 		aux.tp_status = TP_STATUS_USER;
 		if (skb->ip_summed == CHECKSUM_PARTIAL)
@@ -3636,21 +3636,12 @@ static int packet_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
 			aux.tp_vlan_tci = skb_vlan_tag_get(skb);
 			aux.tp_vlan_tpid = ntohs(skb->vlan_proto);
 			aux.tp_status |= TP_STATUS_VLAN_VALID | TP_STATUS_VLAN_TPID_VALID;
-		} else if (unlikely(sock->type == SOCK_DGRAM && eth_type_vlan(skb->protocol))) {
-			struct sockaddr_ll *sll = &PACKET_SKB_CB(skb)->sa.ll;
-			struct net_device *dev;
-
-			rcu_read_lock();
-			dev = dev_get_by_index_rcu(sock_net(sk), sll->sll_ifindex);
-			if (dev) {
-				aux.tp_vlan_tci = vlan_get_tci(skb, dev);
-				aux.tp_vlan_tpid = ntohs(skb->protocol);
-				aux.tp_status |= TP_STATUS_VLAN_VALID | TP_STATUS_VLAN_TPID_VALID;
-			} else {
-				aux.tp_vlan_tci = 0;
-				aux.tp_vlan_tpid = 0;
-			}
-			rcu_read_unlock();
+		} else if (unlikely(sock->type == SOCK_DGRAM &&
+				    eth_type_vlan(skb->protocol) &&
+				    vlan_get_tci(skb, sll->sll_hatype, &tci))) {
+			aux.tp_vlan_tci = tci;
+			aux.tp_vlan_tpid = ntohs(skb->protocol);
+			aux.tp_status |= TP_STATUS_VLAN_VALID | TP_STATUS_VLAN_TPID_VALID;
 		} else {
 			aux.tp_vlan_tci = 0;
 			aux.tp_vlan_tpid = 0;
-- 
2.98.0.rc2.307.g244b56dba8-goog

