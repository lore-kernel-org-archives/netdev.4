Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996600;
	b=rdIr4KDuab+O4jtgcc7VzXT6sIORI7jZw8KRYVr/2Q95fz2NqRaT4lp6nl8cEkx67Uuk
	 PDTLjPZfIEkGMi8MbaRXECHwGRt9IrLibTaMY4qg0WJnBhG//xknm6RO03ICfYKwmteUw
	 Zs8GbaK95jNOmg6XM8LTFgYl0CLBsndAP8Bzcm0dnRU94GwvFj8dEHIyjaGzgTWInq84S
	 2L7UGHvpcAUjkJ639XOxXy2dL6exzxXLLqLCiGSnV2zGTnj0y+4EkbTp76eSwVD0YN7Bc
	 ibYpcFUY61lB3gEUwxccVpUQSI0Hv+/JA8RLm99qgbpAQdpEaOcqj9McPLQDtzFXICw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ApdBbJ3yMi/WN8mzTwjrkq9JhvtZqkWS8OJcmo4nqmE=;
	b=tGkypn6n07GtBIu1srzZW3CAzhSG5UCjdpGe84XC8IbK2fQT2afKHkB5JuAOYXtE9sRZ
	 XosaOpEOmpQgI4sRrx3X0SbH9eMV2nm+UCgPreqVNhNOdnzGl4dGtFxaBsT3KpLyDzlbD
	 QLbrmsM3f4ruNLzA1EctE2tkUOZg0LHkTNWV+insoo1mlDoppgXxWJ3IOXowMcWCAA+VR
	 xDUa7pxT1fWUqGEJxEwfJiqsPQmMWVz4tVwEqnVJfjz7Rj7Ia4/43YfilTFTBcJ5ZvPpe
	 3IZW/VA0Tmkm1f/bja+7wFSh6thtQyrtdsqX8yno2S6ToTgO8ibCKvWiSTlACDTgPFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=W3OBEZAy;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00974606A327
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00974606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=W3OBEZAy
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so6052041a12.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795996598; x=1796601398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ApdBbJ3yMi/WN8mzTwjrkq9JhvtZqkWS8OJcmo4nqmE=;
        b=W3OBEZAyg9M0BN/h8DX+RBTnvV9Oebe/9SM90Juin5IntmarD38s6HCkEMlUFYbfnP
         D4iITIsu8EON10siuSYpsV1MgiO3AHRhxrCnVfVS6HJxzxjubVOtezG0cwv4NdeVJ7/A
         V4Hqa/sF1c5QYLk9gVE7x77pyv9GfTrRzci4SjJRpQBYV4Vxz0wiatmPLUcdl3Q4IRBc
         t3YREJxrpXKsOt+PCUeB2GBaHGkBQOEYPQqc1QENAYETygbCCZyutLHY8u3iiM3LwbBW
         JF+PYCawCwUd6F4/FtjdOcR+JCk+Zc6oTrqQq8NM2eELtQTDqylWUG0RrEO0Glcy+EJT
         rzdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996598; x=1796601398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ApdBbJ3yMi/WN8mzTwjrkq9JhvtZqkWS8OJcmo4nqmE=;
        b=tC7OChupHttzCLCnKo6Tf71HWH6xOW16/mzCC41PaOlb7QSUGXeDj3KvSlhUFLYqI/
         H/wNZJ8bcrBNK5qXsv7LLCQRxO38fqJZZh0e+/EUt+r38HSlXulJZxyZTYNu+/UOPYyT
         e13wSfUX3JbNOt05eRuua5ECvTkFytX62LnsRQDpFIlzBS7JTRdynuSdsz+HMohJuCil
         SxjTOljP27S7i9REnthKbe5Otl2bNjPh8ZnZk5OVCbQl6SJ0lOMa9wXK/K/4wBprxxQ5
         /pBs70p0J0p7Sv/7PxA2hi67p1uInhSCW76fH+HD6i+J8xkRWQ2pMuHp6LHiR/IAElSh
         djow==
