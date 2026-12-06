Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544315;
	b=k32dJNtxXmxFl5L9iFzl7QMyB7Q3ENZt/a/NRC7CQ8GPAkLporoy+RTVzhQi6nFf6Ke0
	 agsW9pxIpGxOBBZ88tmTrlPjJRzkOifAhPvTLDWOL2LO9No2/lmj9W69ZSQb9IOjOjfwO
	 olDEHcOLoZwKIK3O1GZAvE9N3j7xAH2I/cjk74lWUCoaKcNb0/TwXzzdskFqL+hNYrE24
	 Nlb5GWxhVHVW3/IzxUtEu92CmdrcKtFGAoxsrsl/GYiKg+XmRiCJPVVofIhj175PLR3lI
	 EtB32OVYUs8O0mPNgWIAFAOSjSleXxBBWUVmSF5qgANU1Id53NDL+1Wh42rqLeQClmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544315;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SZBQPcAt0nMNORu+3yTvgFsMw75kB6xfNy2fw5v3crA=;
	b=PBtkyUsmTF7TMA+KoC5wPFDyndjpv+O79fMuG/DengDfic/4ZQjEsef90XbJOjQckZKd
	 irLJ5STd6uHomUBBWj/0OVzWKqU/RVcFlGWvGh+/7Egi4M0A711ozbqBtQ+f59oINn6M1
	 aTy3oLZbTcpDAH1FAIeEe/cf06hv2/N2nHvaivNAiCql8jnB/WX+OSGCx592Wxh9Gqvie
	 7S+elViWm9pn2ZAGeTpw+R9pDgsAAh053f/cW4tYKtOa7t54E4z+a0ECDd/vbyVVR0L4S
	 qmxUEgjXu6ydxojjum+SFdKhjq3Yd3n30NlzkNViColLh97SXKbXy1zhaMhK7jqtifA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Vupn2SS7;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=V0gRjwMR;
	arc=none smtp.remote-ip=125.209.209.18
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4369C606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 08:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4369C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Vupn2SS7;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=V0gRjwMR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796544312;
	bh=kvllly8GD1/6T/qw7bIyM250VvZj+0JjmZIkbm07PMM=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Vupn2SS7xyOItdW79LppkG2gGkpYTZle8k7n3XQs9z3x85bQTrEmaMxj125UXdNFL
	 J46ybHhToBlnIXjAtoNibYUL4k0dM2mK6jr7IXSKlFkLV0e9hPXH2t+wDZcVPxwCTd
	 amoigYFo/Vjl06/KDnZPA2sTfDJM63gGGywPNbY6b2Z5CgAj7zHJ2kqiGHoem0xyF9
	 Dh9nlL1M8/aeIEHQ+X+HTuMs7eCIfY/AcGMvrT+fKDd+lTPLMMiXqREQ1EY58T3SRP
	 iRJ7acff2XXae8/kHs8M6Jq/BbY096cdxfQaYZj+bkTr4niMQmzVZXDAnsP90hLTa0
	 mZYUI0K+QG9xg==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id xz9PDX6WSDWmh2hJxoJ+dg
  for <netdev@vger.kernel.org>;
  Sun, 06 Dec 2026 08:05:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796544312; bh=kvllly8GD1/6T/qw7bIyM250VvZj+0JjmZIkbm07PMM=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=V0gRjwMRAP3ztKG1BoNBRgbNo1dB1vHQrm+FCfK48qa4NKDK/8PHXRNFqMov2ywJn
	 oOimUkvGS2k/swj5L0HZlss/vAkvm3rXNCb3pH6hfruu6QWrDMZej07gOUGMSi6O/N
	 E8+r7D2X5uCtgoa3s9bGJ6VbOLDwQBeBLEECTgCvLq46wemTOscGewWKZUFP5q2Plj
	 BD9PKNPuPXbmGdyn4Tu9rss+SZfEHZmZG3kilUapryXfK46coLyAr3QddfBIvW2EOA
	 YBuiEGJFoTID64e9cLq+obNNG8rCWnwqVLaqNUezVHn0kkwQ0xttUBiBkVjzjgu+Pr
	 qduSkn7IRtpDA==
