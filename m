Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880677;
	b=YnA0jnYNNLr4ZYTZA88CCYrKUY4wtW0BRhzQ3X8SJtjRNzxtL0LLZSNCcQ2kTOPnC9br
	 qQcpw4DJDxBC9fzCbtk6gke2mgbU35yR8uR3TzMZl0pRvcYLHc25+DfblBK24dMSmmXe/
	 DBftGtpIAXRzPgjUshft7kvbONJ1ux//qB288i3LaKSlxo73oh5xkp+uGPd4bvSkd12l0
	 3ZzevCpzMZy8RVOxSOQJ/CU91T6FLeo4WfKWrs9zpllszJhRurenIzBVGXsby4fGtaSxg
	 InLfQWlz05mjHHl9wEe9MDz1ewZhFLzWe3Jj2zo/5+3fBZR6l2QyT3FfqvaoPZibjfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880677;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Subject:To:Cc:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OfoRt0EWzbAd8XLY+jeTFAbS4FV9Zve/Og6Juk0J6BE=;
	b=gZe2CsR2s9VkKAyrPMFHLiWZ+vadBUVx5gtOu4z4yNyrfWhvDDRVdq5dYi6Cw5mjO50E
	 XiEqMd5xmY9YMcKc6IhiGJktxN6H2HcbpXjjSRiZpMzzO+9zSFn7z8FGnOIakgCNc3Q2/
	 2OPltDkAtEzCEyPwmT7DfYjPtxbCosFBD6N5ckIHuSfPH3TRyf7Kwp4DagZ01Wdg+5u6b
	 qLb37R5uJHM5/6+HqbZxw+BxXeWcZR6ZhT3Uz3TbeGZq9RojlykY1JEYrGL4xMCB8cYzo
	 khc7TrzWz6NbCZWapnWwTojR22cbesRxSCQmUbQ98RsUUiYhfflzqP76TWWcBs8r+jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=unpNXJyA;
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EB3606A686
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 09:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44EB3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=unpNXJyA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798880666; bh=OfoRt0EWzbAd8XLY+jeTFAbS4FV9Zve/Og6Juk0J6BE=;
	h=From:Subject:To:Cc:Date;
	b=unpNXJyAeZUprNlXmnRyJ3VsqtGECJQVXdlusG8soUFtJoYgKn8EL4BnQZeAkhtkg
	 HFpGPJKXsVwQORRs1wyKqVlIe9F1XfnKkOkZYLgc09cKoicilG+MNRsLoQQoZjfuAH
	 q46vDnrgIg7oujxQ8EWiQ36n3uvVeL+XFT6Rbd44=
