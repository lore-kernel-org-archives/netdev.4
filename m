Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796474476;
	b=kYEqJQ2QeG6LgS5KEWgBIiouH8kchSn4x2tggcZqo+4fa22daFrzYuF4BEoN7/1uH89j
	 ZWbS6ooI0z55bEbsTi9bwam1JkMS1UQ7CFQEXqDCincEg1KRzXb/bDMTlEDz4bT/dz/Ge
	 5cNCBGLLLvjygAYz/nnc+zZObHxfN0prTw5chvv7Pu9shQ/uSaL9pHPKe+KFXIz7PmeSD
	 9NWJ+P4C6itfZlH1PftgnDDJJ4dyqix92CCLO4grJozbauj0y+/bHbKHl57n1+i8Qwlmr
	 udsgyTUxZh4WLVyp5SRs2df0mM5v1X/o616r/GwWgGGPJ7u4OcV5AA0SABxscG5Prcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474476;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jm7YVAetFF88xGihN9GirWvuc5eHgMoLzkWDDhPtrVs=;
	b=tQg75ioeGb31jnPcR3wtNORMirIjl7uQ7zMcx14KDEYFM0n8BlYLEjOlb8ZLTwMGzO17
	 NhcWo0X902XqnrhOq1OZfPcXfcNsfEEIm8N6bwg21Z9N22ZQlOzJdUApvAoVRsavbNBX6
	 3QL2/xc8KYIk++NYd6g3RuWcJ5OfimVYFMBNLDloAOkhqWYZHZBUoyirErU7QnkGHPphF
	 q6oZQHr9EYgG56VCEyCG8W44K7dr1f5QQe8QppiFHbR/6UFJpA3OfdGnDSMhhbxNdVt7X
	 98w4urt2P9A84SWJuNm9zWDhpY7vuynpiq3h3Gx+izJdW4+LrizjnPoLelp6RywRevw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GttO0lG6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D1D606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 12:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GttO0lG6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796474476;
	b=RsKIAtn7DFZyEE/LbEWt7WVhxvQEeBnz3hf9MTzRJY31fdBqNc3zpiVB+PVc92guELm4
	 wMCnH+xTQiOdGYuNTM4bc3P6Xp1oeME1JudhtHGMqQBHo7qEefu1ZqC6mJZNc2JhBxscm
	 REZRwa7WvDLCVsANujUV8lRgg4c8nM3MG4ZG6Hf6KcXp8YEcfV8Cdfe0CTuZqNif+9x2Q
	 Qp7U7oxmSHWw6+664nwWQrKy3J3sdTMU4mmRX3S6XRhj41A4OFMojVXUH457oivboenhk
	 KEAhff9CAvVkXqnqX/e+OgA0ru85lVObYnNBftf9t8z9pxdFhGlpsS0j7exJTaUxAYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796474476;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jm7YVAetFF88xGihN9GirWvuc5eHgMoLzkWDDhPtrVs=;
	b=KGll9n951ijf5k0iLQW2SsiUB1CXSgSlx3t1fkLhXogsVT2TxnxUzLo9NnKu+piIQq1j
	 OxF4M3tjqj/LApJQFQYYy38wsHmVtEbwB4EJc38ORcwsIAhaGTCIYGkFFOHfC00INL7Al
	 n73mtkmxgR+IxC11qGahQHgXeXa+N04/LUWR6qV8SFVngkfDOiULtY6SkM79k8aT+3wjC
	 Y/2tE71myzLL279BUaM0QeeFBCrhc3crHr50Q0TOS13sWh4EHilMxZ2t0Nc6pMLsduW8I
	 jO0E9P0XaBuVgOtFgP1PowTmFQC89M/LwOYvexwDQOwMs2uPNGGz+oJ1UThjUPmmN4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 920811F0092B;
	Sat,  5 Dec 2026 12:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796474476;
	bh=Jm7YVAetFF88xGihN9GirWvuc5eHgMoLzkWDDhPtrVs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GttO0lG6fKlJ4xuWIhWDEeAjh6ZKuKY+ZfcTYpAXMJiEEXWnm0L1W3AEx4AkbSR/4
	 ouD9CBEEjj6HBNfWw/R4l0w6MHs60WuIyoUsT7FMoX5LklBX7cBvAnNPIb//zQ/Qu1
	 7FaDVwFeVbcyZ+9I5pBGYzl5Nj4REgIpjo6H0XJa7RIyWeAcgNcf2AZlDjfFGcL3kH
	 1Wg+VEbnOXVX2N5xRFIPD667O/VexR+Pdol+9phROKk4aF5tgPR4QkYg8wo1bWI+po
	 3IybNfMs//gUUfd7xNEvjuKaJ9JC0IiET/Vjvy2vWs9UIewFGcmj92UUR17u6Wv7CA
	 9zEj4lEl2CcKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2397C5031E;
	Sat,  5 Dec 2026 12:41:15 +0000 (UTC)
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
Message-Id: <20261205-sched-htb2-v1-1-d29d1830114e@certik.com>
X-B4-Tracking: v=1; b=H4sIADn+E2sC/yWMQQrCMBBFr1Jm7UAbbQWvIi4yk2kTkUQyqQild
 zexy/f4/22gkoMo3LoNsnyChhQrDKcO2Nu4CAZXGUxvpsH0Iyp7cegLGbxezpZ45HliC/XwzjK
 H7z92hygFHofUlZ7CpWXajKwKUraRfVMq0ZWUXtg87PsPhnqV2JMAAAA=