X-Session-ID: N8v4XAQxRYeKgkcpTI4N7Q
X-Works-Send-Opt: wdbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAuqjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: eZKwFxMlFqJZ+HmwKxvw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id N8v4XAQxRYeKgkcpTI4N7Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 06 Dec 2026 08:05:11 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>,
	Ilya Maximets <i.maximets@ovn.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yi-Hung Wei <yihung.wei@gmail.com>,
	Pravin B Shelar <pshelar@ovn.org>,
	netdev@vger.kernel.org,
	dev@openvswitch.org
Subject: [PATCH net-next v2] net: openvswitch: read timeout identities with rcu_access_pointer()
Date: Sun,  6 Dec 2026 17:05:10 +0900
Message-ID: <179654229702.483753.11741678047883542912@skku.edu>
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

ovs_ct_copy_action() keeps the timeout policy of the action's conntrack
template only so that skb_nfct_cached() can compare it with the policy
of a later connection; the pointer is never dereferenced through this
copy. It is read with rcu_dereference() outside an RCU read-side
critical section, so adding a ct action with a timeout policy makes
lockdep complain:

  WARNING: suspicious RCU usage
  net/openvswitch/conntrack.c:1435 suspicious rcu_dereference_check() usage!
  Call Trace:
   ovs_ct_copy_action (net/openvswitch/conntrack.c:1435)
   __ovs_nla_copy_actions (net/openvswitch/flow_netlink.c:3478)
   ovs_nla_copy_actions (net/openvswitch/flow_netlink.c:3617)
   ovs_flow_cmd_new (net/openvswitch/datapath.c:1058)
   genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)

Use rcu_access_pointer() both when storing the identity and when comparing
it, and document that the stored pointer must not be dereferenced.

Fixes: 7177895154e6 ("openvswitch: Fix conntrack cache with timeout")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Target net-next, as requested by Ilya Maximets.
- Use rcu_access_pointer() for the comparison in skb_nfct_cached() too.
- Document that nf_ct_timeout is an identity token that must not be
  dereferenced.

v1: https://lore.kernel.org/all/179607207065.562302.3053229720477342352@skku.edu/
review reply: https://lore.kernel.org/all/179643157796.1720717.14959718985263131270@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype. It reproduces with
CONFIG_PROVE_RCU as any user in its own user and network namespace: a
conntrack timeout policy created through nfnetlink_cttimeout, an OVS
datapath, and a flow whose ct action names that policy. With the patch
lockdep stays quiet.

A reproducer is available on request.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5, with KASAN);
this version is against net-next.

 net/openvswitch/conntrack.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
index d3326edcabf7..1d7584b44229 100644
--- a/net/openvswitch/conntrack.c
+++ b/net/openvswitch/conntrack.c
@@ -71,6 +71,7 @@ struct ovs_conntrack_info {
 	struct md_mark mark;
 	struct md_labels labels;
 	char timeout[CTNL_TIMEOUT_NAME_MAX];
+	/* Identity token only; do not dereference. */
 	struct nf_ct_timeout *nf_ct_timeout;
 #if IS_ENABLED(CONFIG_NF_NAT)
 	struct nf_nat_range2 range;  /* Only present for SRC NAT and DST NAT. */
@@ -592,7 +593,7 @@ static bool skb_nfct_cached(struct net *net,
 
 		timeout_ext = nf_ct_timeout_find(ct);
 		if (!timeout_ext || info->nf_ct_timeout !=
-		    rcu_dereference(timeout_ext->timeout))
+		    rcu_access_pointer(timeout_ext->timeout))
 			return false;
 	}
 	/* Force conntrack entry direction to the current packet? */
@@ -1432,8 +1433,8 @@ int ovs_ct_copy_action(struct net *net, const struct nlattr *attr,
 				  "Failed to associated timeout policy '%s'",
 				  ct_info.timeout);
 		else
-			ct_info.nf_ct_timeout = rcu_dereference(
-				nf_ct_timeout_find(ct_info.ct)->timeout);
+			ct_info.nf_ct_timeout =
+				rcu_access_pointer(nf_ct_timeout_find(ct_info.ct)->timeout);
 
 	}
 
-- 
2.43.0

