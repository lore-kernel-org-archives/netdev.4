Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817704;
	b=ASdFZHRkvVblLpEeIAhr1WyFcTO0PTXQL7fWge3rpS3XCim81eQHjXPNX+275TrzOeMn
	 YWq4tcJ4aH3Bqs9SiBKsIR2YMx0Wd/NoStIujYV+5FL5CxIkXZBB8kjCFxMCs+kwE9Ax1
	 AmVTWoVysudPxe3e+4LIrO9yWAFVtqshGr8HSSFdv4EIXWKiiqzgwJIDqegDaL3qtg8S2
	 K39cRMkdBHgtXGPvA5VKo/pPyxEmDe6Wfv8A2h/DFvV7ZaS8O17GTVFFPwn8neSWdPNDq
	 fffMv3CcG+3UMAcL9XJ3veCbfI4ddNz0ENz/AQ3Y39MWbTKjUhV1lCJwFiZdtVRUc3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817704;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L7HdAPzlGrv1wK/DlRQa4wA+PNG3XRD+u7nsey9Xkc0=;
	b=e9xbmYxiNZqi+oeMzAlk0jBbjaPGnY7I6GXsItWmEIe+ia5beB08iJfYS99XnYZIKN9E
	 7U96lCpLpgmFy68qInVhI5Km98RuxMcyRmkxBi9edhxQCllZfVxs51MrY+VDALQNQ4wWJ
	 sAX4FszBWUuyFd6BGwU0Ww/RnKjY3dN2mYCC9ilaJz9/GM3Kw9QiDC9B583OW2fp8QMbI
	 10mvkKb52+/HNawmTVREZYp7/S4lCpdw1xHAqFmgxy7QGocB5NDo5KkyfWUH9lLnInann
	 weLu8AFyHfWOY+eGJEXkw6pifD5GvyxwRRcolmWJLTov4g0+66ZwUve/mdgNEyVNmug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiGaK6yS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75194606A685
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiGaK6yS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796817704;
	b=p6WXXqsc/QTS4YdmAt6yGzX2jXuUtoZOCvKgZca4Ojdy4H7aMv+b9Apzi9auZmGgHvJK
	 lykHbBXYK/rQNQzUh3GfoApNbGGJNdJWlzHsLe+Sr0wXFh9km6WWlYcCheh9iNUORn0FO
	 SH6WiuzTh9sTKPsxtjKkzFaB4IwTu6mtucTKqyRMykpHUOiFocgtNcsw9FgP8xSMLYRk3
	 nyYd/MVJrjK13OpBMoZR+r2ig1SkTgQcakphOikTru0a/q2P85FN+TFdMC5HSbgMTg56F
	 K1fq8Ciy/ex6m/billC0tI9zQtTB7OKje3/j2YiXU+eTV1CuiEVNxGG2gB4mGJru3bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796817704;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L7HdAPzlGrv1wK/DlRQa4wA+PNG3XRD+u7nsey9Xkc0=;
	b=Q4obOrMf7aCg1MHJFvmXfI7cBY6HyJ117CqyOMMFT6OxqZfagKYz9ZXyhIObldn15nlD
	 4BEgHBXA8K6OK2epp/4qG3xFGjSq46rFCqJVNngAG8jaoXkE27PiZEJ829kjZ/iblYxw9
	 69qNE5MbbEWtvryvEUclQRuXQmvNDQzFzFK4IEovAQTMBT8EQEY8wmKKyx4OUYZJIxS3t
	 ayggz+2UCIrZQc3l/zU5OVifVy+Swv8mZy2Mvbr4qIDkQ8kgdlEGBHdHzwcc9R++KIr6K
	 O4w3Np224tRLmu1YzC59dd0i4CwjZ0eePRyCNc1Z8gfSZxQw2Hd7laU/C6osvfXT4rw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9335B1F00A12;
	Wed,  9 Dec 2026 12:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817704;
	bh=L7HdAPzlGrv1wK/DlRQa4wA+PNG3XRD+u7nsey9Xkc0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fiGaK6ySk1/+UAMIP1bLFCB3VEebpHuAju/jJ/RPgNCn42kq7c4uvafRxkqjJAdlT
	 yCd6G5VCRqwqLYIaGCrNN/Y6bKXTlcImiGRGpfhVry5qcILgWf+Nh3OXlERLWMq8N4
	 d8vmdffCbG5exmg4kln82/Qw4pXdrnHKTbHrM2PPyNXtd7MHSivtvGBgaCV5650sRh
	 +gfaW4O4kXaOglN0eiq2D6c7glnl9WEJgakY9gQ0xHuVdj/j8wgLSeQVKum0KHEjJ9
	 iXSS0wrQ2vQBHTjEdEWaDRNyoi2qwG5T5iNTdzFe8xZ/dAfHfEaSoQIT7NjzutHbZO
	 R5uQHzrZB/AkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1610E518CD;
	Wed,  9 Dec 2026 12:01:43 +0000 (UTC)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-gro-tc-meta-v1-1-06e53a77c4ae@certik.com>