X-Change-ID: 20261205-sched-htb2-743abc5cf6ca
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 04 Dec 2026 20:27:14 +0000
Subject: [PATCH net] net/sched: htb: keep dequeue start in the active row
To: netdev@vger.kernel.org
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
 horms@kernel.org, kaber@trash.net
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796472378; l=2081;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=Fetw1bCyAhWxGN7niv97DEbzaI/cxvaCKdOgERRjWKQ=;
 b=eSgWomT3aJTl5EuGQ/x57kU44eoAiAM1SNfhEiSti077Ztv9OQ+KA32TISJBUdP7PDa6p/CFY
 20hbbujDwOABky/koKn1IMxycY8IUTm8bdp/HHeMTOjEy9Oth6y8XOr
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
Content-Transfer-Encoding: 7bit

From: Dickson Wu <dickson.wu@certik.com>

A leaf qdisc can drop its last queued packet from its dequeue callback.
The resulting backlog notification deactivates the HTB class while
htb_dequeue_tree() still holds it as the start of its scan. If another
class in the row is not ready, the scan cannot return to the removed
start and spins with the root qdisc lock held. An unprivileged user can
trigger this in a user and network namespace; a KVM guest stalls in the
transmit softirq.

When the child returns NULL after deactivating the class, look up the
next active leaf and update the scan start if the removed class was the
start. Continue scanning so a ready sibling can still be served.

A reproducer is available on request.

Fixes: 256d61b87b2c ("[NET_SCHED]: Fix endless loops (part 4): HTB")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Tested on net e9d78fc6741a in KVM (x86_64), as an unprivileged user in
a user namespace, sender pinned to CPU 0:
- base: two trigger runs stall the guest for 19.7 and 19.8 seconds.
- patched: both trigger runs and both controls finish in 2.0 seconds.
- tdc HTB and netem tests: 29/29 pass on both kernels.
- W=1 build of sch_htb.o (x86_64 and allmodconfig), no warnings.

This was found and the fix prepared with AI coding tools (OpenAI Codex
agents, with review by Claude). I went over the analysis and the patch
before signing off.

 net/sched/sch_htb.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/sched/sch_htb.c b/net/sched/sch_htb.c
index 1ba67b121..63403112d 100644
--- a/net/sched/sch_htb.c
+++ b/net/sched/sch_htb.c
@@ -917,6 +917,15 @@ static struct sk_buff *htb_dequeue_tree(struct htb_sched *q, const int prio,
 		if (likely(skb != NULL))
 			break;
 
+		if (unlikely(!cl->prio_activity)) {
+			struct htb_class *next = htb_lookup_leaf(hprio, prio);
+
+			if (cl == start)
+				start = next;
+			cl = next;
+			goto next;
+		}
+
 		qdisc_warn_nonwc("htb", cl->leaf.q);
 		htb_next_rb_node(level ? &cl->parent->inner.clprio[prio].ptr:
 					 &q->hlevel[0].hprio[prio].ptr);
-- 
2.43.0


