Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899266;
	b=scLwSUmhYqjhNpOAWKqBdzPbtTQzeJAWlMTI+sGfo7ggo4dINc6+Kid3oW7VmYzzRuVN
	 ihzb0qIJzzHjAbrLWb6lvq1hpmzB1S6QbK2Pbb6AX9HQEGgFzzBdDhRg+RiM36SQRUIuY
	 nUESsofCC8LHj9WazGWtfYfvub2frRTfxDrvS7pv95juJ+GMWYOzGCbxV2y64uk7HLtKt
	 7LhnjNEba2ycFF0HCM0ipzhYa2IB6Vs4fNaq9S9HYPzYPGpluHADPtjfJbP3uHOkF593V
	 hy+g/t/7bAjcoorhkrOmNA7WaBqOU96RrFYD7YWVUydxFsIVhJV5xn2WAiMumhNOUmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vSgNMsrXoyPzq/1oNncAcdh2YwMH3HTrEK/iQvVCF7o=;
	b=kX7jReHdW4IF+QeOtnXOCwA7hk/zwt2IbvChhZE5YOrJ2VrZHYmgqZefZA4qZ23vR18A
	 K1+fPvjjuJB4E00q5tKZJ6G4Eu2RdnJLcN9SLujbQKg+nKuSM0Fr2L2sJcZSL2Gb5vkxU
	 ygk+Ah1zkJtkoTkh4eRlNSfzrTklGgbbPemyA8JQNzVZgDqW0ZZ3AQOmFL8wYWE6LxiKK
	 ATrcvPh2ccSuDZGRYOd7f4KvvMrRI5T7d2e75OG1CMXmHgM8Q59yU5PyffyW3v4nVdihW
	 eMZcinh8c0ezrUgj2OK3xfi/ZG0BX6+R05UyTmuRGNi8IxsUEH/Lp9IjKrI9HwFsMPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RZD7LFn;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8E5606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 14:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8E5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RZD7LFn
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bca6f0fc00so2087147a91.0
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 06:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899265; x=1799504065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vSgNMsrXoyPzq/1oNncAcdh2YwMH3HTrEK/iQvVCF7o=;
        b=0RZD7LFnChAlxsEsR0ydXxgnZG40+p435tqK22Z/NEd8kI7LeFSSvwSzlAbq7fL1E4
         4wI3d4MYX0m7vagiHw4YKT/XzkyY4+xbAKTvezAF4AhzAV1cty1Aag1TRQTs9MGab4gA
         yf8OWRCp/1ElN18pF7ZOPJSUvKOpMxpHfKlkYIJ3cpg3gPRIp4PRYSYgWzferuJnbdgl
         k3Tavipgj1KMyVDO92HnM5W/K14ih/pI8GIFJrz9rcpMpvqkhyhiSt4FRyGKxiSoZbnC
         j1XBp8r3AXxg88EvozYX7qahsOVVpy6t8bZaiHvuCX7RFvyTzQq7+iRN2nC/BSir0HRy
         qDgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899265; x=1799504065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSgNMsrXoyPzq/1oNncAcdh2YwMH3HTrEK/iQvVCF7o=;
        b=hiEEMq84azl/CuFgg1ovlDngNMlBZp+TUpMD3IFRVKngo4aQMGzDSeQTQ6hHk4QeEQ
         1v84T6Ffa5wOis73ObIYtuxZ1t/LlW1v/LFJCJ3Rt+33N1XhH28VpItoRmYaRqnF+j+c
         u0GGlbqMS3xmnzW7pV9ZsgHrJDlvoy3LBrf2g8XVwPZL1s1B0oqtmtBkczLj2iwSFwAC
         2fBEzHz3FoDO6Ja+Ckirj0hdMicvBvZ0D/19Lf8Vcah0LhM1BaO4DmXbFVDqGpqqBSg7
         +ao1BOS4R0q9QRIVUpZ+9/A7eCAP99kouGsirRIC4bpDzcvPoDgUxfRQtdI3e97Y+DJI
         kYOg==
X-Forwarded-Encrypted: i=1; AL+hErH7vJKLqYUWcEqxB2IJ2UflZ0VDzhagChzjPzuO78QHV7Tpf6LSJW3P9Pm2TZ/Lv0pbeUIOhws=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiNhu85QFzFwzKQPm5hHocrcgUa6WejcDjhDPSkM6kF9P6znyA
	wotb0fbKnrJWOjxIhI5p/Njv6hXr0xBD/3cwGtykZlG//Xcd1lsXUuWf