Received: from martis.localdomain ([2409:8a0c:227:5940:8be7:938d:3733:102d])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 111ADE39; Sat, 02 Jan 2027 17:04:17 +0800
X-QQ-mid: xmsmtpt1798880657txwsx2y6m
Message-ID: <tencent_FD49A520F18FC9E58B621E7098ED7F56B608@qq.com>
X-QQ-XMAILINFO: MOnz+xTS1+9i0PqINEHPEki0vLrcxFDTMhlDTbnbROyDD5MRIowsIUqd70Mw0y
	 5qY+/JCePlPWebaEkdaCl7iGs/r0Z6Bx9CbKizbPtSlW14qOsDD4kl2RYHDUsuS71cn9zkyRUjvu
	 FREkC/PP/GSZlrR4E/OED2Bi9uKld02h1V3r9EjRLEhfUpJtwyZiwhdFVp9ibvGRbW6VCHhf5/vM
	 0O4O9HJhLG5nlSqJCWTQrx8jzo0hKhWp/djwfdtsFrcBc1VMok4om3z6WofiIq0qF7APV7PAhVW5
	 p+VYmygpwb/zoTOlMjZwaguJLXKxq9iE5s/vy1g3ZdsQn0aoeJDEVmbqXrNCnP/C3bGYOZWs1FzZ
	 tdR26OLV8Xk2Bh6YqpiMK3FDN3IuRm6/STUtI4sEV6KYXaTEWG00+cWXvmbAutD4wcgPLQbSHVJl
	 hPKccC4uC6By40wKfigpPs9dKRq1dHXmcJyOa3WE9SL3gjAXh8rwc4G++dsisi05FcWF9vGU4Xlq
	 +Iddf26Ae/eaDK7wwnqrmSaLjO1YRfh3HUoZ+7PO8xMprDlJlEcftY9JylUuRA0U7X5qIw9MsuLy
	 Ub0hJFywpunUi5nNVhaTntkNybvgh+stJkOo17K8GiTpAButiI0o3fRP1QupWDXqyxHTOBHlu49A
	 HVj2rPqT8sxRfw7L3S2kiF2xhRZU7iq64mYN4VzDOdlywIyDc3gX9dUvXMpnGDjiVBoKGptmqoXJ
	 EoYkcuqMMH5s7c5nRmSV56dbAN5YTTjQ4E5D1j3A2nWtSVcZjnqWF3IP4SovTAukZYyM+EutG0QC
	 oIR+VlRbOHZJNfmPOFLmN4qikWyhnZzTP1RAB2SdXw/IZBAPEqQoWbrzazks9zcKUU5quSU4Rbjg
	 nTR13fGrFDXVKA5Gv1COr6gsnM3B7113ytRtv4tPqzRWsypoBy5qyQusMUlRfVgjL7ZcDCLw1z2A
	 ZYhXgRpW6DDh8GhtnG3WjjPY1EQ8gUhb8dQT7krKwNnUaFANeyq74XO2ZDY4Lfvn7aXoa0UtM6a1
	 2AcMZLCjkkFnjoqinsUjAiGKHaqshdioa4pxoNtv5hYBVkhdnBsodZqfBFKVgHrYqE81fdRFAz1f
	 esP4VDGAburu+Rmq25BvIi/RqAFA==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Haoxiang Lin <1328216639@qq.com>
Subject: [PATCH net v3] ip6_tunnel: validate inner protocol before copying
 DSCP
To: netdev@vger.kernel.org,
    David Ahern <dsahern@kernel.org>,
    Ido Schimmel <idosch@nvidia.com>,
    David S. Miller <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>
Cc: Tom Herbert <tom@herbertland.com>,
    Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Date: Sat, 02 Jan 2027 04:04:17 -0500
X-OQ-MSGID: <179888065720.8276.8872008008388515058@qq.com>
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