X-Forwarded-Encrypted: i=1; AL+hErG2vUtrYHH9ASRWXj8f0tIYEerImPes4vv93X3Tgq/7vXJIhK4iqFNiYVepE53gVYPjYDwflpk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+juFFXCipwtG8bbterY8eHxHHN3ibVb1GUrbezBOOKuVejnBit
	P8pOrZBtwzaZxWYAVuxj3UaKCGm77fLgDSvRjiR+I+4PqviDpy/D6QCsVE7ZDJU8SOlvmda6IwW
	OU5bH8EOwn9ghpseHmf+wNU6I/DDVqzPQ9cWa0wMRb1QuwkdGtTle
X-Gm-Gg: AZFdTZcSlPcYsCt8VwTOi2Q9RsfjIA1vgcy8NS/yUWokbbjDySK9xWr4G3oaW4jQ60I
	bgdfw76hhfp2fmp8iGNGWrfXPmibwbcChx/af5JOfU3R0DH4tU5XRs1WtRtaPx6sAnUYgCV7sX0
	3ZuYPUxpoCaETVZDy/9uGWQ/c2JQcuxBIbHcey63ILrtpEnIZyp1rwQxVPQZ5YNBpJSSkC6iIMc
	fsdokOB+KqSX3hYw5ftXtTvhaj8olppHBRMGJJIictW/zUyoXzqI51VPWbRpUw6NgpREAJPMIuu
	XPAUBdrxaj8BEoRMgzcQpRe3Gtsy/PmlEy4quS5vXlln07PxLer3wUJiboQ6eakNeaZGws2SIyS
	gr6HEpNwXGyEkLDMZsKuIqw==
X-Received: by 2002:a17:90b:3d8d:b0:3b3:b750:d2ed with SMTP id 98e67ed59e1d1-3b41c7b56c9mr32570288a91.8.1795996598156;
        Sun, 29 Nov 2026 15:56:38 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ffed164sm9305808a91.4.2026.11.29.15.56.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 15:56:38 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] udp: drop skb extensions before deferring the free of a consumed skb
Date: Sun, 29 Nov 2026 16:56:37 -0700
Message-ID: <c3d49b69-bd8d-4c34-b02d-60b64d175610@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

A datagram that recvmsg() has read can wait on another CPU's defer list
with its secpath, so its xfrm states can outlive their network
namespace. Over an IPv6 IPcomp tunnel, as an unprivileged user in a
user namespace:

  WARNING: net/ipv6/xfrm6_tunnel.c:341 at xfrm6_tunnel_net_exit+0x7a/0x1d0
  BUG: KASAN: slab-use-after-free in xfrm6_tunnel_destroy+0x3da/0x470
  Write of size 8 at addr ... by task kworker/0:2/40

Drop all extensions before deferring the free. secpath_reset() alone is
not enough: if a clone shares the extensions (multicast delivery) and
another extension is active, it leaves the secpath in place.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 6de1dec1c166 ("udp: do not use skb_release_head_state() before skb_attempt_defer_free()")
Link: https://lore.kernel.org/netdev/20251014060454.1841122-1-edumazet@google.com/
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Related, not a dependency: Henry Martin's "net: fix xfrm_state refcount
underflow and leak in skb_ext COW" (net, v3, 2026-11-25) fixes the
refcounts of an inactive secpath slot in skb_ext_maybe_cow(); this patch
does not touch skb_ext and applies with or without it.
https://lore.kernel.org/netdev/20261125020718.261041-1-bsdhenrymartin@gmail.com/

Found by an AI code review agent. It reproduces on an unmodified kernel,
without fault injection; a reproducer is available to the maintainers on
request. Tested with it on net and on 6.18.y, and with the UDP and xfrm
selftests.

 net/ipv4/udp.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index d784faf939c3..365d924c77c5 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -1862,6 +1862,11 @@ void skb_consume_udp(struct sock *sk, struct sk_buff *skb, int len)
 
 	if (!skb_shared(skb)) {
 		skb_orphan(skb);
+		/* A deferred skb can wait on another CPU's list indefinitely,
+		 * and its secpath holds xfrm states. recvmsg() has already
+		 * used the secpath for IP_CMSG_PASSSEC: drop all extensions.
+		 */
+		skb_ext_reset(skb);
 		skb_attempt_defer_free(skb);
 		return;
 	}

base-commit: a8710eac64316fc48f29eb3c2ae0746af2100e2e
-- 
2.53.0

