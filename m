Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891829;
	b=zlfvHeVGyJ3OSbZwmnV+o7xqaHWOwA6UZj74n/i2BLwI6BZLBnFyZnwo8tJqslw/9hI+
	 wgffSqVFGRrHpnDWLdbQV5Wa6krESlvv6bgIrTE8+rZlNQld266AXOHRB73ZnJot68/fl
	 b03XwJFwp1353fqpuROnroKVZQ2QhSg8RKw73TgMAyJcp95lX2K1vRhanc6y6ys22DLf0
	 yBk69zgjDu4BYfzSb8CqRXiZ9phEfi2T/7DJY3CVWA6AuBWGxz7jFwXVYrWhD861dabZn
	 d4M9dtgp4vCmnu2iIfItCrpbe8sGf5VfytpuBKkt2GalrujXBC+vDOJEi4KyKzS3YRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h7AwuwpC8dB1zN7P+0N6fOdyMG4Gxka061pOS462VJE=;
	b=epYl9xm/iGNaFFhJ3lwu7D60wkaoTU5mSEn0uBqepVZ5VUpVVCc8Hir4X/hMM95ojRC+
	 TdqqpXgSTMmRnwOXDdUubSzlWY061oiUf9A+ZwHmr5PnxUqqVrGfqy9/zBym43Ka1H17L
	 AiK1B+/5RyiGtSvDeFm5vJ+bCiDy76rC/kKEReglnQo7rq40NHNdPuEAS7yngEqf6njAd
	 SN0ne+wRicxsjuo3/kItHufXay2Nps/L9pVbrN9hzTkOApZln3lHLyUnxoW+aoxuSaZzo
	 0W5oFudqC1ryVchca7E/v52Z3V/pt9wAvrikK7PhG201Sd5haxUgY/tZX8piBcIja6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpsH+475;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC05606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpsH+475
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ac3ce644dso32548eec.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891828; x=1798496628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h7AwuwpC8dB1zN7P+0N6fOdyMG4Gxka061pOS462VJE=;
        b=wpsH+475xPlciGLcYsms5oA94wTbwKcjrPsoV3X/VvmnfIPgtCn5oT5ViPoGkM6hAJ
         cQzZb1TpbwxPRsryt8IwKh/wa7MW8nPThPvxSgGZe3BGlQJ7BBeVdWX7YQJvYVue2Ilx
         1cV4WmWkkXxoQoKPEgUheU85oQY2coWedUTMz1czbZFFhg2+c8x5jwraIxyExDK+zFp8
         lk+pT0QcTF+zs4D8YD4ymuie/rQuGdHTT72Oh6d5jeIm/HgdOdax/aupaqghtj1/j1UV
         RZOrbEz/+gMCde3QDISo93BVUPgGOIuFtAf55N6/IDXLEJlVcbthRQp5grAj6dS//zHm
         mYnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891828; x=1798496628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h7AwuwpC8dB1zN7P+0N6fOdyMG4Gxka061pOS462VJE=;
        b=1bdYX8A8xSMdQXEIjyU9Gu7M9H2SOW9frtYB2gV8Ufn6qYgEtA6yaniwegmgNZBxeA
         PmeFdOCqC+fOtcFnrowU2Ztf0cNapEQ1Tvl++DkZ+dWInA8Bf3QEiGmA5Rb7HknjcrFR
         GG+FqrywScPVpQry6F5u46SnlA3SVRsi6QgUcPpw0qNjzzcTW82TGP7RaD37Oi7jWYzN
         i/ogpnAT1f8KNjavG0cm4vWtNWXVM3XRdNw/qpFEPZAXAfqgD5YVjQx6BYBoLFWwQoVu
         B6o8vvMHgcY+BKFz+NtF9Fd65NQpjcTXFX0EMMzQrmGpx/TOvH4IXM9kLn88Q4UALfCO
         iwjw==
X-Gm-Message-State: AB4q+uHMcgCRg7H4Xd3m5Ldnri5c1XwAvEamiTHe7f/pdFDlgpcDaCSY
	6J59snGXp+aZqblgyIJpi00mCDB9zbSWiwYMVRXdVRYIpUDZlRhEu4tp
