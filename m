Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012856;
	b=eXFTqMQiEkkmLJtDGWS57dbIs8rPaHdXlO3QxNACy6yXprFi0rxvhnOTppN/57mPwJXd
	 aybMQLU6Eh4dJHZUB4B+Pl7Qb0l/38CGxH0ZZzlHtJaugmgjzXju6TF74I+hSURuotVh7
	 SCz6os4rC8hhRIvI7b4AFqgd1OkHvagoLPRc2XUggUWA3SseuFccYcEwaxMSJw8LG/08K
	 qT4bllhN7wWgiY13GKTuS5TufairG92WAOOtN2FrN+4aFykUVtFvA/A8pAgS0e9PqF/BO
	 RbtblpA8VdPEZTnqR63lBh/cNE9axgB9i5rwGyQSCQkyLRaRKYSdC45n1IDmj+34zJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012856;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=2svht0P9iAvspRtYcc3x2PRpUg39LsdZuPCxkgiBsn8=;
	b=T4lCKa1QgC+cBkyZLBQ4lTbNHQV7Mc6eC5dlU45itBCE9WHE5cKpzZr3LfozNo8O2B8Q
	 kqGHOTOpAqJm6xkH+QQ85hoVGBdlCtoLxN7uXQk5WNGa4GMalw7O0OVHW/JL7wtq7CT6d
	 j3H4N8FsUz1N4Jd9NmiUg2r4rTyVki7dBgORlLVyoQF1FjNCrMl5repYzfDl0quB1TrMH
	 0KcoUrn5O72UsPLhKlBzv1MZKvRqzuKLjP7eOzqIjO4DGO4URBY6k731N4OlmcYnuOOZu
	 1Zk19l6cDYIfqIXhQ+uln78wVLtQTGix49aYKHdDlKJyq/2JSCb0kI3ceNCMOYTc9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=AQ2W2LsY;
	arc=none smtp.remote-ip=220.197.31.9
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACD760A2604
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 18:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACD760A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=AQ2W2LsY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=2s
	vht0P9iAvspRtYcc3x2PRpUg39LsdZuPCxkgiBsn8=; b=AQ2W2LsY3BjUhEOfJP
	4AJ/CvNXVKSy7sneQLU6RBz4pD9BedkedWQkfmbIwcR/e+Ul4V85jKSO+f87DW5V
	cyIMe2LoGEd+jrVgSPgpklvn2toDfU6/BIRrRLBEY1haKzHsh8Wl79eaKsPGnTw5
	W2GvjFSNS8/TmWVltZ5oJNHJw=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDXv8NHPRxrzZBREw--.50129S2;
	Sat, 12 Dec 2026 02:13:27 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Kirill Tkhai <tkhai@ya.ru>,
	netdev@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net] ipv6: ip6mr: hold lock_sock() when setting SOCK_RCU_FREE in ip6mr_sk_init()
Date: Sat, 12 Dec 2026 02:13:24 +0800
Message-Id: <20261211181324.246742-1-pointerliu@126.com>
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
X-CM-TRANSID:_____wDXv8NHPRxrzZBREw--.50129S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw4xGw1rXFW5try8tr4ruFg_yoW5JryDpr
	ZIkFWqga18A34UWwn3WFW8ur1DGw1FkrW3Cr48urs7Cw15KrWSqF1IkrZrtFn0kFW3Zw17
	Zry8Ka18uaykuaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEK9aDUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqgdCyWscPUczXQAA3F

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
SOCK_RCVTSTAMPNS and SOCK_TIMESTAMP after calling net_enable_timestamp())
can therefore have their newly set sk_flags bits overwritten, losing
socket timestamp flags and leaving netstamp_needed_key imbalanced when
__sk_destruct() later skips net_disable_timestamp().

Set SOCK_RCU_FREE under lock_sock(sk) before acquiring rtnl_lock().

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified before and after the fix
in QEMU on mainline v7.4-rc6 (concurrent MRT6_INIT and SO_TIMESTAMPNS
reproduced lost SOCK_RCVTSTAMPNS and SOCK_TIMESTAMP bits within 8
iterations before the fix vs 0 losses in 16,384 iterations after).

Fixes: a366e300ae9f ("ip6mr: remove synchronize_rcu() in favor of SOCK_RCU_FREE")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 net/ipv6/ip6mr.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/ip6mr.c b/net/ipv6/ip6mr.c
index b7ae220d6b21..8a03f321c97b 100644
--- a/net/ipv6/ip6mr.c
+++ b/net/ipv6/ip6mr.c
@@ -1628,6 +1628,10 @@ static int ip6mr_sk_init(struct sock *sk)
 	struct mr_table *mrt;
 	int err = 0;
 
+	lock_sock(sk);
+	sock_set_flag(sk, SOCK_RCU_FREE);
+	release_sock(sk);
+
 	rtnl_lock();
 	mrt = __ip6mr_get_table(net,
 				raw6_sk(sk)->ip6mr_table ? : RT6_TABLE_DFLT);
@@ -1641,7 +1645,6 @@ static int ip6mr_sk_init(struct sock *sk)
 		err = -EADDRINUSE;
 	} else {
 		rcu_assign_pointer(mrt->mroute_sk, sk);
-		sock_set_flag(sk, SOCK_RCU_FREE);
 		atomic_inc(&net->ipv6.devconf_all->mc_forwarding);
 	}
 	spin_unlock(&mrt_lock);
-- 
2.43.0

