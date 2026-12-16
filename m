Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450264;
	b=gTYSGLE1SC3fXrq/FGBczi1jIjtyw32Z7Q6Sbo/QK7cwi8EcuNZVjzFYw9mJT8S3jD5N
	 gNj3pWSzevHym36pVt0af2ty7V3MXydv+V8b9EodFGqxWIBL+70K7wv4m4+z12oHgAoq7
	 RAdbNcTHUQ4DGUpQaGNfPRHCMXXWTIQy1sE3G0XzyrjXGNCJVqzG2GQ4VOyGqPRHBYgr0
	 e2D2kmjWhvWxw0+bgJ+etb3o6sy/AQTGDXl8Nt8gZOJuHUNjKOqAN/k04ii4I8MaawfNM
	 0TTiz6Rsat/EYrsVumxbQVYk//0vtIGiL0rTpjaoj6s0ekCDM5Onc+agweThCMCIUEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ikVscFzcZOt+0XiU31pMExyAm+XOFelvsRZhxlQqWWk=;
	b=H/eKdThTC+ZoJMxIRQtzk5jeMae8WscH7Vza3xnTzRXJElNcBGHrYyKnMC4J/8dazVRG
	 TK70B3AvzwXN/8VIl+0NjbqjZjXmFLcY0EI5U9n2B3Gqnh8PpV7n2isU8pLEqUAqHMiLr
	 jkpi8meSW+jJqrOHoU8ri0v6QfBB5ItJrmve8jm3ZCc/wxF/4qFgeu0INL4hlPNkJxFQl
	 QwLYJxqbxeWV1+vW7+XyuaTWdDLZgitN9CUnjrLsBRkjm5Nx1SoWzEPdmqSGACku/kf67
	 //nogw19ibhbhYlOSggZk3gkNW4/vwfXpl9/O19Eoo113VMmqcFwWhZBLb/UF6G5PJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGCfOG+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F205606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGCfOG+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB921F00936;
	Wed, 16 Dec 2026 19:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450264;
	bh=ikVscFzcZOt+0XiU31pMExyAm+XOFelvsRZhxlQqWWk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EGCfOG+axxfTuIP/vpswboWpEfnGhznuyE4I2igPPC2qnOydTU/ld2JIPvXphfE5z
	 pmlBB1Tpz08o88yK7Q4ctC5OOjnyzZ/fDT5+uj/gpAMnNK39peJsTJIpKVBjb+fSf4
	 6iRViWWsWQpL6Dk7tNRyJhnADK/iF1Zz8mfjqHV36Dfne8xT48FIiUwOANdyWmfASG
	 lSiAM2le8PKC/4CkFzxD0MOTWCI3+mdg2J7RO1PtF9HNyZeeRS+fNjqgomMPAhwTRS
	 ICDWvSECWmxfOxmmhKJoFsVYsH5r9bdtmbDLStV1YT5U222UU8avzxFH/h6PBuOok+
	 +LxL61qgPLUGQ==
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
Subject: [PATCH net 2/2] ipv6: fix nexthop race in ip6_route_info_create_nh() prefsrc check
Date: Wed, 16 Dec 2026 20:44:12 +0100
Message-ID: <20261216194412.603152-3-edumazet@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216194412.603152-1-edumazet@kernel.org>
References: <20261216194412.603152-1-edumazet@kernel.org>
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

ip6_route_info_create_nh() gets the fib6_nh of the route nexthop
under rcu_read_lock(), then uses it after rcu_read_unlock() to
validate RTA_PREFSRC.

Since IPv6 route additions no longer hold RTNL, the nexthop can be
replaced concurrently:

- If it is replaced by an IPv4 nexthop between fib6_check_nexthop()
  and nexthop_fib6_nh(), the latter returns NULL, which is then
  dereferenced.

- Once the replace completes, the old nh_info is attached to the
  temporary nexthop, which is released, and freed after an RCU grace
  period, while fib6_nh->fib_nh_dev can still be read.

Look up the fib6_nh and call ipv6_chk_addr() under rcu_read_lock(),
and handle a NULL fib6_nh. A route using a nexthop that became
unsuitable for IPv6 is then rejected, either here or by
fib6_add_rt2node_nh().

Found by an AI coding assistant, by code inspection while fixing the
race reported in the previous patch. Not reproduced: the reproducer for
that issue does not use RTA_PREFSRC. Tested with all tests of
tools/testing/selftests/net/fib_nexthops.sh, including the torture
tests, on KASAN and PROVE_LOCKING/PROVE_RCU kernels.

Fixes: 169fd62799e8 ("ipv6: Get rid of RTNL for SIOCADDRT and RTM_NEWROUTE.")
Cc: Kuniyuki Iwashima <kuniyu@google.com>
Cc: David Ahern <dsahern@kernel.org>
Cc: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
 net/ipv6/route.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 824f73ef452533334299d73cb63b8bc384a48842..9e51424224a5a84ae35f0eef0925ece3d9bb320f 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -3882,7 +3882,6 @@ static int ip6_route_info_create_nh(struct fib6_info *rt,
 				    struct netlink_ext_ack *extack)
 {
 	struct net *net = cfg->fc_nlinfo.nl_net;
-	struct fib6_nh *fib6_nh;
 	int err;
 
 	if (cfg->fc_nh_id) {
@@ -3908,7 +3907,6 @@ static int ip6_route_info_create_nh(struct fib6_info *rt,
 		}
 
 		rt->nh = nh;
-		fib6_nh = nexthop_fib6_nh(rt->nh);
 
 		rcu_read_unlock();
 	} else {
@@ -3918,8 +3916,6 @@ static int ip6_route_info_create_nh(struct fib6_info *rt,
 		if (err)
 			goto out_release;
 
-		fib6_nh = rt->fib6_nh;
-
 		/* We cannot add true routes via loopback here, they would
 		 * result in kernel looping; promote them to reject routes
 		 */
@@ -3930,9 +3926,20 @@ static int ip6_route_info_create_nh(struct fib6_info *rt,
 	}
 
 	if (!ipv6_addr_any(&cfg->fc_prefsrc)) {
-		struct net_device *dev = fib6_nh->fib_nh_dev;
+		struct fib6_nh *fib6_nh;
+		bool ok;
+
+		/* Without RTNL, the nexthop can be replaced at any time:
+		 * nexthop_fib6_nh() may return NULL, and the old nh_info
+		 * is freed after an RCU grace period.
+		 */
+		rcu_read_lock();
+		fib6_nh = rt->nh ? nexthop_fib6_nh(rt->nh) : rt->fib6_nh;
+		ok = fib6_nh &&
+		     ipv6_chk_addr(net, &cfg->fc_prefsrc, fib6_nh->fib_nh_dev, 0);
+		rcu_read_unlock();
 
-		if (!ipv6_chk_addr(net, &cfg->fc_prefsrc, dev, 0)) {
+		if (!ok) {
 			NL_SET_ERR_MSG(extack, "Invalid source address");
 			err = -EINVAL;
 			goto out_release;
-- 
2.53.0