X-Gm-Gg: AZFdTZen7Qn/C5zSmuwfT+zuxcP73ht2oY2NqOyenC+8ekLCYsQ8+mixZ/sYDedFSOS
	2eBRisx9lZPrX6RaaHdSXrrYruooAdiBGwsoCFlRQ6nIrNFifdDa5yIKlozKzcr/tS7cJwZEzOy
	eFL1IT9c/qheozI+SkiVjDWgrRSyMfi8kk9/5wFuxB5aQtkPMqATaxrw7EE7U9AmtkIBJAjG/OH
	lrsgl7NWOcKD67jNXFyiIUuivOEIHy46t+iHhBoBM5N3RHGxKq2/lzpMRT3ahvfBASogMnE/2ZC
	4McYkBiTi5SgLGyd/gU9Qo54A8xi35OTOh895yrUPilP4MeSh+oatkDEYhXiPfgDqpgkd+QzjnH
	AKdjDwXeh5W891gLKUspVZLJC2n6URj2iNE//xWh2BXpG4F9hoTOLVDY27FBRzsWTBGoBKmw6kO
	bMSczW31SXVp2Uni5u8s3s//InBKn17dA9o2eBCe2Y6rA8WJLewo+AS0Ex0Q/I9wXYjFuK4xS4t
	YGZGYCcdl4PsoXzWdxrIJrGNjcdFq4vUXZrNlfmM0n3nrXus83XN8fmu8oW75oj05GH0gMWiVgI
	miEsySb0ghVlFkYBP2oUWzz76NC8vomLqwmO1biAFRCCpymk2GXnlQ55D2pzVa1mWzskTb76gyJ
	pON8IceTN/xza3Tp48tDZduPnbPkMwEvN+K1wiiq5tqAPPrCpfItWkLe1
X-Received: by 2002:a05:7300:50c:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-38a9a5430b7mr15072678eec.2.1797891827909;
        Mon, 21 Dec 2026 14:23:47 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm27643671eec.14.2026.12.21.14.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:23:47 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>
Cc: netdev@vger.kernel.org,
	dev@openvswitch.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Paul Blakey <paulb@nvidia.com>,
	Yossi Kuperman <yossiku@nvidia.com>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>
Subject: [PATCH net v3 3/3] net: openvswitch: conntrack: fix skb state after defragmentation
Date: Tue, 22 Dec 2026 07:23:18 +0900
Message-ID: <20261221222319.9125-4-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261221222319.9125-1-z2ad0nam@gmail.com>
References: <20261221222319.9125-1-z2ad0nam@gmail.com>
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

ovs_ct_execute() pulls skb_network_offset() bytes, lets
ovs_ct_handle_fragments() reassemble the datagram and pushes the saved
offset back. Reassembly turns the skb into the head of the queue, so it
comes back with the head, headroom, link-layer header, mac_len and flags
of the first fragment. act_ct uses the same defrag user as OVS
(IP_DEFRAG_CONNTRACK_IN + zone, IP6_DEFRAG_CONNTRACK_IN + zone for
IPv6), and so does the netfilter defrag hook in PRE_ROUTING outside a
bridge, so a first fragment in the same family and zone may come from
either of them and does not have to have gone through the datapath.

If the first fragment has no MAC header at all, there is nothing valid
to push back or to work on later. This happens when nf_defrag_ipv6
queued it after an SRv6 End.DT6 behaviour decapsulated it into a VRF:
end_dt_vrf_rcv() unsets the MAC header. The datagram then leaves the
output port with the end of the outer IPv6 header in place of the
Ethernet header, and a push_mpls after ct() works from the unset
mac_header, which DEBUG_NET warns about.

If the first fragment has a MAC header of another length than the one
the flow key was extracted from, for instance because it came in on a
tun device, the saved offset does not match the buffer, and the
datagram leaves with headroom bytes where the Ethernet header should
be. A push_mpls after ct() is affected as well: skb_mpls_push() checks
for MPLS_HLEN bytes of headroom in front of skb->data but moves the MAC
header from skb_mac_header(), so with a MAC header further back than
the pushed offset the move could write in front of skb->head. I did
not manage to trigger that write.

Drop the packet in both cases, with a new drop reason,
OVS_DROP_FRAG_INVALID_MAC_HEADER. Otherwise the saved offset is right,
and mac_len is set back to it.

A first fragment queued by act_ct also leaves nf_skip_egress set, so
dev_queue_xmit() skips the netfilter egress hook of the output port.
Save tc_at_ingress, nf_skip_egress and tc_depth before the reassembly
and restore them afterwards, as act_ct does.