On ip6gretap and ip6erspan devices with IP6_TNL_F_RCV_DSCP_COPY ("dscp
inherit") enabled, normal traffic can be corrupted. ip6_tnl_rcv()
selects ip6ip6_dscp_ecn_decapsulate() for every tunnel protocol other
than ETH_P_IP, including ETH_P_TEB and ERSPAN, and that helper calls
ipv6_copy_dscp() on ipv6_hdr(skb) without checking the inner protocol.
For inner IPv4 packets this overwrites the IHL nibble and the upper
bits of the TOS byte and leaves the IPv4 checksum stale; with an outer
DSCP of 0 the IHL becomes 0. With an outer traffic class of 0xb8, the
same write also corrupts other inner protocols, for example ARP, whose
hardware type 0x0001 becomes 0x0b81, and VLAN-tagged frames.

In addition, for a non-IP inner protocol on an L3 tunnel such as
ip6gre, skb_vlan_inet_prepare() does not ensure that an inner IP header
is present, so copying DSCP through an IP header pointer can write
outside the inner packet data. Similarly,
ip4ip6_dscp_ecn_decapsulate() calls ipv4_change_dsfield() on
ip_hdr(skb) without verifying that the inner protocol is IPv4.

Decide the DSCP copy from skb->protocol, which holds the tunnel
protocol for L3 tunnels and the inner EtherType after eth_type_trans()
for TEB/ERSPAN. Copy the DSCP with ipv4_change_dsfield() for ETH_P_IP
and with ipv6_copy_dscp() for ETH_P_IPV6, and leave any other inner
protocol unchanged. VLAN-tagged inner frames have skb->protocol set to
the VLAN EtherType and are therefore left unchanged as well; they
cannot be handled reliably here because eth_type_trans() pulls the
inner Ethernet header while skb->mac_len still describes the outer
frame, so the VLAN walk used by skb_protocol(skb, true) and
skb_vlan_inet_prepare() starts at the wrong offset.

Since the DSCP copy no longer depends on the tunnel protocol, merge
ip4ip6_dscp_ecn_decapsulate() and ip6ip6_dscp_ecn_decapsulate() into a
single ip6_tnl_dscp_ecn_decapsulate() and drop the helper selection in
ip6_tnl_rcv().

This closes the non-IP inner protocol gap left by commit 8d975c15c0cd
("ip6_tunnel: make sure to pull inner header in __ip6_tnl_rcv()") and
commit 81c734dae203 ("ip6_tunnel: use skb_vlan_inet_prepare() in
__ip6_tnl_rcv()").

The issue was found by manual code inspection assisted by AI/LLM
analysis of net/ipv6/ip6_tunnel.c while reviewing the ip6gre/ip6gretap
receive path with "dscp inherit". It was dynamically triggered in an
isolated x86-64 QEMU/KVM VM on a kernel whose net/ipv6/ip6_tunnel.c
matches upstream v7.3.9 (still present in v7.4): a crafted GRE packet
with a non-IP inner protocol sent to an ip6gre tunnel configured with
"dscp inherit" makes ipv6_copy_dscp() write outside the inner packet
data when no linear payload remains. The write lands inside the skb
head allocation, so the minimal trigger does not cause a kernel panic
or KASAN splat; the corrupted byte was confirmed at runtime via a
kprobe on gro_cells_receive() (data - head == end, len == 0, non-zero
flags byte).

Fixes: 0d3c703a9d17 ("ipv6: Cleanup IPv6 tunnel receive path")
Suggested-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Co-developed-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Haoxiang Lin <1328216639@qq.com>
---
v3: https://lore.kernel.org/netdev/tencent_EEBE943AC4BB26A32C5278386132FF71D80A@qq.com/
    Commit message: start with the corruption of normal traffic on
    ip6gretap/ip6erspan with "dscp inherit" (inner IPv4, and with an
    outer traffic class of 0xb8 also ARP and VLAN-tagged frames), then
    describe the out-of-bounds write for non-IP inner protocols
    (Haishuang Yan).
    Drop the redundant eth_type_vlan(skb->protocol) check, since the
    switch only handles ETH_P_IP and ETH_P_IPV6 (Haishuang Yan).
    Merge ip4ip6_dscp_ecn_decapsulate() and
    ip6ip6_dscp_ecn_decapsulate() into one function and remove the
    helper selection from ip6_tnl_rcv() (Haishuang Yan).

v2: https://lore.kernel.org/netdev/tencent_EDDB8B52D7789EE4DFC50F8F36CCEDBF6107@qq.com/
    Decide which DSCP copy to perform from skb->protocol instead of
    skb_protocol(skb, true), and handle both inner IPv4 and inner IPv6,
    so that "dscp inherit" works for untagged inner IPv4 on ip6gretap
    and ip6erspan (Sashiko review, Medium).
    Skip the DSCP copy for VLAN-tagged inner frames, for which
    skb->mac_len does not describe the inner Ethernet header and the
    VLAN walk is unreliable (Sashiko review, High).
    Commit message: describe the effect on inner IPv4 on
    ip6gretap/ip6erspan and the VLAN-tagged case, and add how the issue
    was found and that it was triggered (Sashiko review, Low; netdev-bot).
    Cc Tom Herbert, the author of the commit in the Fixes: tag.

Note: AI assistance was used during problem analysis and draft preparation;
all code changes and commit text were reviewed by the authors.

 net/ipv6/ip6_tunnel.c | 53 ++++++++++++++++++++-----------------------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index d743904425f81..325ee21cd7dc5 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -722,24 +722,29 @@ mplsip6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 	return err;
 }
 
-static int ip4ip6_dscp_ecn_decapsulate(const struct ip6_tnl *t,
-				       const struct ipv6hdr *ipv6h,
-				       struct sk_buff *skb)
+/* Copy the outer DSCP to the inner IP header for "dscp inherit" and
+ * decapsulate ECN. The inner protocol is not known from the tunnel
+ * protocol for TEB/ERSPAN, so decide from skb->protocol, which holds the
+ * tunnel protocol for L3 tunnels and the inner EtherType after
+ * eth_type_trans() for TEB/ERSPAN. Anything other than IPv4 or IPv6,
+ * including VLAN-tagged frames, is left unchanged.
+ */
+static int ip6_tnl_dscp_ecn_decapsulate(const struct ip6_tnl *t,
+					const struct ipv6hdr *ipv6h,
+					struct sk_buff *skb)
 {
-	__u8 dsfield = ipv6_get_dsfield(ipv6h) & ~INET_ECN_MASK;
-
-	if (t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY)
-		ipv4_change_dsfield(ip_hdr(skb), INET_ECN_MASK, dsfield);
-
-	return IP6_ECN_decapsulate(ipv6h, skb);
-}
+	if (t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY) {
+		__u8 dsfield = ipv6_get_dsfield(ipv6h) & ~INET_ECN_MASK;
 
-static int ip6ip6_dscp_ecn_decapsulate(const struct ip6_tnl *t,
-				       const struct ipv6hdr *ipv6h,
-				       struct sk_buff *skb)
-{
-	if (t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY)
-		ipv6_copy_dscp(ipv6_get_dsfield(ipv6h), ipv6_hdr(skb));
+		switch (skb->protocol) {
+		case htons(ETH_P_IP):
+			ipv4_change_dsfield(ip_hdr(skb), INET_ECN_MASK, dsfield);
+			break;
+		case htons(ETH_P_IPV6):
+			ipv6_copy_dscp(ipv6_get_dsfield(ipv6h), ipv6_hdr(skb));
+			break;
+		}
+	}
 
 	return IP6_ECN_decapsulate(ipv6h, skb);
 }
@@ -918,16 +923,8 @@ int ip6_tnl_rcv(struct ip6_tnl *t, struct sk_buff *skb,
 		struct metadata_dst *tun_dst,
 		bool log_ecn_err)
 {
-	int (*dscp_ecn_decapsulate)(const struct ip6_tnl *t,
-				    const struct ipv6hdr *ipv6h,
-				    struct sk_buff *skb);
-
-	dscp_ecn_decapsulate = ip6ip6_dscp_ecn_decapsulate;
-	if (tpi->proto == htons(ETH_P_IP))
-		dscp_ecn_decapsulate = ip4ip6_dscp_ecn_decapsulate;
-
-	return __ip6_tnl_rcv(t, skb, tpi, tun_dst, dscp_ecn_decapsulate,
-			     log_ecn_err);
+	return __ip6_tnl_rcv(t, skb, tpi, tun_dst,
+			     ip6_tnl_dscp_ecn_decapsulate, log_ecn_err);
 }
 EXPORT_SYMBOL(ip6_tnl_rcv);
 
@@ -1006,13 +1003,13 @@ static int ipxip6_rcv(struct sk_buff *skb, u8 ipproto,
 static int ip4ip6_rcv(struct sk_buff *skb)
 {
 	return ipxip6_rcv(skb, IPPROTO_IPIP, &tpi_v4,
-			  ip4ip6_dscp_ecn_decapsulate);
+			  ip6_tnl_dscp_ecn_decapsulate);
 }
 
 static int ip6ip6_rcv(struct sk_buff *skb)
 {
 	return ipxip6_rcv(skb, IPPROTO_IPV6, &tpi_v6,
-			  ip6ip6_dscp_ecn_decapsulate);
+			  ip6_tnl_dscp_ecn_decapsulate);
 }
 
 static int mplsip6_rcv(struct sk_buff *skb)
-- 
2.47.3

