Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450257;
	b=sgbf6Y6UwIR5DSMqAC7Z2wWa1SO/0n+0jHK94DfZ5p1IenODUdeTSxXzb8PdbO0xnjrU
	 +YNvSdW11AUBLKgqKyQkmwcYdmvvkiIYuyXnyoNBdKooqRqev6yyXxnrQIzo7Bk7Ewbfg
	 cae/9BVY38weRd4f+0CgzHUFY6CrjZuEAj68jb7ZmsBKM8poi5wwaLvqo/B9uz9evflSg
	 yFtMTwDjqHWQ6Cy+XXyxCTQ5MqpPpZLPCfSPVHpf6eVhqhoVeYN1C4UV6vhbnOcDmeUgn
	 1IaivpuylaW225OSZVWgUy81e86nOiYP878R4UF6WkBmwaoJW/aCNgx8MBzWddL/ZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wAkYCX2aNNmmx29N9zhwq4rsav82mVK209BK4RaiuuE=;
	b=5JcjxuWslKO/TKFOSCgoSFwPBeI6serAsx9nG9b4oPn0KDsni1YXZ51MRxrm59eBEkLJ
	 LQg8kiWu2FzPNDrMG6ejkUZuygNk4KBPePtu1eGIoFrxF3uSdTy6iWupGpgmrP8J7B06A
	 kclCtU5GjpoWCtaLsEMjxeU8yi6o9s6oUSrQvjh/jaglCFSs/lX9A9EiAF31RlzVM+n5p
	 WBDB2UyFxVuZWWeH1GgHaqYVgZaVW+C+xW6TVjAX0JSsDJMAyre04jOpwHEE023fclDsk
	 j16yYiZiBCx47z0aZcm6sEM2fbYjcR7IdRbz3jhp6JM3kAuOH2ek2tnmoWJ5oPDkIDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgkHaCMT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46986606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgkHaCMT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C731F00936;
	Wed, 16 Dec 2026 19:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450256;
	bh=wAkYCX2aNNmmx29N9zhwq4rsav82mVK209BK4RaiuuE=;
	h=From:To:Cc:Subject:Date;
	b=dgkHaCMTMrSrwVamRstjUqzfHQBSiFds2OtlzeJNxiSN0ZfDvEEPa0GbsFJ9rdTB2
	 xH/ScoKgb7QzxsMna+YYKDFeeBuxgjs1GyRzzJIvwYNumtQfo2yYRbCtkYagwHLwk+
	 i8QWHldbG1PIC6nHTibFk6SWshJpvpm3hOWRh/ZjYmsaVy72t4DhMKOnVxc7Ubbjk4
	 q3oJ0IDm93TxUAPPh7hD6Vg+d6DQuMWhjZjhfI/4E1FT6uC1ghGpOLBZ0k33Ov61MY
	 I1h5p6KkZ9eR+xCEQlUeSU7bGVmpA3msx7KVL3EUCnscCRsuCTRLQvz9f1Qr2gapAF
	 ZQLNNPeQHBc9w==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>
Subject: [PATCH net 0/2] ipv6: fix races between route add and nexthop replace
Date: Wed, 16 Dec 2026 20:44:10 +0100
Message-ID: <20261216194412.603152-1-edumazet@kernel.org>
X-Mailer: git-send-email 2.53.0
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

Since IPv6 route additions no longer hold RTNL, a nexthop can be
replaced while an IPv6 route using it is being added. If the new
nexthop is IPv4, the route can end up linked to it, and the first
attempt to dump or notify the route dereferences a NULL fib6_nh.

Patch 1 fixes the race between the nexthop checks and the route
insertion, as reported by Manas. The reproducer runs as an unprivileged
user in a new user and network namespace.

Patch 2 fixes the RTA_PREFSRC validation in ip6_route_info_create_nh(),
which can also see a NULL fib6_nh, and used the fib6_nh after
rcu_read_unlock(). This one was found by an AI coding assistant while
working on the first issue, and was not triggered.

Patch 2 relies on patch 1 to reject routes using a nexthop that
became unsuitable for IPv6.

Eric Dumazet (2):
  nexthop: fix race between nexthop replace and IPv6 route add
  ipv6: fix nexthop race in ip6_route_info_create_nh() prefsrc check

 include/net/nexthop.h |  3 ++-
 net/ipv4/nexthop.c    | 43 +++++++++++++++++++++++++++++++++----------
 net/ipv6/ip6_fib.c    | 24 ++++++++++++++++++++----
 net/ipv6/route.c      | 19 +++++++++++++------
 4 files changed, 68 insertions(+), 21 deletions(-)


base-commit: f998ab28f0c6bbb102422bdec090ed008ddc5103
-- 
2.53.0