The change is based on a patch from Jamal. The adjustments to it and
this changelog were written with the help of an AI coding assistant.
I tested the series in QEMU on KASAN kernels: datagrams whose first
fragment was queued by act_ct on a tun device, or by netfilter after
End.DT6 decapsulation, are now dropped with the new reason; one whose
first fragment was queued by act_ct on a tap device goes through the
nft egress chain of the output port; and a datagram whose fragments
both go through OVS is still reassembled and forwarded.

Fixes: 7f8a436eaa2c ("openvswitch: Add conntrack action")
Cc: stable@vger.kernel.org
Suggested-by: Ilya Maximets <i.maximets@ovn.org>
Co-developed-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/openvswitch/conntrack.c | 30 ++++++++++++++++++++++++++++++
 net/openvswitch/drop.h      |  1 +
 2 files changed, 31 insertions(+)

diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
index d3326edcab..dfce839cb3 100644
--- a/net/openvswitch/conntrack.c
+++ b/net/openvswitch/conntrack.c
@@ -445,6 +445,13 @@ static int ovs_ct_handle_fragments(struct net *net, struct sw_flow_key *key,
 				   u16 zone, int family, struct sk_buff *skb)
 {
 	struct ovs_skb_cb ovs_cb = *OVS_CB(skb);
+#ifdef CONFIG_NET_XGRESS
+	bool at_ingress = skb->tc_at_ingress;
+#endif
+#ifdef CONFIG_NET_EGRESS
+	bool skip_egress = skb->nf_skip_egress;
+#endif
+	u8 tc_depth = skb->tc_depth;
 	int err;
 
 	err = nf_ct_handle_fragments(net, skb, zone, family, &key->ip.proto, &ovs_cb.mru);
@@ -457,6 +464,14 @@ static int ovs_ct_handle_fragments(struct net *net, struct sw_flow_key *key,
 	ovs_flow_key_update_l3l4(skb, key);
 	key->ip.frag = OVS_FRAG_TYPE_NONE;
 	*OVS_CB(skb) = ovs_cb;
+	/* The skb now carries the first fragment's tc state. */
+	skb->tc_depth = tc_depth;
+#ifdef CONFIG_NET_XGRESS
+	skb->tc_at_ingress = at_ingress;
+#endif
+#ifdef CONFIG_NET_EGRESS
+	skb->nf_skip_egress = skip_egress;
+#endif
 
 	return 0;
 }
@@ -1076,6 +1091,17 @@ int ovs_ct_execute(struct net *net, struct sk_buff *skb,
 					      info->family, skb);
 		if (err)
 			return err;
+
+		/* Reassembly took the first fragment's geometry, and that
+		 * fragment may not have gone through the datapath: it may
+		 * have no MAC header at all, which later actions cannot work
+		 * with, or one of another length than the one the key was
+		 * extracted from.
+		 */
+		if (!skb_mac_header_was_set(skb) ||
+		    skb->data - skb_mac_header(skb) != nh_ofs)
+			goto frag_bad_mac;
+		skb->mac_len = nh_ofs;
 	}
 
 	if (info->commit)
@@ -1091,6 +1117,10 @@ int ovs_ct_execute(struct net *net, struct sk_buff *skb,
 	if (err)
 		ovs_kfree_skb_reason(skb, OVS_DROP_CONNTRACK);
 	return err;
+
+frag_bad_mac:
+	ovs_kfree_skb_reason(skb, OVS_DROP_FRAG_INVALID_MAC_HEADER);
+	return -EINVAL;
 }
 
 int ovs_ct_clear(struct sk_buff *skb, struct sw_flow_key *key)
diff --git a/net/openvswitch/drop.h b/net/openvswitch/drop.h
index cedf9b7b57..015fee0346 100644
--- a/net/openvswitch/drop.h
+++ b/net/openvswitch/drop.h
@@ -20,6 +20,7 @@
 	R(OVS_DROP_FRAG_INVALID_PROTO)		\
 	R(OVS_DROP_CONNTRACK)			\
 	R(OVS_DROP_IP_TTL)			\
+	R(OVS_DROP_FRAG_INVALID_MAC_HEADER)	\
 	/* deliberate comment for trailing \ */
 
 enum ovs_drop_reason {
-- 
2.47.3

