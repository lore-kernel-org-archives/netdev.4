Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575269;
	b=0rCNJNYDogpP2M+ynTeLSH5JahWLth121SNjwIoICsBzF+IyTa5+MWRnlkHBIOHtJ9O2
	 1QXYXVQGcmIAk+VaMSZFfWK0oiEM3gelS0TAJoH9zEVUaVbYhJZqut4cvfdTiJNOaE/Nq
	 Tu2/r8jfcltsZpHryQsNcUmov1k1zjJiJ01e1UZBC72buG0LXl8scsb3yuKkmcD1eRSS4
	 PuCY0p5lSk9gogZTjeHthDbjk7gxXZYhDpK8dfuhjH0t/Ioikygr6X9vz1MsjilxyGKZX
	 2xcQxsiCm4/7Eh8dGHiT5neT3deM/cZBBPsE4sA825nfuwMiODL7444gjZt5GjH4vxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575269;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qq0vs7GuDJgLuWkydsi+IoUiwuxhqukajkrPKrdIUrE=;
	b=GpGSLb1ZTQwMiLhbiRuBsja1bCY4JhGg3kCBHfNM3HfkxVpSrpGGddl4PdyVyvCm9w7k
	 7eTTABBYbitOvZSCQYsNQ8TeLCmEAqELHFziACzdMNlDWnu2AgjdJi/BASOy8aF20B9ZA
	 CtpfvEo2j4OH2AZv3F9sIM1zJchV5V+n/GiXxLv+NymSNTWSreJkRBx9UFMU6AE0W7IY6
	 iI3xbqj9mh+WNSWz1c0KT3XBFqbLvDL6HVrxwEENYXD/XMNbBeznAJOQvbUY9kNVFeH2/
	 kX10sGY7L8z+v4yfKpqGBuYAnaEIlbzgmNtFlhDv+NoARE1OeBiYJpfXKTIgLQ+pNAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXxYdlRe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595FB606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXxYdlRe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796575269;
	b=m7htRF3PwUw6WXNiBR0aLnD/eDoUELSdY81IDrPgCrubJiARoqbVH/z7l7ES69MgbW7Z
	 jFfmpU/dQfIjJEKlbKaUwIsLXNXny1XeoYAySfOPw67+4ZTlR6G7FnMekkCDe0QtPv7d6
	 zVNcPTR81/hftfxkmFQOJ7ofyhtiQJQU1BH3LCJkwCjTZMVc9lJLB7J5mWoHC5V6wqk4m
	 DP8EZwVOBMVZB3ymFZ4O3/pM2lfWZMVy0AntTMxY4MI41waZGBreG5bxWGfsDIZwq1cEN
	 0VBJe1OkAli3DZDbsq1hVXGte7VEzoYo0aolFIYfke4RMCPsSu9OJMIxp/mMKAzrWkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796575269;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qq0vs7GuDJgLuWkydsi+IoUiwuxhqukajkrPKrdIUrE=;
	b=sE8Wc9hCxfmWpm3P8bJVkxYAIgyCf/9vY4taxJ2GqMWWYMbZiGJkVWKlaVyua2NrVv8T
	 A0t355WwPPhsiOGmww2mUwDmfo6mcJW9f6KbS3UxBsEOwtqvQkglL5M1snHViSanxHHze
	 7FqqV5JrFzbDjlapu1u//AowXmmkzko3T+q403kqThTFIElQBvxLFwa734tIHuKXpZzkk
	 wFGbb1egArUWosg06BR+mrhfKl9lHq7bXAmwwU8Tt0xu/QH8LSkK7C7tZx59XQHjLPbxB
	 w1atxd+3UYnin8b6jO/zmEPdBmRXXWAOHOnY2kstDLa1C13o4MuQwBPHwpl+9Vzbg1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE01D1F0093B;
	Sun,  6 Dec 2026 16:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796575269;
	bh=qq0vs7GuDJgLuWkydsi+IoUiwuxhqukajkrPKrdIUrE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UXxYdlRe6i3zVP9XMG4HqMVtPFzc8x09E2OwBlomentr9K4BNI7Okah6/d3s2x4HK
	 HVzui7isqNjt4KoKJ0KHcCh7jqKYO2oCiFyBi9Bsdro4Z74z7zklSNINHhqY2NTnRc
	 eMynQXhP+UOX3S5ARA63b2IXsfZTRGPQqpTg//SekosCzs3698ZdZsPtSLLdmaYAyi
	 JhMsf8c2Btfnm0DBQNRIvt1eGWkHU0uQkvR1V9Zaaws6Lx6vObaPHFYNf+AegzoR5B
	 PldCslsKU6X+f6BWIWK0YlTEr9kBvQ3yVWyqRFyj2TD+QqrrFoSHtEPo7k2zWx/BaF
	 MDvx3qkKbtGlQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3FAD9507F9;
	Sun,  6 Dec 2026 16:41:08 +0000 (UTC)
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
Message-Id: <20261206-flower-indev2-v1-1-496d534e6161@certik.com>
X-B4-Tracking: v=1; b=H4sIAJiNFWsC/yWMWwrCMBREt1Lut4E0YCVuRfzIY2IjJZHctAqle
 zfRz3OYOTsxSgTTddipYIscc2owngZys0kPiOgbk5JqGpWcRFjyG0XE5LEpoWGN1DpAX87UPq+
 CED+/3o0SKt3/klf7hKu91GfWMIQtJrm5K0byNedFdE/H8QVPBfJjlgAAAA==