X-B4-Tracking: v=1; b=H4sIAK1BGWsC/yWM0QrCMBAEf6XcswdNoWL9FfHhkqxtRBPJpSKU/
 ruJPs6wOxspcoDSudso4x00pFjBHDpyi8QZHHxlGvrhaIZ+4jknLo6fKMKjG/0Ec/JihOrjlXE
 Ln1/tQhGFrn+pq73DldZpMysKtlmiW5pSRF9SenDztO9fREOidZQAAAA=
X-Change-ID: 20261209-gro-tc-meta-5c5d9e18da1a
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Tue, 08 Dec 2026 23:57:30 +0000
Subject: [PATCH net] net: gro: preserve TC CT and MRU metadata
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, jhs@mojatatu.com, 
 jiri@resnulli.us
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796817325; l=6994;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=IhCl9EH7PiHp71Finz0lNWhTSBeT7Ep7cJCsW4mzH7k=;
 b=/CkpRG4xXufO+rN8kAYsPvGnfpqOuyTXq3EHt3PFAyU77l+sGP4HL0IB9S7YJeyyF/RX5kroW
 aE+VY0N46DqAzFir0QBRIHX55UdXEAXQLbV55A3nnr4EagX9xme5DbX
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
Content-Transfer-Encoding: 7bit

From: Dickson Wu <dickson.wu@certik.com>

GRO and traffic control share skb->cb. The change that added
qdisc_skb_cb.pkt_segs placed tc_skb_cb.mru at bytes 38-39, where GRO
stores inner_network_offset. It also moved the post_ct bits into byte
30, where GRO stores flow and checksum flags. The CT bits already
overlapped GRO state before that change; it altered which GRO bits
they alias.

An encapsulated packet can leave GRO with a nonzero inner offset. If
it reaches a root qdisc without a TC miniq reset, a mirred redirect
can treat that offset as a fragment MRU while act_ct is registered.
This drops encapsulated traffic. A burst can emit skb_warn_bad_offload
and panic with panic_on_warn=1. A non-NAT CT chain miss can also copy
a false DNAT bit into tc_skb_ext.

Move GRO's network offsets into the old proto/pad space, its flags to
bytes 40-43, and proto to bytes 44-45. Reserve bytes 28-31 and 36-39
for TC metadata. Keep the leading GRO union 16 bytes on 32-bit builds
and assert the offsets at build time. GRO normal, held and elided paths
then leave valid TC status, zone and MRU untouched, without adding
stores at the stack handoff.

Preserving byte 30 also preserves NAT result bits across a redirect
through another device's GRO. A later non-NAT ct action must not
inherit NAT history from that previous TC pass. Clear the SNAT and
DNAT results at the start of each miniq pass, alongside post_ct and
MRU, and when ct clear discards conntrack state. Keep NAT results
set earlier in the same classifier pass, including across goto chains.
Do not reset them at the GRO handoff: they can still be valid for a
root qdisc before a new TC pass begins.

A RED qevent shared block can run ct outside a miniq pass. Reset
post_ct and NAT results when that qevent starts classification, so
NAT history from an earlier pass cannot enter its chain-miss extension.
Keep MRU: CT defragmentation can set it before a BPF redirect reaches
RED, and a later mirred action still needs it for fragmentation.
Actions within that qevent pass can still set fresh CT metadata.

An unprivileged user with a user namespace can construct the veth and
qdisc chain that triggers the packet loss when act_ct is registered.
A reproducer is available on request.

Fixes: b2a38f6df9da ("net_sched: make room for (struct qdisc_skb_cb)->pkt_segs")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Tested in x86_64 KVM on base and patched kernels built from one
config. GRO reproducer as an unprivileged user in a user namespace:
base delivered 1 of 7 packets to the mirred target, patched all 7.
With panic_on_warn=1 a patched burst emitted no skb_warn_bad_offload.
Both kernels gave the same result for CT defrag, a BPF redirect to
RED and a mark qevent with mirred (2,996 marks, 5,995 output
packets), a CT flow through HTB, 110 selected TC TDC cases and nine
RED TDC cases. RED cross-pass NAT exported a stale DNAT on base and
none on the patched kernel. The patched kernel also passed same-pass
NAT, NAT zone transition, ct clear, the ARP error path and an egress
MRU fragmentation check. W=1 x86_64 and i386 builds of the touched
objects passed.

This was found and the fix prepared with AI coding tools (OpenAI Codex
agents, with review by Claude). I went over the analysis, the review
and the patch before signing off.

 include/net/gro.h   | 32 +++++++++++++++++++-------------
 net/core/dev.c      |  2 ++
 net/core/gro.c      |  3 +++
 net/sched/act_ct.c  |  2 ++
 net/sched/cls_api.c |  4 ++++
 5 files changed, 30 insertions(+), 13 deletions(-)

