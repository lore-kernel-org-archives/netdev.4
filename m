Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891817;
	b=jSuJydBC/77IO9KenOwfkB7W8gJOgZYKD4fvh72FnwhdrVj8LkIR+BIGrDq2B/6GiO6g
	 ZZe8tcbmVG3vLwpSXKQQF2gzIORgCmhUYg+uBw9Kh/6y+AY/AT6suXtrSOxAoh2snm3Bu
	 OY/mXf5yDnDXsRS3gOCmd1T3/5otqADUspbGFS0J3hrPTynXlP+QU7vrxaNh5H01M1h8J
	 j+5BCqSuTT7QV0MqnGDZvjKs8A6Nns791lQchjNSJSsVAo4Jxz9MLA6pC+xqi0jaEB5AS
	 lTiPPChsft9kse8LovoA3ioJio+0XBjS0U41An/b6aQJZYqxjCOFeaA1OSnWazTkN1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pcsbqydih8/+sKi2fvOuwH21Aqs9auxmGFYmoMGykBg=;
	b=LmX+orRN2sKiuoUVWBgIcQgM5uAkPZ3evZrM0E0ENQK1ZK0LQ/qEdsJKJYDNHZq1TxUw
	 2PQ7aQyCvyxWHhZ4No/O6zRytDL+TNCfUd1vl/qB0jrBSBp7nmna8bIXAzRE81zynp9GH
	 uSmOo92axhoxo6dbZ93Tx5HkuzAr32bUACkTEtyrZ4Wc/5Ekq83XQQoYs5S2FEUJHq6B3
	 xRG6AiDY3d2QCkGj4zgqHqiHD6CPu+qt88kY0uxVrZwc70cuoIs/VY3MJn3gBvnPik2aT
	 6C/4ywwUhN3N1+/Dav0GKVPg4LLm5pPBcmeRkzyC3jYiRttasCqwptR5IGAZS9ZD/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=02UnOSpi;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37365606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37365606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=02UnOSpi
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ac3fbf066so26754eec.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891816; x=1798496616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pcsbqydih8/+sKi2fvOuwH21Aqs9auxmGFYmoMGykBg=;
        b=02UnOSpisbzYEok2I4BHiPKswXi8YbiaSu9Lqe4OkiOp4wuix+fq8NFqiV8mBD01Bv
         EX+lr984cMVRXTG88qYcd6+S/LYG3jp0aYhjUcnfiRlQo/sP9hEmxQtrECkifzBTp23O
         a3h9Yi1aslZNJQn/xIbXf7kGOFdCNuZv1F3hx3VDmhhRtNQZIoxxr72le9fv2QYS/buS
         INEpLPpZYC7gSjABrmxcsn7qxtSZpcj1vzsuz0ByDWTSYtdLs/KT/xNAPuXLDePDpSeo
         coqM8K2B7DBDmFiCPb+WaSWybNlhztw5qW3jCeLK79jMEcEdC0RrhSWoOU0kesRUbmIR
         kEVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891816; x=1798496616;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pcsbqydih8/+sKi2fvOuwH21Aqs9auxmGFYmoMGykBg=;
        b=kMd5VZF647zvKbyJKSUcnKTcN9dbzwhBDMnBwYpgnvcsg+Iyf8f7vpTR865ZjUCtrc
         ke7PntEEzpsZR2slcLt3aWzWHNhwoMwSzsjk3aNJWPScLajJhuuWSRbFbmCbzvCDaXgs
         gS9vgqjhSwHWJL0Sk776yMXybrf4jbN0Q9x57jGXw7e80GZDXOuFfZnL9tlCLxlxxMu7
         cw4MWx7azB3hsfTMj/gzQBxMs2mEKj0FNrmbV7+6mdsYNSWX59zYHlED561LzB0RzNfq
         uEDYaHtOkBS8QrGq4MpARVuQvVkFWL2Yb04VPkKLGXoKwRUW3rxh8bL4YUEWoQZtIJCk
         44xA==
X-Gm-Message-State: AB4q+uFu1GJZ5PTiTJc3y2gF00XJXzmwsWZx8C/ibqNDy/Oov7uCjYPo
	vESPt8P8FeK9OA10QbVATxUiHSUJW/r67Ru+I1EHbXLXdmRmOKfDc3H1
X-Gm-Gg: AZFdTZdR1kt0anV5HNzqXWhepGtyIZ/42+HNGZLmFq+DmO6bB8Oetg5zyhUpt+GZI0i
	xPiKPHSdBL/QD32gCpN1FyIdSpmuyskZVzg/buucNZOuxpxqKS9SurG6x7Tvn7imRgOyLza+wIp
	tDx4kys9KJKKK3gJbXN53vYuAVfrye+YNuuss9iqHL6HXnshr65eniUil5kB9ER2u/PnGHzAE+M
	fqQFP+2XLmmv03hEnG/uuEUacwbnF1dusdbkVbo9bQeBX5q1WH+m/2+i0iccJHywBdMqRHWnlp1
	tr+4f+vP/IdjjiUuFKUZO+KrfTsgVZf3oWkOtzX/u2HoeSGk0Z6VvSkdoSRl/EDDX1OMpHbjjOe
	t8P1NT6f9lJOcOzRZNNwy9mnUltqMMknT7x1if4HlDp6s7fndrpKwFQxyE/MHMiajQX9ToTDaqE
	7IouqA6FZGWkAcVgma92xKiO45/MTU88CLL4EleI4o5XDLEyNqOg2YuNKRav0UZelI7jdJWuZoo
	LStUKja6UAkBKpJyGx3osFKTxkA+U8itiLwjf5R1gnfFESFhWuO54slxr4p63ncyFm6w76MPOKW
	7o2PR1wPpVtucNbLJu9243tBR9qAvVFRWbkHjiLOcDSLGE4F1CIZqjt2QWd8NIXTSLl8CxkZJP9
	9Z/6vps6wPNVsb8iQgV2vtTpoHV84H1r2psL5DbNW4Khjd96hvq2RGLj3
