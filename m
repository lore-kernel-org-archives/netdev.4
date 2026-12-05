Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796494144;
	b=HCEMuz4Qm+a0kfvSesHtUL4F/DtL/HdM7zBRTtKHE0PsakIRKj6MTbvS+/mjI/MvEvRJ
	 Gp2Yd93TOLT3cW35TOKpYzrUB4vQlh7zLvPLVdku2IU2nh6ZlTB7l3GbLGsT5wxh97B7C
	 Bfs/ZiGpNjT2b0sDRZ6dkafkk/khNPGsT6w8O9xN6ijCl+zE7Gh4xgjIixjUSrZPQDfvW
	 7O6Fk0neHii4O8PU2dmEB/Q8FwbNRhaXoA6v33h/GPIOW/Ov2EFV3FPrT7tKrhzH9oeZc
	 uUdhGApBpzpo09pSEWNoanzoVob29qeKiMZxOXUhYFWcXnpYswsYXzivuGe5T4P456w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494144;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fhoyEhfDJ8qg1l31W3pHKwmpjIb8HuMjRmBzzo6FLJ4=;
	b=F3aJbrtso469mI7BjBw+qwMzCa4rRf78SUF+SGfbDyamQYCyc3TyfmgaQGmeGoifrPoD
	 F1+sRCeT7GJc4RLvHH4+yxFZCZZTNHsl2jntLm6xiWt/E+uiSDX/rGkYZnlcEYBKSJFjv
	 uhdHCa+ZEKCDTO2nU7cvBz1/w6CObM29yoyCliCIzyQzoCHVeJH2PXDdcatdDgVHcHdXH
	 wt0uau9LLnOIIG0bYdt+zd5BKyZJX4ub07atspDVZWMAe0NhrFIUt8rrskmZi+iaYfdr3
	 GKmciINYH5td9tiIIkbpForHAnBBPmT5SqOqydSqs7/IV5iSa8GcRV4UaBHoU3e6aYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBzEZo+e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FCB606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 18:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBzEZo+e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796494144;
	b=f3MBmsJG0OwpU0u2+dI9irXmSE0lEji/q2r2AEE421jbhPUQu0Q3BuFuCHIWU4JnbmKB
	 EW5bcUmi8F1a5rh/a/oBz+YoKrJ36hkdL6rfhYFRV9bYVUjI2lya4rNCYVUXEVG22qnX5
	 wyJ2GlSW4imc7N4F0DVDdn5JjkmNEY9zMKcDTz71iFGyTwXmw9RoMAo/Cmf8xh2BAa1De
	 H7f4/zs8CK74ON8yCOw30V0kNsWz83xpcYZ1Nc6iQ710OVp6eD3wRIfXP/fOjjpM6Cwwp
	 MooTK6+2wJm9Jk9uxX+zD/9xSnOr6e0dn/kIvsysnw3ti+5xL/cafIplZatXb52vr9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796494144;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fhoyEhfDJ8qg1l31W3pHKwmpjIb8HuMjRmBzzo6FLJ4=;
	b=qBlb6OgtsXc0s0FGqnlT/iiJxq8sqCEmxoYQoY6sGprjCKqCTtxC+U1Jxr0UhDwYQzNy
	 wcic4daylXsFhYpubGdlv0m+q1i9yuKISiRRG6HXQptE+harrZDS3ZMVTEeTDitTLdpP5
	 FNxDG8RQSnXSOaKg2Y+T2/dsnm9X8ssEk9DuHNQ+pMlYjULqkiAZhe1BvHyBUYF/weoi+
	 7S4rFRpH5jIrAXRp6jcSv5PfcF2KAgM9qV36lnwu5Z/XpLaC/naY2kj92DtSuenSeEIUk
	 VK9CUNCc73GymnctU9JtZxKfYtRhteeNdjQomBWr6Xk3lUhNSeeczGn6eauzz8VU6Vw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BEF221F0092B;
	Sat,  5 Dec 2026 18:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796494144;
	bh=fhoyEhfDJ8qg1l31W3pHKwmpjIb8HuMjRmBzzo6FLJ4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CBzEZo+e6ITKB73Ot96l06X4JJDcUGMDqrc/GxpgIKshwUyNnbOkZ5dRfXM4ISZjg
	 CYsMt+EXqdGb5a4KnAXWFayHjXJQMxfn57kvP3cPkX4pX62020Cx5hicU0RSwrI9/f
	 UXBLPLEJFHK+EsxSUOvUs496Is/+DFBagVNWOWGSq94cBfyQBNpP+MzhKObiQ0vbPE
	 e1i+rGymVx6Br70dxuYadF7IgkWXIAA2OwWlGTdQz1ujdai6aqPdLiSUENDt4P9xAw
	 5KEiHm7EJ1V+q+CihgA5nePkqUtDBnaYLG/Z/k5/qrNWsVnUEHyq80UEgOiTmGU+7z
	 xhJUJcF97Cdew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 52EA75040A;
	Sat,  5 Dec 2026 18:09:03 +0000 (UTC)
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
Message-Id: <20261205-sched-tfilter3-v1-1-ec7237e72988@certik.com>
X-B4-Tracking: v=1; b=H4sIADhSFGsC/yWMywrCMBBFf6XM2oE0Yo3+inSRx8SMlFQyUYTSf
 zfR5TncezYQKkwC12GDQm8WXnOD8TCATzbfCTk0Bq30NGp1QvGJAtbIS6VyRBPjZM5BKxMu0E7
 PQpE/v+ANMlWY/1Je7kG+9lSfOSuErtjsU1dCOdR1XbB72PcvjXay45cAAAA=
