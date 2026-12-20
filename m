Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783174;
	b=WK41ke0/zuauii14Oo0WksrJLRK3Opc8rg9wrkTe8HPRUEhJIX0K6D2Fck/owd2AcXyN
	 1yHTeCayVCuLV8eZu33wZSxgHkIRBn4fy8A/SaY2g1aRXwckBrfGwINswXu+KcnWlVpwG
	 caYE/PYYBP46q8Y0VJrrZjy1dRJCli2miKWzn/Le9Z2YELF+LOpRoEY8oPQIj2UmDnwNK
	 038Qp9RoYUiBDAaUBY1lut73MlJlbUqzEM1o/jBgcEd22Dz+evrKOA/PuG+weeCFfwVc8
	 Nxuiwa93+omfIKyPeKNl5cXd7IgCIbSD+ap2BTFvn6SU+jqCTPeObPbgVv3beAYoIRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dEeRuagjGnx2tPJ353dBfRXFCAiMDAvG3NlnlC4ezN0=;
	b=Pe9aWeVJm4dUs5H4ifcug3IVI8wM25JbHua4axdbKqA7qK+CI8sLks7/keX5qSZPW0bH
	 mO5uLSG1qwM1HSskklotqUMAB01Bcs50T4ofTQjOR7O1dDSgrZ7INO/i42AXTbvl0FdPn
	 fCPUB6I4Tq6KwGJYz0eA/Huvvzcs80jiKFGmHkoz+QvBX57fcLby7lZX/mKa6Ase17460
	 siO4bQ043ElWMTI2ZO6XM31UloqTr2hG7BR6AffOUrtfBpDU8x8g5pXPWLF8COn+Z0boW
	 HovgOZ4wLJRtZ6b576pJOFmxZIzvHfu+HIZzYMb8DA0z8dD6E+MK5GSQl2fUoSzUyNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1Lpefy3;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A41606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1Lpefy3
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so203733eec.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783173; x=1798387973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEeRuagjGnx2tPJ353dBfRXFCAiMDAvG3NlnlC4ezN0=;
        b=c1Lpefy3tsu8DOyPunBS4xUrmUt2b1DAO5x+DmMcbfOpYDVmpHOTFdTcl257f9KP7G
         cPX/8d5mXEYoiwmHDYXOgB3FoXsK6DjQb6+V2FJwe4CRHsIo0sxKVv0XzW/3cvjRtmv8
         0n7ZnnUdAg1AMVwZ2SG7QWM/8t3cJMEgEXPswuzhXf0ltFqYMFs0oP9Jl8zqyJKJiuE7
         7Poif5l+y5D6Ql5hVlID/LQ/72XT1P9OyyweLxc3WAApU+ZJW6QWopHhSBtdTuuDpj9t
         Jw6dS4WVPDpNgvXxEgFJlb/ByZLLQK/gBd7db/rXeqxo3Uu+7J3KVh8zgpc+s8pHy8G1
         301Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783173; x=1798387973;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEeRuagjGnx2tPJ353dBfRXFCAiMDAvG3NlnlC4ezN0=;
        b=gxqRd/1iDkoSZF/j1vWfRjy/vpGS0C3FH0WEAKgpRn1vHec568UaMwoL4IaAL8mtH0
         9fgLtVXMZ9pEi9t5i5/Ra1L51K2szNbJwYR6eN7HH2u1dsWDlV49EuQYIFh1gJBcbYAT
         sxYExtEiQ2Hjc/MG/fzqb72e0TOjw88hE9Gf+RRZNbi4XPyFDhH2vdUTqmcIY2ZJIEcI
         nLkN12x8usPXJIBsgdIWWlwc+MxA2mEk4KLsc5OIjIoPitoGwrnk5UkloPUI9d5oFZS2
         dDPA1RXnVJm3UKbfFeCrx3M0gDATPkAIJsQB39JQmIBweF9pcOccHHIdjLAzN2I32uvH
         ehKQ==
X-Gm-Message-State: AB4q+uEW7UbIJw87ae4pPpWGCZcYVh85CjAabohfCHIJaPkHCzdzJNRv
	2diTGKue9LoHgcZvGb0hi10lyHhpC1Gr4DmHYdcgFC9J2G2UZEJiEOM7