X-Change-ID: 20261206-flower-indev2-9eba099fe975
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 05 Dec 2026 20:58:12 +0000
Subject: [PATCH net] net/sched: protect indev name lookup with RCU
To: netdev@vger.kernel.org
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
 horms@kernel.org, vladbu@mellanox.com, sbrivio@redhat.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796574616; l=2513;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=a2dktx1OFXZD4oiedhYVmUnjhwvoh8Sbukxk+uy+0fw=;
 b=FuUva03bW0vFcC1mNxUTKTB6AVz+3rG+4sDJ1oWcYlbfmLSogSunf6PbtPuiUdrCv6TMIXO3h
 LwyQ9ANMpkjBCYRudxXtaZ2Rrb1Jqzwkar9yHnuzSrUReAXQN53q00X
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
Content-Transfer-Encoding: 7bit

From: Dickson Wu <dickson.wu@certik.com>

Flower filter changes can run without RTNL. tcf_change_indev() calls
__dev_get_by_name(), which walks the netdevice name hash without RCU.
Concurrent alternate-name removal can free a hash node while the lookup
still follows it. An unprivileged user can trigger this from a user and
network namespace and crash the kernel with a general protection fault.

Look up the device under RCU and copy its ifindex before leaving the
read-side critical section. The fw and u32 callers can also use the
RCU-protected lookup while they hold RTNL.

A reproducer is available on request.

Fixes: 92149190067d ("net: sched: flower: set unlocked flag for flower proto ops")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Tested with x86_64 defconfig plus tc-testing options:
  W=1 builds of cls_flower.o, cls_fw.o and cls_u32.o had no warnings
  on base or patched kernels.
  A 60-second, four-vCPU KVM race with preempt=full and
  slub_debug=FZPU faulted twice in __dev_get_by_name() on base; the
  patched guest completed without an Oops.
  The same race with generic KASAN reported slab-use-after-free in
  netdev_name_node_lookup() on base; patched completed without a
  KASAN report. The trigger ran as outer uid 1000 via unshare -Urn.
  Matched tdc results: flower 4/0/0 pass/fail/skip; fw 60/1/1;
  u32 6/6/6 on both images. The fw and u32 failures are shared.

This was found and the fix prepared with AI coding tools (OpenAI Codex
agents, with review by Claude). I went over the analysis and the patch
before signing off.

 include/net/pkt_cls.h | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
index 9382405b2..03f8262d1 100644
--- a/include/net/pkt_cls.h
+++ b/include/net/pkt_cls.h
@@ -568,19 +568,23 @@ tcf_change_indev(struct net *net, struct nlattr *indev_tlv,
 {
 	char indev[IFNAMSIZ];
 	struct net_device *dev;
+	int ifindex;
 
 	if (nla_strscpy(indev, indev_tlv, IFNAMSIZ) < 0) {
 		NL_SET_ERR_MSG_ATTR(extack, indev_tlv,
 				    "Interface name too long");
 		return -EINVAL;
 	}
-	dev = __dev_get_by_name(net, indev);
-	if (!dev) {
+	rcu_read_lock();
+	dev = dev_get_by_name_rcu(net, indev);
+	ifindex = dev ? dev->ifindex : -ENODEV;
+	rcu_read_unlock();
+	if (ifindex < 0) {
 		NL_SET_ERR_MSG_ATTR(extack, indev_tlv,
 				    "Network device not found");
 		return -ENODEV;
 	}
-	return dev->ifindex;
+	return ifindex;
 }
 
 static inline bool
-- 
2.43.0