X-Change-ID: 20261205-sched-tfilter3-8ff687d208d9
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 05 Dec 2026 14:08:59 +0000
Subject: [PATCH net] net/sched: bound filter replay after action index
 collision
To: netdev@vger.kernel.org
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
 horms@kernel.org, marcelo.leitner@gmail.com, vladbu@mellanox.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796493880; l=2639;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=2TJ4OKMP3KMT5HP/ff0sfU1mQTxI5zXd9xEmjcE6TdU=;
 b=r0sDG1s1XwD82SMLy4bJggU+MUPfpQAStqQY52PMUS+x2a/JPacRjG7+9UgINJq96u4Fa6Pfk
 wV577zazl4sD6UbC5YQjrWg1xa8zBT6EXPfUlkzjPsOKSL69KuO1Dc/
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
Content-Transfer-Encoding: 7bit

From: Dickson Wu <dickson.wu@certik.com>

A filter request can create one action with an automatically allocated
index and name that index again for a later action. The first action
holds an IDR reservation until the request commits, so
tcf_idr_check_alloc() returns -EAGAIN for the second action.
tc_new_tfilter() then rebuilds the same request without a limit.

An unprivileged user can trigger this from a user and network namespace.
In KVM, the tc process keeps consuming CPU after SIGKILL. Bound filter
replay so a request that cannot make progress returns -EAGAIN.

Allow 2 * TCA_ACT_MAX_PRIO attempts. Each action slot can need a replay
to load its module; another slot-sized allowance covers classifier,
ematch and textsearch module loads and transient races.

Fixes: 0190c1d452a9 ("net: sched: atomically check-allocate action")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Tested on net e9d78fc6741a in x86_64 KVM, mapped uid 1000 in
unshare -Urn:
- The self-collision ran through SIGKILL on base until the 80-second
  guest timeout; patched, tc returned rc 2 within three seconds and
  the guest exited normally.
- The index-2 control returned tc rc 0 on both.
- A fresh-boot, one-request chain of 12 distinct action kinds loaded
  12 modules and returned tc rc 0 on base and patched. A variant
  capped at ten attempts failed it with rc 2 after ten modules, which
  is why the budget is sized per action slot.
- The same 116 existing gact, matchall, flower, and basic tdc cases
  passed on both (116 pass, 0 fail, 0 skip). Eight bulk flower cases
  involving 100,000 to 1,000,000 filters were excluded from this
  selection.
- W=1 cls_api.o built with no warnings on base and patched.

This was found and the fix prepared with AI coding tools (OpenAI Codex
agents, with review by Claude). I went over the analysis and the patch
before signing off.

 net/sched/cls_api.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
index bd0d635fe3fe..0187442bf0f5 100644
--- a/net/sched/cls_api.c
+++ b/net/sched/cls_api.c
@@ -2291,6 +2291,7 @@ static int tc_new_tfilter(struct sk_buff *skb, struct nlmsghdr *n,
 	int err;
 	enum tcf_tp_insert_state tp_state;
 	bool rtnl_held = false;
+	int retries = 2 * TCA_ACT_MAX_PRIO;
 	u32 flags;
 
 replay:
@@ -2505,7 +2506,7 @@ static int tc_new_tfilter(struct sk_buff *skb, struct nlmsghdr *n,
 	if (rtnl_held)
 		rtnl_unlock();
 
-	if (err == -EAGAIN) {
+	if (err == -EAGAIN && --retries > 0) {
 		/* Take rtnl lock in case EAGAIN is caused by concurrent flush
 		 * of target chain.
 		 */
-- 
2.43.0