X-Gm-Gg: AZFdTZf3/6PlNTK1V0bkcJPCm5P+ZpyvPucvFv/RhyDLPRm1OiECB9tt/6+jDXhmjvn
	JvtqOkmHruGLdDyzva/JFAlzsQ8xwwr4VTvuMtxU4CzIuLjF/1mnijBnMO+qMvgml2Q8eXtB3L8
	2wrIJ7b/jK4AeahJ/+cn9Wn+lFaeFb3dx1ttL/H2EuBC/y9PaW1kU5wEX12oN3v6NODz8nGFJPf
	S8dw+q+PTCkUYP0zdWFBmei5IfLFgAnd95QYGMcOft0BYxg/+a3wmdbmtBx5cpKlSq682vptBK6
	kgVi3kib9neM7peTl6DfrKZklpokjCtWcYSVWi6ii0TKsA7riwEEc3Xp7gDCZCwBox4K8mTx3AS
	Z5Y4dK06VANpTbZj9f0JDY0R7jsFddcJbe33obnVfkZmpDgkkhvjJ7cswf1GAjDRgnogU/KoP8y
	J5me/VTrIIBg3u3dkFpeeCX2PL5DNSVlIukGgXuPL9EIxnS99ZA2Yp5aPOeyL4AQp9yYNx9Y9Zl
	n5+qRptnmFeZTZVPeAJh3iwabYQZaeS4RP5d3NqY5duNXh2WzC/lMRH5jgWSHrqVtmj3v229vAs
	SdGmGJArrzhGbptOo05ejUDmJt/pgIqjfAYesJhGU0SaggDKRMvuKPs4nOjiFLaMecR6jyp/4Un
	3ExO8nPekLgtp+KnJlHMJ1aw=
X-Received: by 2002:a05:7022:ea24:b0:1bb:de30:194b with SMTP id a92af1059eb24-1c14ff01c7cmr5900636c88.13.1797783172889;
        Sun, 20 Dec 2026 08:12:52 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm15803767c88.12.2026.12.20.08.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:12:52 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+388b6aaeaf83499b@bugs.sh
Subject: [PATCH net] net: neighbour: reject invalid skb network offset before __skb_pull()
Date: Sun, 20 Dec 2026 05:27:02 -0800
Message-ID: <20261220132659.75794-4-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

neigh_resolve_output() and neigh_connected_output() pass
skb_network_offset(skb), a signed int, directly to __skb_pull(), which
takes an unsigned int length. When LL_RESERVED_SPACE(dev) exceeds
U16_MAX (for example on a netkit device created with
IFLA_NETKIT_HEADROOM = 65535 under userns CAP_NET_ADMIN),
skb_reset_network_header() truncates the 16-bit skb->network_header
offset, leaving skb_network_offset(skb) negative (-65536). __skb_pull()
converts that to 0xffff0000 and moves skb->data ~4 GiB past skb->head
before dev_hard_header() writes the link-layer header out of bounds:

  BUG: unable to handle page fault for address: ffffed1040930001
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:eth_header (net/ethernet/eth.c:86)
  Call Trace:
   neigh_resolve_output (net/core/neighbour.c:1632)
   ip_finish_output2 (include/net/neighbour.h:554 net/ipv4/ip_output.c:236)
   ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
   ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4/ip_output.c:1536)
   udp_send_skb (net/ipv4/udp.c:1212)
   udp_sendmsg (net/ipv4/udp.c:1494)
   __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Validate that skb_network_header(skb) lies within the linear data region
before pulling in neigh_resolve_output() and neigh_connected_output(),
dropping malformed skbs with -EINVAL and SKB_DROP_REASON_NEIGH_HH_FILLFAIL
(device paths that allow oversized headroom need their own fixes). Found
with LLM-assisted review, reproduced on an unmodified kernel in QEMU, and
tested against IPv4/IPv6 reproducers and tools/testing/selftests/net
neighbour and FIB selftests.

Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Cc: stable@vger.kernel.org
Reported-by: <co+388b6aaeaf83499b@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 net/core/neighbour.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/net/core/neighbour.c b/net/core/neighbour.c
index ae2db3912454..fe6e485f709c 100644
--- a/net/core/neighbour.c
+++ b/net/core/neighbour.c
@@ -1614,10 +1614,22 @@ static void neigh_hh_init(struct neighbour *n)
 
 /* Slow and careful. */
 
+static bool neigh_network_offset_valid(const struct sk_buff *skb)
+{
+	const unsigned char *nh = skb_network_header(skb);
+
+	return skb->data >= skb->head && nh >= skb->data &&
+	       nh <= skb_end_pointer(skb) && skb->len >= skb->data_len &&
+	       (size_t)(nh - skb->data) <= skb_headlen(skb);
+}
+
 int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
 {
 	int rc = 0;
 
+	if (unlikely(!neigh_network_offset_valid(skb)))
+		goto out_kfree_skb;
+
 	if (!neigh_event_send(neigh, skb)) {
 		int err;
 		struct net_device *dev = neigh->dev;
@@ -1627,6 +1639,8 @@ int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
 			neigh_hh_init(neigh);
 
 		do {
+			if (unlikely(!neigh_network_offset_valid(skb)))
+				goto out_kfree_skb;
 			__skb_pull(skb, skb_network_offset(skb));
 			seq = read_seqbegin(&neigh->ha_lock);
 			err = dev_hard_header(skb, dev, ntohs(skb->protocol),
@@ -1655,6 +1669,10 @@ int neigh_connected_output(struct neighbour *neigh, struct sk_buff *skb)
 	int err;
 
 	do {
+		if (unlikely(!neigh_network_offset_valid(skb))) {
+			err = -EINVAL;
+			break;
+		}
 		__skb_pull(skb, skb_network_offset(skb));
 		seq = read_seqbegin(&neigh->ha_lock);
 		err = dev_hard_header(skb, dev, ntohs(skb->protocol),

base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
-- 
2.56.1

