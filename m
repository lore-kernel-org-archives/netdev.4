Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884478;
	b=RLm3jQmEaOLRP0G5wUVMbQVj+vJrjUO+Kt99TJEA+HELbNi+0MNTIU8I9OuDdsPYuJNV
	 1MeamYcpDG12y9u04xLCTmxCkQaqkDh5R9Xu0iewvNTpdMa6gMQvjsF7ProrAHZIl4kJW
	 5i1JcxSt/BxbZTwtkG/sKXEmGYC+9GVqGfvZhYo0/4xZ86pqmFD8cV3iquG2YxlwbJw9I
	 Rc4s7A0rXizDL4z6px5y+YwZG9XUwLlaqxn6jpFUUnCiK1M282JckcqLhKE6EsrQpxCoF
	 DOQkNLF9+ng5UKLYHZJEOrARclbD3tbzXUVWKzAL3D4S8LhE2v01tRxXTh9MfJb4j7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GZFyaF3Xwp0IOTfYzDOHvcY71cJV5M/SkvXDRBagO+A=;
	b=TLx0c6+mgSKvdsbw56b3E/Ey/Pea5qPOWXT5aEAOnPCSDKh9hF6UErbgE8s9NshIeUK+
	 kufBssM+A1OmQKQa9I/Ib7Cxf+LCpVmp2GW6C2UJRQcJkVJ49puiBw/llsDZuXbggCEdE
	 GFhJ0hIeM7BfY+FXl9cEFYq7pa9zLLobd0Gg8EA0DoaE55x23E1/35aM5x7lxSHMZ0Yxc
	 UWb1rq/esUKfWJ/UHlDWAcf+jB+tIOaSR19zYzz2SQm/+NY9zD1/ayfiaMRnwohPpagCs
	 RPiZYOtf4noVisk08Cbb6hhp6ZttvmNOGylNgXAf2BDN9JztNl+tkwVW0ETvXlpNX4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hkJgDfIY;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57FA606A31C
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D57FA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hkJgDfIY
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so10588519a12.3
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884476; x=1796489276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZFyaF3Xwp0IOTfYzDOHvcY71cJV5M/SkvXDRBagO+A=;
        b=hkJgDfIYl95FokfHXACpJYHtQ7EEUh2Xi/p9N10WRGD5t6NIx5aqIyR4MOMmV32Rqz
         EwUQC6EEOFOBGzYnrmjMS2/zN9k5bCvIawC6hxGy5O976e2gp7d6oYzVHZ2CL5ocXc4N
         ohcyPfPgKdkWdMqLnu98Q0oDnGle67y8hyBj4c8vcruHib+/9zNgyZgHKVsU9LIRmtNL
         b9J+AP5eufWKBL76IeULWKManf52znERTQ7tQpg3gFJilWQYzpbxdkDP7Mq58NG7eeOY
         XN5tPUQgR24J8mcPlx/yL+4XduzEcYcUb/SHj5q9/pG6lrIfP38AC/kZUBbkayS3EcO/
         a0/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884476; x=1796489276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GZFyaF3Xwp0IOTfYzDOHvcY71cJV5M/SkvXDRBagO+A=;
        b=SyACutJDFIBKP+/V53Uh4zP65uL3UFWaelxna2dYtTlIKeQDTsnFOjJYXv5rtAJhvC
         9+/4lqf/YkhDJT4LRXZVu0/ubfxKy0M6rWOZML9h3TrYI6pt37N3uzoQEmxuvIH90QRy
         2EdSXjIW+VJpFUNhdYo1hPEntTmya15RTR4beqjIImLgwDPB50EV/r4GjP9VjYzfhXL0
         UiW8lopRlUR7Xjyh3Rvz8BtQOQpfWXj20+vINh31VziiFTJ8bUb8CWd9r9bY8aSSfWTM
         lIlSvvwesB3Pb6cmjgY2hQ/DS3/cBrpYdpq5MfmR4ZsUMcPMUhOngxLIGmFb/oDCWWJh
         nJBw==
X-Gm-Message-State: APuU4Z/fAppkgJq52XezbZZQjHjXHhLhzTMxkxjsWzaF3cw0lX6bgAJE
	TzqEvRDYM+7squUGvOD5+k40+Y5ntfYIEgwMbygYO5FJ6qnqZhb8EKCwM9KmgjwnLTtxibIYvt8
	KN4kYpDCQ