X-Received: by 2002:a05:7301:d196:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38b145b57bamr1182eec.0.1797891815961;
        Mon, 21 Dec 2026 14:23:35 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm27643671eec.14.2026.12.21.14.23.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:23:35 -0800 (PST)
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
Subject: [PATCH net v3 0/3] net/sched, openvswitch: fix skb state after conntrack defragmentation
Date: Tue, 22 Dec 2026 07:23:15 +0900
Message-ID: <20261221222319.9125-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

act_ct and the openvswitch conntrack action queue fragments under
IP_DEFRAG_CONNTRACK_IN + zone (IP6_DEFRAG_CONNTRACK_IN + zone for IPv6),
the same defrag user that the netfilter defrag hook uses in PRE_ROUTING
outside a bridge, so fragments of one datagram in the same family and
zone can share a queue across all three. The skb that completes a
datagram is turned into the head of that queue, so it comes back
carrying the state of the first fragment: its tc_at_ingress,
nf_skip_egress and tc_depth, its head and headroom, and its link-layer
header and mac_len. Both actions continue as if it were still the skb
they pulled.

Patch 1 makes act_ct restore tc_at_ingress, nf_skip_egress and tc_depth.
Without it, a mirred redirect in a filter of the egress device's root
qdisc gives the skb away and the qdisc enqueues the freed skb.

Patch 2 makes act_ct set mac_len from the reassembled skb and, when it
pulled a link-layer header, drop the packet unless the reassembled skb
has one of the same length to push back. That also drops a datagram
whose VLAN tag is in the payload of one fragment and offloaded on
another.

Patch 3 does the same for ovs_ct_execute(), also dropping a reassembled
skb that has no MAC header at all, with a new drop reason, and restores
the same fields as patch 1.

Not changed here, on purpose:
- A reassembled frame leaves with the first fragment's link-layer
  header, VLAN tags included, when it has the same length as the one
  that was pulled, as it did before. In openvswitch the flow key's L2
  fields still come from the fragment that completed the datagram.
- Other fields of the first fragment, such as mark and priority, stay on
  the reassembled skb, as with any IP reassembly.

Testing, in QEMU on KASAN + DEBUG_NET kernels built from net at
8092f60a2062 with and without the series:
- the v1 reproducer (IPv4 and IPv6): use-after-free without the series,
  clean with it;
- act_ct with mismatched fragment pairs (first fragment with a shorter
  or longer link-layer header, from a tap or tun device, or from an
  NBMA GRE device): skb_under_panic or a wrong link-layer header
  without the series, dropped with it; a first fragment sent on egress
  and completed on ingress before a mirred redirect leaves without an
  Ethernet header without the series and with one with it;
- act_ct in a RED early_drop qevent block followed by skbedit
  queue_mapping: with the series, netdev_xmit_skip_txqueue() is called
  as when both fragments go through clsact egress;
- openvswitch with the first fragment queued by act_ct on a tun or tap
  device or by nf_defrag_ipv6 after SRv6 End.DT6 decapsulation, with
  and without push_mpls: a wrong MAC header, or a skipped nft egress
  chain, without the series; dropped with the new reason, or the egress
  chain run, with it;
- datagrams whose fragments take the same path are forwarded as before;
- tc-testing actions/ct.json: 25/25 with the series;
- selftests/net/openvswitch/openvswitch.sh, full run: the same results
  with and without the series in my guest (ct and NAT pass; upcall,
  tunnel metadata, action_set, trunc, icmpv6 and psample fail);
  action_set, trunc and icmpv6 pass with the series when run on their
  own.

As in v1 and v2, I used an AI coding assistant to find the problem; it
also helped adjust Jamal's patches and write the changelogs.

Changes in v3:
- patch 1: also save and restore nf_skip_egress (Jamal) and tc_depth
  (sashiko); reword the testing paragraph, which claimed more than patch
  1 does on its own (sashiko)
- patch 2: instead of pushing back whatever link-layer header the
  reassembled skb has, drop the packet unless it has one of the pulled
  length, and set mac_len from it; this also covers a first fragment
  from an NBMA GRE device and a stale mac_len on ingress (sashiko); new
  subject
- patch 3: save and restore tc_at_ingress, nf_skip_egress (Jamal) and
  tc_depth; drop the packet whenever the reassembled skb has no MAC
  header, which happens when netfilter queued the first fragment after
  an SRv6 End.DT6 decapsulation (Ilya, see my reply to v2 3/3), or one
  of another length than the flow key's, with the drop reason renamed to
  OVS_DROP_FRAG_INVALID_MAC_HEADER; add Suggested-by: Ilya
- rebased on net 8092f60a2062

v2: https://lore.kernel.org/netdev/20261218102225.148646-1-z2ad0nam@gmail.com/
v1: https://lore.kernel.org/netdev/20261216082959.90885-1-z2ad0nam@gmail.com/

Sanghyun Park (3):
  net/sched: act_ct: restore tc_at_ingress and nf_skip_egress after
    defrag
  net/sched: act_ct: check the link-layer header after defragmentation
  net: openvswitch: conntrack: fix skb state after defragmentation

 net/openvswitch/conntrack.c | 30 ++++++++++++++++++++++++++++++
 net/openvswitch/drop.h      |  1 +
 net/sched/act_ct.c          | 23 +++++++++++++++++++++++
 3 files changed, 54 insertions(+)


base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.47.3

