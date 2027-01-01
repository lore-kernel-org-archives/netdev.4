Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788716;
	b=2uEkpO2W9K265+b1lslpRDZW/z5j91f+xt/C2/G+c8FcMnCaw2wGdvSkL4MoXFUWfaEN
	 O3dBhX3XUJLNaxgSecml2dzRHU0jLgOctFp2qoTqhkVmVqsxuPbu4V832hw7OfGi1XRCG
	 OmLP+4MtPnnoNWQ+hQuI8hr7xn4A8HSFePKpem0QNWv11ttzMqQ7ZIVb2N9Q08Sb5tpq8
	 iXH127wUyWlq20VKpc6kaOLrhuq1/dRc10YJSeNC3K9h1vNbuvAqA9L2AgxSChD6G8lR5
	 BeSjwx3V3Rf0kUtSb7W0qUCKkd5Xm4shbALT6I3NWKFDB4aklv2FLzHBnT0TQ27AI/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788716;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Subject:To:Cc:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i+JFJtxbdAUip1LfZdHf0adgh+gKzgZrGPxFynn6cxE=;
	b=Uyzw2RJ/hUlPUHIoMuPaWuIqlWT8vN/DtaA9kRAbCGg9lHDtOYChKtq8lbQuJGJF9GPf
	 ZsJDsKWVoa/2EXscC4IUvYeYYfcYqlyvxrD3YNdExwM14olktdUv3Ek8uWumYKRNEOW6Y
	 Snq4nA7+bjITN/acZMk7kp6XPJTdqccCs8PHzs1uNb1HtBPS+VQUbQCV3ITwAUfifxaeO
	 67UeO2r2BASu+9LqywYxJh7vUdYcyZAldB/kh4LnrGXl+2n2N+d1QzoPOegMwlk1DOhr0
	 Kfh62oY7mpOrPoATI79Ns8mCv4Ouxg8KHwkblxNzvWTdTNWq5Cex9euWMELOWQNcUKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=PuQLX0AD;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD58606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 07:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD58606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=PuQLX0AD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798788703; bh=i+JFJtxbdAUip1LfZdHf0adgh+gKzgZrGPxFynn6cxE=;
	h=From:Subject:To:Cc:Date;
	b=PuQLX0ADpLGhsemIbpV6d3Pd6UQk2N0z1u2FJmnAiBJXyvWn4+zHv2E/PUr28TBX0
	 P8r5FE3HB4iuu05xL8YVe3YRkAT8DtLpJBdQP0kIiwxUVIRgtc6kdBFtP2gWh0i8Xz
	 FnkQXumVKca5sdlX1b4gYNdq0PGK8KzIHxTwZKSM=