X-Gm-Gg: AZFdTZcsJPjUbubtLgWUCgGjboG3e49gENZ0Mi9LvhiL8JBi0l1vHR2nGQEVvMEEG+3
	SUXoNybleG9wuMFWs5hjvnkfqActAUmUh+fwTsrxFeNxklEmqQnLHY1PWl1UT4gWT36piBkHymq
	3kGbRLeGkd2XLuahcVwx1MwuI1VNpqy+sHn8O9yYWxhemHii4B29bi79xPPRUeM4sdfF1OGVWpg
	BqqQdUFpz+oFzrWcPo284JeHXqHEC2jf/Me0DXmQSWmD/D/0Ob6ENddEP5TcGLXnw5idewDjt8x
	+qK3dMTpeyW4s/EwIsspWX87ktf/kPCkLbstxIyDg+ioJRPzpn8gB1tyb7+nvjv7f6RQhEa9wC4
	JlHbmvRtyVZzfWshbzkTbJsYhcWl/z19KgbWVg1zsc1slPSKVUpQ2HcvRavPiROPgGvY/OFmrl7
	x9JbOtJAKmBXQbQ+zogIb04T85WAr36C+75zZvoiauQF2va1rT92bwGcRK9YFmbpycCziB78cce
	MRtCjyyK4jVxWt3QvMTRG8Tm/ToQR2aKwi9SHdQVmZp2VGgvMjT0yUDsHdu9DymWTpISyIPYOO1
	rZH0U5buycAZ2nJgxia90tsk9xI0AoJBhNkMIolJBw19GvxSkKpWSpFJwMkKFLjNeatwMH4X9k4
	NdW0t7BmGkH29WJhmITCyUGB+BZHzdHsofXAWwGgLwV88j1JoD36LjeC5cjI4tFMuqZa2tS1jKW
	bBtUHrSPLQRiKCpDLxF0S90MHBAcgmS1DXjTumLlNE7Fo+/Awks/2qb0SmUN6FzYS3QANFbGfb0
	x8Otp7HEsUTrKupj4d433HNH7Dv8NNVNY3FoPkovNILRFcP1e5R7wu3g+7hF/YvW/2MugagSXH6
	k3vy4iNvi7HOrLSXwZ3KLYQ5ow7G4yUNXQs=
X-Received: by 2002:a05:6402:234b:b0:6b8:9d20:1371 with SMTP id 4fb4d7f45d1cf-6ba6fbbf22dmr15613564a12.14.1795884476168;
        Sat, 28 Nov 2026 08:47:56 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba9b131d3bsm9488979a12.34.2026.11.28.08.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:47:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com
Subject: [PATCH net v7 1/2] ipmr: set up GSO state for tunnel vifs
Date: Sat, 28 Nov 2026 17:47:55 +0100
Message-ID: <c57fb3de14307bc07933dc9bf0bed56f678bcf50.1795882892.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795882892.git.julius@bairaktaris.de>
References: <cover.1795882892.git.julius@bairaktaris.de>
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

ip_encap() pushes the outer IPv4 header but does not set SKB_GSO_IPXIP4,
skb->encapsulation or the inner headers. A GSO packet forwarded to a
VIFF_TUNNEL vif is then rejected by ipip_gso_segment() and dropped in
validate_xmit_skb(), after being counted as sent. A device with UDP
segmentation offload is handed a GSO packet whose transport header
points at the inner IP header.

Call iptunnel_handle_offloads() and skb_set_inner_ipproto() as
ipip_tunnel_xmit() does, reserve one outer IP ID per segment as
iptunnel_xmit() does, and set the outer length with iph_set_totlen(),
since a GSO packet plus the outer header can exceed 64 KB.

A packet that is already encapsulated keeps the inner header offsets
and skb->inner_protocol of its own tunnel, and ip_encap() cannot
describe the header it adds without overwriting them: GRE and UDP
tunnel segmentation would read the payload type that ip_encap() sets,
and a device that segments IPXIP4 packets itself, such as i40e, would
prepare only the outermost and the innermost of three IP headers. An
ipip device offers no tunnel offloads, so validate_xmit_skb() segments
such a GSO packet in software before ipip_tunnel_xmit() adds its header.
Do the same in ipmr_queue_fwd_xmit() and ipmr_queue_output_xmit() and
send each segment on its own. The vif flags are read once per packet,
so that a GSO packet that was not segmented does not reach ip_encap()
when the vif becomes a tunnel vif meanwhile.

Complete the pending checksum of an encapsulated packet that is not GSO
with skb_csum_hwoffload_help(), as validate_xmit_skb() does for an ipip
device, which also computes an SCTP CRC32c. This is done after the last
use of the IP header pointer, as completing it can reallocate the head.

