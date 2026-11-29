Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970019;
	b=RO2y1svz1Plixl56IWpIJQ2BPLO5k8Izn/JcBMUbi6GztvI1dAsKMPdd3ApXGXbEmCW4
	 AjJISPiyK2J0RQeHshUWeUb35I1pX6Q+7x0GkKDoCvmI8vgX2qTR0UqCJ+E0UG+XTKase
	 84Whik+NHziZXG47NTN2M+gTkZj2rpbtEmXMIXMU/FHL51T/gA38GmKDpfymwVWvz/uOp
	 h+C6GiIrTnd+T+Vv2GPKpoNkeqqDkKo2tO/zEahFsj/mswUU3Cfu9Sh8MaukXcXNAS3lB
	 bbU5pTaXRpqvEj0wxdYJid8dFldme7g9BGqpvfYtnEo2+BHiAokKFgm3N8EXpX9g2QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6aJwT95SHALQKLCOm8BItfk1z75z96bU62qZ5mjMgdc=;
	b=AjPcne79T/Y5lTlZVemwLpq50eNO7id4zN4fMounSH1oBM4f/+Sv0KPP/Fanr0vbYuQF
	 GLnq+dNoF1bYJgiFwyxnvd05HU0I1m3PIJMTnZqQ1o6Uy1dd/8lkCzpDrVU4Dm1Yh8KaS
	 X6cAJAQADK6dzyLIZW8ojSNGL+ZQg/9diYm5Y5MSuTZkB2uHogYe0wkRF6iNlVGMEzmNr
	 6jjWPcCpfNPB2S9HRh/ZOPIGe98w6kbjnXgrUTTJmfCsnzBBUDlUFftJCCXR/37u+gBwl
	 stmuI0gDzLam+UiaqXBVj/CTFA8w371ze5dao2UYcPrjq4DhgGzl0Z94lnrDHclQ7/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o+yMAvde;
	arc=none smtp.remote-ip=209.85.128.198
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A9D606A330
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A9D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o+yMAvde
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-836c416b236so144973007b3.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 08:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795970018; x=1796574818; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6aJwT95SHALQKLCOm8BItfk1z75z96bU62qZ5mjMgdc=;
        b=o+yMAvdeCRlyh0tEz7UBRJqIzoIkTD2kSO53HqeHLv3o/cDgoBen+xmELFATzziOhG
         ZZ/mcKfLlzOKOmZe+rAFpZa+xC3ZqZQrI7/AdBwX8jyzRp1JM0LfQo1NHrOJjJx7csdy
         +XNklGzbocfc7bPCMwdNjfnb94B6OUwgERLhqVbZxBnrT0hfXv0c1EGzmY9ev8cayl8X
         +74IjjdyAPU9V9qMj/3sZZt485BMSjJ2X1VsQ02yNnSimd5rBK+jVEUtqGKpcA217UbM
         DXqfB6Jhps71vdmqq6CnCpeTkp0jD6n/k/qylN73eQXhswQPRf1he2Q2KAZcJ6eSWxfD
         W3eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970018; x=1796574818;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6aJwT95SHALQKLCOm8BItfk1z75z96bU62qZ5mjMgdc=;
        b=ftv+91RN+M7E+PHlf6TRIW8Rc3TOOmJkm6EtzkbBm4NkueRXBnyLEJ4uUtg0RlQK6a
         2d29lDVP6zBKLZw8w1OnyWOdG7OCcYu9zn0rZ6xtr+2HCoydgfLA5RHvV1mSQUkDS26o
         CBUKHiBgmIvulwTUhWXGKnuNtNAR/Z+C11nrBZ8MnWQtbUMKIW1vjTE3FLDlY1EBgdGu
         kmYLROera6b43M+Ha3uDpIbDcE1TRxlsKPCKPCIKSN/9vbSWz8H9KLAV84fZZ2Ix1mPd
         yHkMV4HTv6B3/oRHLmPP8vMspHn9XAYgURYOg1L26hfsbi06I7TqrLyYC63+s9cGb4rh
         BH2Q==
