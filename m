Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074985;
	b=W+i2zvAoeTp5haWe/NlPZUPSDOa/M7bNIdlofTV1tW+mKkKLQWNhI2TG7srdJLUJ66E7
	 a2xIxPghezoA2FvQ9Pq/wofMiq1agDjj+4P0QBcoIMnoUS6BPuj5wZxZ1uHps23El40Cy
	 OfZ20C/Ek364RFjrP2eO4a5X1WyVd7r0UCqU0QdHUxZSIcX2b02O0fxui+VKw7A5R669U
	 qLrPf5HS1QdLskW429jXtrd7wgNXB8i+H4yWduxTeQ+mak0xGJU2ekBgtwESP24876p9r
	 ew5nYqIRuk1Ap5oYcVOhIIWC/yV0PEAD6kschP3Fibqtit4J+paSONbRl/vMK3PJoNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074985;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Jlph53Bmgucu7/qGt6zNowG+1ojen8t70jtNgUKCdo8=;
	b=t8KD4bmns7QF9nkGmlzv97DgMnZBYJWmXNTzeQlRQZ+3AC+DZYOxSoCR/0GRSySQc4OQ
	 mCcLK7wfKnu8y2kRzRoq0+fYAtmCJ4M57MLxraouXya+z+O6x+z6OArNS6IIBBZ66qiKw
	 amfRBbISwiSNZPDBXjYKfz74bnqNkzYjpBd5f6NMGt8IrgiKZM6mVO+btzavnXdNeKbrl
	 bvB+G6nHt/U6dobG/tQQU0FZl48/LP0pIBAeJDy7zZroVU/rBE66lEaTRrtwu2sgmRpev
	 8L6KI+b84pd8mfl4Efu/rhIUtrwzlP6kzEWbnzDxv+f3ye1PkPw8hhYZwdXe5v+FifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bAC1fyR9;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87E8606A333
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A87E8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bAC1fyR9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Jl
	ph53Bmgucu7/qGt6zNowG+1ojen8t70jtNgUKCdo8=; b=bAC1fyR9oCs4CgH/wX
	WY1or9rUaESw3VdX+EHNxl0n/knfx+u2g6dyKQ37bRiT1DeZ/LgesPkd+tga2+uu
	1i08vLFIP3cX0R7XSiSuyBMMZXSzdMZdTozrKekO6J3zygfrtz0fIcumt9rjPuhP
	MOeYMOwMwStOiRE9o+UKMrx8w=
Received: from pbo.. (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCkvCgCHxvc8cixryKhSFw--.27326S2;
	Thu, 24 Dec 2026 09:15:42 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Kirill Tkhai <tkhai@ya.ru>,
	netdev@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net v2] ipv6: ip6mr: remove redundant SOCK_RCU_FREE in ip6mr_sk_init()
Date: Thu, 24 Dec 2026 09:15:40 +0800
Message-Id: <20261224011540.1569653-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:QCkvCgCHxvc8cixryKhSFw--.27326S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw4xGw1rXFW5try8tr4ruFg_yoW5JF18pr
	ZIkFWDta18Aw1jgwn3GFW8Ar17Jw1FkrW3Cr4Uurs7Cwn8KrWfJrn7KrZrtF90kFZxu3W2
	qry8Ga18ua4kuaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEtxhDUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlh6RGWsscj4HqwAA3n

Updates to sk->sk_flags via sock_set_flag() / sock_reset_flag() use
non-atomic __set_bit() / __clear_bit() operations and must be serialized
under lock_sock(sk).

Currently, ipv6_setsockopt() dispatches ip6_mroute_setsockopt(MRT6_INIT)
before acquiring lock_sock(sk), and ip6mr_sk_init() calls
sock_set_flag(sk, SOCK_RCU_FREE) under rtnl_lock() and mrt_lock without
holding lock_sock(sk). Although raw_hash_sk() already sets SOCK_RCU_FREE
at socket creation since commit 0daf07e527095 ("raw: convert raw sockets
to RCU"), the unlocked __set_bit() in ip6mr_sk_init() still performs a
non-atomic read-modify-write on sk->sk_flags. Concurrent setsockopt()
calls that hold lock_sock(sk) (such as SO_TIMESTAMPNS, which sets
SOCK_RCVTSTAMPNS and SOCK_TIMESTAMP before calling net_enable_timestamp())
can therefore have their newly set sk_flags bits overwritten, losing
socket timestamp flags and leaving netstamp_needed_key imbalanced when
__sk_destruct() later skips net_disable_timestamp().

Remove the redundant sock_set_flag(sk, SOCK_RCU_FREE) call.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified before and after the fix
in QEMU on mainline v7.4-rc6 (concurrent MRT6_INIT and SO_TIMESTAMPNS
reproduced lost SOCK_RCVTSTAMPNS and SOCK_TIMESTAMP bits within 8
iterations before the fix vs 0 losses in 16,384 iterations after).

Fixes: a366e300ae9f ("ip6mr: remove synchronize_rcu() in favor of SOCK_RCU_FREE")
Cc: stable@vger.kernel.org # v6.0+
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
v2:
  - Remove the redundant sock_set_flag(sk, SOCK_RCU_FREE) call instead
    of taking lock_sock(sk), as suggested by Ido Schimmel, and restrict
    stable backport to v6.0+
v1: https://lore.kernel.org/netdev/20261211181324.246742-1-pointerliu@126.com/

 net/ipv6/ip6mr.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/net/ipv6/ip6mr.c b/net/ipv6/ip6mr.c
index e435838ea2e6..c8993a3ae15b 100644
--- a/net/ipv6/ip6mr.c
+++ b/net/ipv6/ip6mr.c
@@ -1643,7 +1643,6 @@ static int ip6mr_sk_init(struct sock *sk)
 		err = -EADDRINUSE;
 	} else {
 		rcu_assign_pointer(mrt->mroute_sk, sk);
-		sock_set_flag(sk, SOCK_RCU_FREE);
 		atomic_inc(&net->ipv6.devconf_all->mc_forwarding);
 	}
 	spin_unlock(&mrt_lock);
-- 
2.43.0