Tested in QEMU with network namespaces and veth: 1000 datagrams per
case in FOU carrying SIT or IPIP, in IPIP, GRE and VXLAN, aggregated by
GRO on the router and routed by an MFC entry to a plain and a tunnel
vif, whose underlay segments in software or offers segmentation (10
cases). On net 2 of the 10 cases deliver every datagram to both vifs
with distinct outer IP IDs (2 runs); with this change all 10, with
valid checksums, and the underlay is handed no GSO packet with three
IP headers (5 runs, one with KASAN). 50 SCTP INIT chunks encapsulated
in IPIP by a tc BPF program and routed to a tunnel vif arrive with a
valid CRC32c (5 runs).

iptunnel_handle_offloads() keeps SKB_GSO_TCP_FIXEDID of a TCP GSO
packet that is not encapsulated, so the bit then applies to the added
outer header, whose DF bit is clear. That holds for every caller of
iptunnel_handle_offloads(); "net: keep the TCP fixed-ID flags on the
header they describe", posted for net-next, clears the bit there.

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v7:
- Segment an encapsulated GSO packet with skb_gso_segment() before
  ip_encap() on a tunnel vif instead of dropping those without
  SKB_GSO_IPXIP4 (Willem de Bruijn, Sashiko).
- Complete the checksum with skb_csum_hwoffload_help() (Willem de
  Bruijn, Sashiko).
- Read the vif flags once per packet.
- Name the fixed-ID case shared by every iptunnel_handle_offloads()
  caller (Sashiko).
- v6: https://lore.kernel.org/netdev/ffd8ca7abd44882707fbca297889f6e43ced4a65.1795295554.git.julius@bairaktaris.de/

 net/ipv4/ipmr.c | 78 ++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 70 insertions(+), 8 deletions(-)

diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
index 836f3f95b20c..fc2ba155a9dc 100644
--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -1869,6 +1869,10 @@ static void ip_encap(struct net *net, struct sk_buff *skb,
 	struct iphdr *iph;
 	const struct iphdr *old_iph = ip_hdr(skb);
 
+	/* skb_cow() in ipmr_prepare_xmit() leaves no header to unclone */
+	iptunnel_handle_offloads(skb, SKB_GSO_IPXIP4);
+	skb_set_inner_ipproto(skb, IPPROTO_IPIP);
+
 	skb_push(skb, sizeof(struct iphdr));
 	skb->transport_header = skb->network_header;
 	skb_reset_network_header(skb);
@@ -1882,8 +1886,8 @@ static void ip_encap(struct net *net, struct sk_buff *skb,
 	iph->saddr	=	saddr;
 	iph->protocol	=	IPPROTO_IPIP;
 	iph->ihl	=	5;
-	iph->tot_len	=	htons(skb->len);
-	ip_select_ident(net, skb, NULL);
+	iph_set_totlen(iph, skb->len);
+	ip_select_ident_segs(net, skb, NULL, skb_shinfo(skb)->gso_segs ?: 1);
 	ip_send_check(iph);
 
 	memset(&(IPCB(skb)->opt), 0, sizeof(IPCB(skb)->opt));
@@ -1928,7 +1932,8 @@ static bool ipmr_forward_offloaded(struct sk_buff *skb, struct mr_table *mrt,
 /* Processing handlers for ipmr_forward, under rcu_read_lock() */
 
 static int ipmr_prepare_xmit(struct net *net, struct mr_table *mrt,
-			     struct sk_buff *skb, int vifi)
+			     struct sk_buff *skb, int vifi,
+			     unsigned short flags)
 {
 	const struct iphdr *iph = ip_hdr(skb);
 	struct vif_device *vif = &mrt->vif_table[vifi];
@@ -1941,7 +1946,7 @@ static int ipmr_prepare_xmit(struct net *net, struct mr_table *mrt,
 	if (!vif_dev)
 		return -1;
 
-	if (vif->flags & VIFF_REGISTER) {
+	if (flags & VIFF_REGISTER) {
 		WRITE_ONCE(vif->pkt_out, vif->pkt_out + 1);
 		WRITE_ONCE(vif->bytes_out, vif->bytes_out + skb->len);
 		DEV_STATS_ADD(vif_dev, tx_bytes, skb->len);
@@ -1950,7 +1955,7 @@ static int ipmr_prepare_xmit(struct net *net, struct mr_table *mrt,
 		return -1;
 	}
 
-	if (vif->flags & VIFF_TUNNEL) {
+	if (flags & VIFF_TUNNEL) {
 		rt = ip_route_output_ports(net, &fl4, NULL,
 					   vif->remote, vif->local,
 					   0, 0,
@@ -1985,6 +1990,17 @@ static int ipmr_prepare_xmit(struct net *net, struct mr_table *mrt,
 		return -1;
 	}
 
+	/* Complete the pending checksum of an encapsulated packet, as for
+	 * a packet sent through an ipip device. This may reallocate the
+	 * head: no pointer into it is used after this point.
+	 */
+	if ((flags & VIFF_TUNNEL) && skb->encapsulation &&
+	    skb->ip_summed == CHECKSUM_PARTIAL &&
+	    skb_csum_hwoffload_help(skb, 0)) {
+		ip_rt_put(rt);
+		return -1;
+	}
+
 	WRITE_ONCE(vif->pkt_out, vif->pkt_out + 1);
 	WRITE_ONCE(vif->bytes_out, vif->bytes_out + skb->len);
 
@@ -1995,7 +2011,7 @@ static int ipmr_prepare_xmit(struct net *net, struct mr_table *mrt,
 	/* FIXME: forward and output firewalls used to be called here.
 	 * What do we do with netfilter? -- RR
 	 */
-	if (vif->flags & VIFF_TUNNEL) {
+	if (flags & VIFF_TUNNEL) {
 		ip_encap(net, skb, vif->local, vif->remote);
 		/* FIXME: extra output firewall step used to be here. --RR */
 		DEV_STATS_INC(vif_dev, tx_packets);
@@ -2005,15 +2021,49 @@ static int ipmr_prepare_xmit(struct net *net, struct mr_table *mrt,
 	return 0;
 }
 
+/* ip_encap() describes its IPIP header with the inner header offsets of
+ * the skb, which an encapsulated packet already uses for its own tunnel.
+ * An ipip device offers no tunnel offloads, so validate_xmit_skb()
+ * segments such a GSO packet before ipip_tunnel_xmit() adds the header.
+ * Do the same for a tunnel vif.
+ */
+static bool ipmr_needs_segment(const struct sk_buff *skb, unsigned short flags)
+{
+	return (flags & VIFF_TUNNEL) && skb->encapsulation && skb_is_gso(skb);
+}
+
+static struct sk_buff *ipmr_segment(struct sk_buff *skb)
+{
+	struct sk_buff *segs = skb_gso_segment(skb, 0);
+
+	if (IS_ERR_OR_NULL(segs)) {
+		kfree_skb(skb);
+		return NULL;
+	}
+	consume_skb(skb);
+	return segs;
+}
+
 static void ipmr_queue_fwd_xmit(struct net *net, struct mr_table *mrt,
 				int in_vifi, struct sk_buff *skb, int vifi)
 {
+	unsigned short flags = READ_ONCE(mrt->vif_table[vifi].flags);
+	struct sk_buff *segs, *next;
 	struct rtable *rt;
 
 	if (ipmr_forward_offloaded(skb, mrt, in_vifi, vifi))
 		goto out_free;
 
-	if (ipmr_prepare_xmit(net, mrt, skb, vifi))
+	if (ipmr_needs_segment(skb, flags)) {
+		segs = ipmr_segment(skb);
+		skb_list_walk_safe(segs, skb, next) {
+			skb_mark_not_on_list(skb);
+			ipmr_queue_fwd_xmit(net, mrt, in_vifi, skb, vifi);
+		}
+		return;
+	}
+
+	if (ipmr_prepare_xmit(net, mrt, skb, vifi, flags))
 		goto out_free;
 
 	rt = skb_rtable(skb);
@@ -2042,7 +2092,19 @@ static void ipmr_queue_fwd_xmit(struct net *net, struct mr_table *mrt,
 static void ipmr_queue_output_xmit(struct net *net, struct mr_table *mrt,
 				   struct sk_buff *skb, int vifi)
 {
-	if (ipmr_prepare_xmit(net, mrt, skb, vifi))
+	unsigned short flags = READ_ONCE(mrt->vif_table[vifi].flags);
+	struct sk_buff *segs, *next;
+
+	if (ipmr_needs_segment(skb, flags)) {
+		segs = ipmr_segment(skb);
+		skb_list_walk_safe(segs, skb, next) {
+			skb_mark_not_on_list(skb);
+			ipmr_queue_output_xmit(net, mrt, skb, vifi);
+		}
+		return;
+	}
+
+	if (ipmr_prepare_xmit(net, mrt, skb, vifi, flags))
 		goto out_free;
 
 	ip_mc_output(net, NULL, skb);
-- 
2.53.0