Received: from martis.localdomain ([211.93.248.203])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 7E582A8E; Fri, 01 Jan 2027 15:31:37 +0800
X-QQ-mid: xmsmtpt1798788697tvb0yjzi2
Message-ID: <tencent_EEBE943AC4BB26A32C5278386132FF71D80A@qq.com>
X-QQ-XMAILINFO: N8xf3Kn/xs1HgZ8jBx0OPrfSCaiLLlH5yafJ56XvqeRpWZ+qdHQ9CD5LckBWe7
	 O58BEn1lNRwQyBzH/eUuF4eIAyDx/BSBF31IDT0OrQtQ2ED/3Xwp1idKHYFENuDs3SF+kaNpBNer
	 x21Uuf8oL98RQcgMb4F7DrFZU85whi/V/6CdsCFBoV0ussmGCRWJCwjwB9Wn0287NE4JWNx55h0N
	 unFe+FONVy507m0Sy4MnJ+j0vLOrv/YlawCCWvusozCgf7GkdRm4DSDb7hoS8orF0Xu9QFUe/yBy
	 pApU6FpSiNFvjFtozUgh6jIpL9/u5BpysNnavMxD9FSxKd5m+4mAJM89Zqjhb/Wij2+Zvgl2BQdH
	 v3sIE6M2W5yZqK4AnNYwnco+esvxi3XSRZ/Erxu+0NKLce7w3Vg5F7rG+gRLfxjNvBa793UN01mN
	 Dx8V+gkEmJM14TUFdK0P0cNtMEELxlfJqD+lNFRM8Ixf8Q8K0w0lt4iyr8ItYkS/X2DHuRcr5F2I
	 fThtwDOvjd/Jx8kz+TBdgMFYK4NW1+MfPAzP7QeLAw6ZVCrgiRJI8vo3vdgAkj5723dhna93jojT
	 b4lP/O7JRzZfMu4BSAWK77nYkGaxK15tQtpXf6fXpflpr4S0sFGVtHGh43FQYPnKNplnIdZbcRJb
	 5IkQfIwzgO9TPtv3Bl663t7L/w4hd/yfYCby5gmSL77cCloZNvTbd6hkdNSlTe+j2vEOLL24IHiy
	 mLpuLAuPes/WGUAqmheTZ/8PXsbkIchellGhIVOBBGvIeKzcHLpFJyarYvpooDjb38+/r78Pdzro
	 LqIuGU5Mk2FO04t224A0QVwqhqLgzkj8YIm2Uv3shLWu8bSdXb75rGAdnd1mZNjlW4hJTqB3SNM0
	 ty/DATYwgB4e3KycBznbEgkTpdVMay5lNnwi0JU+NvheT+D0NjG7ZRwAx/3pn4LtFpfyF5MbD+Da
	 6GVPt3rvhsWf9csw/lIQ7zub68Dd2v1dgs7b6Y7z5slN+1squ2f+g7N26GG7eKyApazA0JyuJf7q
	 YtAGn7i6uoDObxPrW5PD75agfcm32mvDmVycjJORZYReV8BFTVeK7tlFCJKFiyQyymj4FWxGQmlo
	 uChMqq
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Haoxiang Lin <1328216639@qq.com>
Subject: [PATCH net v2] ip6_tunnel: validate inner protocol before copying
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
Cc: Tom Herbert <tom@herbertland.com>
Date: Fri, 01 Jan 2027 02:31:36 -0500
X-OQ-MSGID: <179878869693.26641.11693542088394977398@qq.com>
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

ip6_tnl_rcv() selects ip6ip6_dscp_ecn_decapsulate() for every tunnel
protocol other than ETH_P_IP, including ETH_P_TEB and ERSPAN used by
ip6gretap and ip6erspan. When a tunnel has IP6_TNL_F_RCV_DSCP_COPY
("dscp inherit") enabled, ip6ip6_dscp_ecn_decapsulate() calls
ipv6_copy_dscp() on ipv6_hdr(skb) without verifying that the inner
protocol is actually IPv6. Similarly, ip4ip6_dscp_ecn_decapsulate()
calls ipv4_change_dsfield() on ip_hdr(skb) without verifying that the
inner protocol is IPv4.

For a non-IP inner protocol, skb_vlan_inet_prepare() does not ensure
that an inner IP header is present. Copying DSCP through an IP header
pointer can therefore write outside the inner packet data.

The choice of helper from the tunnel protocol also matters for
ip6gretap and ip6erspan carrying IPv4. Before this change, "dscp
inherit" ran ipv6_copy_dscp() on the inner IPv4 header, which
overwrites the IHL nibble and the upper bits of the TOS byte and leaves
the IPv4 checksum stale; with an outer DSCP of 0 the IHL becomes 0.

VLAN-tagged inner frames on ip6gretap/ip6erspan need care as well.
eth_type_trans() pulls the inner Ethernet header, but skb->mac_len
still describes the outer frame, so the VLAN walk done by
skb_protocol(skb, true) and skb_vlan_inet_prepare() starts at the wrong
offset. Neither the protocol they return nor the network header
position can be relied on for such frames.