X-Gm-Message-State: APuU4Z/kAo1Itf88Hgfs/fp/nP5mfrfGIGOt/VJlJZ+pDtz1/JQkdlHo
	WtMkw57GWnFjnHJVHk+xVEnsM7WScJdLaf8X4YUgWd/ii85+8B2DXtQUMZQDDsd1gFkBiU0AWQ4
	BVd0iwXXd/NHwykH6YeqHEy+ubXeWN+9XWJ5idwDx2yg1MahlYu9zLt5Vvx/j25JKAaJMadPXcd
	dzHbPT4vBQpwPaJXTnQAQdPFnaKkYpoKEcRRmY9pUvwQ==
X-Received: from ywxx13.prod.google.com ([2002:a05:690c:a68d:b0:8b4:ef8d:88a1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:690c:6c86:b0:8b3:c81:aba3
 with SMTP id 00721157ae682-8b5204ab3e5mr98294517b3.40.1795970017865; Sun, 29
 Nov 2026 08:33:37 -0800 (PST)
Date: Sun, 29 Nov 2026 11:30:39 -0500
In-Reply-To: <20261129163327.893403-1-willemb@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129163327.893403-1-willemb@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129163327.893403-5-willemb@google.com>
Subject: [PATCH net-next v2 4/5] packet: use Ethernet header length in vlan_get_tci()
From: Willem de Bruijn <willemb@google.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, elder@kernel.org, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"

vlan_get_tci() uses dev->min_header_len to locate the outer 802.1Q/AD
header on SOCK_DGRAM captures, with an is_vlan_dev() fallback that has
been obsolete since commit 447cbe95ebb9 ("vlan: fix skb_under_panic and
races when toggling HW VLAN offload") stopped adding VLAN_HLEN to
vlandev->hard_header_len.

Only Ethernet and loopback devices set min_header_len (to ETH_HLEN).
Check ARPHRD_ETHER / ARPHRD_LOOPBACK and read at ETH_HLEN directly
instead, removing the last min_header_len reader and letting
packet_recvmsg() use sll->sll_hatype without an RCU device lookup.

Have vlan_get_tci() return whether a VLAN header was extracted, so
callers only set TP_STATUS_VLAN_VALID | TP_STATUS_VLAN_TPID_VALID when
the TCI is valid. This avoids setting false VLAN flags on non-Ethernet
devices, truncated frames, and TP_STATUS_COPY skbs queued by
tpacket_rcv() whose sockaddr_ll (including sll_hatype) is zeroed.

This changes the reported VLAN metadata in three cases:

- Ethernet devices with hard_header_len != ETH_HLEN (e.g., smsc95xx,
  rndis_host) previously failed the min_header_len == hard_header_len
  test and reported TCI 0. They now report the actual TCI.
- Non-Ethernet devices and frames without an extractable VLAN header
  previously still set TP_STATUS_VLAN_VALID | TP_STATUS_VLAN_TPID_VALID:
  headerless devices (e.g., tun, rmnet) matched 0 == 0 and read payload
  bytes at offset 0 as TCI, while other non-Ethernet devices and
  truncated frames reported TCI 0. They now omit VLAN metadata and flags.
- packet_recvmsg() previously omitted the VLAN fields if the device
  had been unregistered since the packet was queued. It now fills
  them from the queued skb.

Signed-off-by: Willem de Bruijn <willemb@google.com>
---
 net/packet/af_packet.c | 65 ++++++++++++++++++------------------------
 1 file changed, 28 insertions(+), 37 deletions(-)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 4ff7a2cc11e5..7b02fd6b63eb 100644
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
@@ -2294,6 +2289,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 	__u32 ts_status;
 	unsigned int slot_id = 0;
 	int vnet_hdr_sz = 0;
+	u16 tci;
 
 	/* struct tpacket{2,3}_hdr is aligned to a multiple of TPACKET_ALIGNMENT.
 	 * We may add members to them until current aligned size without forcing
@@ -2474,8 +2470,10 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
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
@@ -3622,7 +3620,9 @@ static int packet_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
 	}
 
 	if (packet_sock_flag(pkt_sk(sk), PACKET_SOCK_AUXDATA)) {
+		const struct sockaddr_ll *sll = &PACKET_SKB_CB(skb)->sa.ll;
 		struct tpacket_auxdata aux;
+		u16 tci;
 
 		aux.tp_status = TP_STATUS_USER;
 		if (skb->ip_summed == CHECKSUM_PARTIAL)
@@ -3641,21 +3641,12 @@ static int packet_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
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
2.56.1.839.g22a8290db9-goog