X-Gm-Gg: AZFdTZchfBZvoJx0qNEkujwZRumVTSNqamBrXKPdtHNPuPoCs7b1am9DEuXuMTUo+Ez
	+dv4f+pZ1R8ex0zjyrlOtIh1dO5dwVaAye/uXeZtX8Th9xkCB9r9OvrRzwdJKa56vlgBCVCc4+A
	wXcdk8qOadeLc5UMCzOgX6rlhwHOZ+JMoHtvSM7vsLkXepxCCmHkIdTiW97yKnfE0uO259k4tp3
	Ru17U1bLrf5u7aHEoVuh3JxefnjVM9+8HOtApAAayZUhV8RXqhzXQIISfgxW8n7dgEyeylSsERn
	CulfFWkzZb6+6tZMo1QYb80FO+ozpnLEF8b8rMwN0vl0WnD0U3JJpGGpeOOnt3vsok2x7aoI7eL
	KokTuNF/LNwOmbH2513/KK9w1EyM4TdyAM74/Q2WvelQww+evOUYJ7x4aTjwYkGC8opR/vBUcxy
	sznajc3BiFJWH4iCrOEIW+yxEgSySSPLybmN4urLmFqENunNnlr1ky1VSE5XCbe4zJyKhlwhujE
	3dG/gQ6LQfu0VRkJk2IkYwG57QO6hBWG3JKUGSgiko7/GxiUVb4bM+r6kSdik/i0nJDx2kzz77R
	rkCi0MLhJ7Ouw5CGymmy9i1gTzSlP7iNmrqpB+nLJ7ciarLEb5rDHumuZB/52c4PVI0LrguRQ9B
	Ia0/xxpPmYmLeGieaFmF8j8kOgb7dF8wYuHsdb442BvY7GU1T/mY2/6IzSWuJ4me9f9JaPxEItF
	7vkVbqdG0563IUR6uTP0b7n9kbdigGEwsID6Ewl3Rni/lb5Umil26RsR8AWe4NuI3+fz5h9LKAZ
	gXa91kBg0s8
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr28075103a91.7.1798899265501;
        Sat, 02 Jan 2027 06:14:25 -0800 (PST)
Received: from localhost.localdomain (111-242-183-85.dynamic-ip.hinet.net. [111.242.183.85])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm37211216a91.4.2027.01.02.06.14.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:14:25 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Masahide NAKAMURA <nakam@linux-ipv6.org>,
	Shinta Sugimoto <shinta.sugimoto@ericsson.com>,
	YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	dennylin0707@gmail.com
Subject: [PATCH ipsec] xfrm: reject migration of ipcomp fallback tunnels
Date: Sat,  2 Jan 2027 14:13:02 +0000
Message-ID: <20270102141302.325923-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The fallback tunnel of an IPcomp tunnel state belongs to the kernel, and
x->tunnel_users counts the states that use it, starting from 1.
XFRM_MSG_DELSA checks xfrm_state_kern() and refuses such a state, but the
migrate code doesn't.

xfrm_state_clone_and_setup() doesn't carry tunnel_users over, so the new
state starts at 0 instead of 1. When its only user goes away, the count
drops to 0, and xfrm_state_delete_tunnel(), which deletes the fallback
tunnel when the count drops to 1, leaves it behind. During netns exit,
xfrm_state_flush() may already have skipped the state by that time, so it
is still on the lists when xfrm_state_fini() checks them, and its replay
timer can fire after the netns is freed:

  BUG: KASAN: slab-use-after-free in xfrm_replay_timer_handler+0x274/0x278
  Read of size 8 at addr ffff0000051ecde8 by task swapper/1/0
  Call trace:
   xfrm_replay_timer_handler+0x274/0x278
   call_timer_fn.isra.0+0x50/0x14c
   run_timer_softirq+0x604/0x8d0
  Freed by task 49:
   kmem_cache_free+0xc8/0x390
   cleanup_net+0x384/0x6d4

Migrating an IPcomp state already attaches the new state to the right
fallback tunnel, so there is no need to migrate the fallback tunnel
itself. Reject it in xfrm_state_migrate_create(), which is common to
XFRM_MSG_MIGRATE, XFRM_MSG_MIGRATE_STATE and SADB_X_MIGRATE.

Fixes: 80c9abaabf42 ("[XFRM]: Extension for dynamic update of endpoint address(es)")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 net/xfrm/xfrm_state.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index d7b00be32203..2a6d21e7c056 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -2194,6 +2194,11 @@ struct xfrm_state *xfrm_state_migrate_create(struct xfrm_state *x,
 {
 	struct xfrm_state *xc;
 
+	if (xfrm_state_kern(x)) {
+		NL_SET_ERR_MSG(extack, "SA is in use by tunnels");
+		return NULL;
+	}
+
 	xc = xfrm_state_clone_and_setup(x, m);
 	if (!xc) {
 		NL_SET_ERR_MSG(extack, "Failed to clone and setup state");

base-commit: 40f7f119586979589eaa2d7943ada386cee8f16e
-- 
2.43.0