Decide the DSCP copy from skb->protocol, which holds the tunnel
protocol for L3 tunnels and the inner EtherType after eth_type_trans()
for TEB/ERSPAN, and handle both inner IPv4 and inner IPv6 in a common
helper used by both decapsulate functions. Skip the copy when
skb->protocol is a VLAN EtherType (ETH_P_8021Q or ETH_P_8021AD), since
the inner header cannot be located reliably in that case. As a result,
"dscp inherit" now works for untagged inner IPv4 on ip6gretap and
ip6erspan, while non-IP and VLAN-tagged inner frames are left
unchanged.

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
Co-developed-by: ShiRong Qu <qc_n3ep@outlook.com>
Signed-off-by: ShiRong Qu <qc_n3ep@outlook.com>
Signed-off-by: Haoxiang Lin <1328216639@qq.com>
---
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

 net/ipv6/ip6_tunnel.c | 40 ++++++++++++++++++++++++++++++++++------
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index d743904425f81..13a07f3e961f6 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -722,14 +722,43 @@ mplsip6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 	return err;
 }
 
-static int ip4ip6_dscp_ecn_decapsulate(const struct ip6_tnl *t,
-				       const struct ipv6hdr *ipv6h,
-				       struct sk_buff *skb)
+/* Copy the outer DSCP to the inner IP header for "dscp inherit".
+ *
+ * The helper is selected from the tunnel protocol, which for TEB and ERSPAN
+ * does not tell whether the inner packet is IPv4 or IPv6, so decide from
+ * skb->protocol. Do not use skb_protocol(skb, true) here: for VLAN-tagged
+ * inner frames on ARPHRD_ETHER tunnel devices, eth_type_trans() has pulled
+ * the inner Ethernet header while skb->mac_len still describes the outer
+ * frame, so the VLAN walk starts at the wrong offset and neither the
+ * returned protocol nor the network header set by skb_vlan_inet_prepare()
+ * can be trusted. skb->protocol itself is the inner EtherType, so skip such
+ * frames instead of writing at a wrong offset.
+ */
+static void ip6_tnl_dscp_copy(const struct ip6_tnl *t,
+			      const struct ipv6hdr *ipv6h,
+			      struct sk_buff *skb)
 {
 	__u8 dsfield = ipv6_get_dsfield(ipv6h) & ~INET_ECN_MASK;
 
-	if (t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY)
+	if (!(t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY) ||
+	    eth_type_vlan(skb->protocol))
+		return;
+
+	switch (skb->protocol) {
+	case htons(ETH_P_IP):
 		ipv4_change_dsfield(ip_hdr(skb), INET_ECN_MASK, dsfield);
+		break;
+	case htons(ETH_P_IPV6):
+		ipv6_copy_dscp(ipv6_get_dsfield(ipv6h), ipv6_hdr(skb));
+		break;
+	}
+}
+
+static int ip4ip6_dscp_ecn_decapsulate(const struct ip6_tnl *t,
+				       const struct ipv6hdr *ipv6h,
+				       struct sk_buff *skb)
+{
+	ip6_tnl_dscp_copy(t, ipv6h, skb);
 
 	return IP6_ECN_decapsulate(ipv6h, skb);
 }
@@ -738,8 +767,7 @@ static int ip6ip6_dscp_ecn_decapsulate(const struct ip6_tnl *t,
 				       const struct ipv6hdr *ipv6h,
 				       struct sk_buff *skb)
 {
-	if (t->parms.flags & IP6_TNL_F_RCV_DSCP_COPY)
-		ipv6_copy_dscp(ipv6_get_dsfield(ipv6h), ipv6_hdr(skb));
+	ip6_tnl_dscp_copy(t, ipv6h, skb);
 
 	return IP6_ECN_decapsulate(ipv6h, skb);
 }
-- 
2.47.3