diff --git a/include/net/gro.h b/include/net/gro.h
index 7a19d4486456..89e971d41d31 100644
--- a/include/net/gro.h
+++ b/include/net/gro.h
@@ -31,6 +31,8 @@ struct napi_gro_cb {
 			/* jiffies when first packet was created/queued */
 			unsigned long age;
 		};
+
+		u8 prefix[16];
 	};
 
 	/* This indicates where we are processing relative to skb->data. */
@@ -42,10 +44,21 @@ struct napi_gro_cb {
 	/* Number of segments aggregated. */
 	u16	count;
 
-	/* Used in ipv6_gro_receive() and foo-over-udp and esp-in-udp */
-	u16	proto;
+	/* L3 offsets */
+	union {
+		struct {
+			u16 network_offset;
+			u16 inner_network_offset;
+		};
+		u16 network_offsets[2];
+	};
 
-	u16	pad;
+	u32	pad0;
+
+	/* used to support CHECKSUM_COMPLETE for tunneling protocols */
+	__wsum	csum;
+
+	u32	pad1;
 
 /* Used in napi_gro_cb::free */
 #define NAPI_GRO_FREE             1
@@ -84,17 +97,10 @@ struct napi_gro_cb {
 		u8	is_flist:1;
 	);
 
-	/* used to support CHECKSUM_COMPLETE for tunneling protocols */
-	__wsum	csum;
+	/* Used in ipv6_gro_receive() and foo-over-udp and esp-in-udp */
+	u16	proto;
 
-	/* L3 offsets */
-	union {
-		struct {
-			u16 network_offset;
-			u16 inner_network_offset;
-		};
-		u16 network_offsets[2];
-	};
+	u16	pad;
 };
 
 #define NAPI_GRO_CB(skb) ((struct napi_gro_cb *)(skb)->cb)
diff --git a/net/core/dev.c b/net/core/dev.c
index c39a588d9c0a..e64dfc215ecb 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -4629,6 +4629,8 @@ static int tc_run(struct tcx_entry *entry, struct sk_buff *skb,
 
 	tc_skb_cb(skb)->mru = 0;
 	qdisc_skb_cb(skb)->post_ct = false;
+	qdisc_skb_cb(skb)->post_ct_snat = false;
+	qdisc_skb_cb(skb)->post_ct_dnat = false;
 	tcf_set_drop_reason(skb, *drop_reason);
 
 	mini_qdisc_bstats_cpu_update(miniq, skb);
diff --git a/net/core/gro.c b/net/core/gro.c
index 1241b23d66ef..5dcb4f569d70 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -283,6 +283,9 @@ static void gro_complete(struct gro_node *gro, struct sk_buff *skb)
 	int err = -ENOENT;
 
 	BUILD_BUG_ON(sizeof(struct napi_gro_cb) > sizeof(skb->cb));
+	BUILD_BUG_ON(offsetof(struct napi_gro_cb, network_offsets) != 24);
+	BUILD_BUG_ON(offsetof(struct napi_gro_cb, zeroed) != 40);
+	BUILD_BUG_ON(offsetof(struct napi_gro_cb, proto) != 44);
 
 	if (NAPI_GRO_CB(skb)->count == 1) {
 		skb_shinfo(skb)->gso_size = 0;
diff --git a/net/sched/act_ct.c b/net/sched/act_ct.c
index 7602733d7f6b..7ac4bb716534 100644
--- a/net/sched/act_ct.c
+++ b/net/sched/act_ct.c
@@ -1005,6 +1005,8 @@ TC_INDIRECT_SCOPE int tcf_ct_act(struct sk_buff *skb, const struct tc_action *a,
 
 	if (clear) {
 		qdisc_skb_cb(skb)->post_ct = false;
+		qdisc_skb_cb(skb)->post_ct_snat = false;
+		qdisc_skb_cb(skb)->post_ct_dnat = false;
 		ct = nf_ct_get(skb, &ctinfo);
 		if (ct) {
 			nf_reset_ct(skb);
diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
index bd0d635fe3fe..f02b39a38ce3 100644
--- a/net/sched/cls_api.c
+++ b/net/sched/cls_api.c
@@ -4098,6 +4098,10 @@ struct sk_buff *tcf_qevent_handle(struct tcf_qevent *qe, struct Qdisc *sch, stru
 	if (!qe->info.block_index)
 		return skb;
 
+	qdisc_skb_cb(skb)->post_ct = false;
+	qdisc_skb_cb(skb)->post_ct_snat = false;
+	qdisc_skb_cb(skb)->post_ct_dnat = false;
+
 	fl = rcu_dereference_bh(qe->filter_chain);
 
 	switch (tcf_classify_qdisc(skb, fl, &cl_res, false)) {
-- 
2.43.0

