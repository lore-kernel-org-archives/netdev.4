Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168684;
	b=yXON3RRCrpRqXbOrWqll1vlsSqP/1u84hyh8rZxv1WybgQVTiiMSEQTeTE/Ju9zFE7AV
	 MAbcIrklOewVLTDJi8oxs5MxqzFRD0EqtjiHWiL03d1w0tkNJu3KexIt9BVt9eHDkCWVL
	 yh8BEpan1BqSHxOXtnrqhXhKKCbKR/y/cN/pyz14GfLp8hNrqo5dg3OP/2nUURtd3bE23
	 /yNcp99lF4EA3GOGcBb7kFkyhOUT1wj382KvxNFhOtrb0AXHqij/oC87xFgGlld3UlMU5
	 ks2V3W/qfRcU7g4wc5RF8wvuYRG0jYlMsZ2p9YFBEQVmJik6HNuWeAw1jMWKd46l5OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yani8/sJEEqf1p9eJLkM3c8bCoXrieIoN4jJ7w12aP0=;
	b=CTBvkdmlL5d7O12tIR/k5C9WhXlboaPRWR2lTv3omsvjKYOUBytzT7r/dlXrdFgDvQvs
	 TYO9Ld+x/QBM44y2xl+NIB7p0nW3dYbILUPkPYELa2W6YzvAGZDNlxEAH2PRZamzYR1Am
	 h4vCPG9IYCQnpzg28d2BqilZ7n78H+6/W4xowXxgM+GbBSpb7AJV6ho/4s+iyp4AJd42U
	 qfetuSwvmTVm2jA+4EWBJvKpQWq/DC9N5OSSBmoT+DswJNgr0oNN0jSZ+ouY/86d6dHIz
	 JepuWgvgekgvUUtsXQXrPMu4QpD4Skp7XdZOM+b25Y56bUGcm9TyTTGkfXDcw4MLInA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGO6vf3r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABDA606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGO6vf3r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 376371F000DB;
	Fri, 25 Dec 2026 03:18:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798168684;
	bh=yani8/sJEEqf1p9eJLkM3c8bCoXrieIoN4jJ7w12aP0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iGO6vf3rSdYjjBzPbzrSYBaGfdlc6QfPBUTnj0msjr6et3AXVNB0iVaky4EO+qCDR
	 Xd9CeAY6ucJ6W7UALCHO82FEiGKe3nWHBOFCTkscgc8dwq3uChELH3NquWcZuHosMo
	 tjZjvjOghbAFJ9ik8jMO4yqXEHAmZzszkbvs9xmYhvi1LzA9vozFQeQKL25GUFYEvT
	 rWxid6hg2eP1k++fxklVXpew4Gk+MPr3X6oHX/0idKg5vQfttDqCkF5BwBvAlazJFN
	 TJgRfWQdE8pvdkUcsO8H7Crm36xoFF7kcNBoHFnrbmTGDXiEzt2PoNrKKFkUbBPJXh
	 hNHEbORsBtg6A==
From: Sasha Levin <sashal@kernel.org>
To: Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Leon Romanovsky <leon@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jarod Wilson <jarod@redhat.com>,
	Alexandre Cassen <acassen@corp.free.fr>,
	Eren Chou <manbing3@gmail.com>,
	Zizhen Liu <pointerliu@126.com>,
	netdev@vger.kernel.org
Subject: [PATCH net 2/6] bonding: don't call the xfrm callbacks of a nested bond
Date: Thu, 24 Dec 2026 22:17:54 -0500
Message-ID: <20261225031758.2043429-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225031758.2043429-1-sashal@kernel.org>
References: <20261225031758.2043429-1-sashal@kernel.org>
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

If the active slave of a bond is a bond itself, bond_ipsec_dev() returns
it, and the statistics and ESN callbacks call the same function of the
nested bond. That starts again from xs->xso.dev, which is still the
upper bond, and recurses until the stack overflows. A dump of the SAs is
enough:

  BUG: TASK stack guard page was hit at ff65873282b0fff8 [...]
  Oops: stack guard page: 0000 [#1] SMP NOPTI
  Call Trace:
   ___ratelimit+0x8c/0x1a0
   bond_xfrm_update_stats+0x5d/0x110
   bond_xfrm_update_stats+0x88/0x110
   bond_xfrm_update_stats+0x88/0x110
   [...]

This needs an SA with real_dev set while the nested bond is active. In
v6.12 to v6.15 every failover to the nested bond leaves one. Since
commit fd4e41ebf66c ("bonding: Mark active offloaded xfrm_states") it
takes a race, such as an SA that is added during the failover.

Return NULL from bond_ipsec_dev() if the active slave has the callbacks
of a bond. bond_ipsec_offload_ok() then needs no test of its own.

Found while reviewing a fix for a report from slockdep, a static
lock-order checker, and reproduced on an unmodified kernel in a VM. The
slaves are a netdevsim port and a bond. Each round adds 30 SAs with
"ip -batch", writes the nested bond to active_slave meanwhile and runs
"ip xfrm state"; the report came after 1 to 1064 rounds in eight boots.
With this series but without its fifth patch an SA was left behind 56
times and the dump worked each time. The selftests bond_ipsec_offload.sh
and rtnetlink.sh (IPsec part) pass.

Fixes: 96d30bf94109 ("bonding: Add ESN support to IPSec HW offload")
Fixes: 68db604e16d5 ("bonding: support xfrm state update")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/bonding/bond_main.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index ad0c0ffaa9afc..2ec6bdde04273 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -423,6 +423,8 @@ static int bond_vlan_rx_kill_vid(struct net_device *bond_dev,
 /*---------------------------------- XFRM -----------------------------------*/
 
 #ifdef CONFIG_XFRM_OFFLOAD
+static const struct xfrmdev_ops bond_xfrmdev_ops;
+
 /**
  * bond_ipsec_dev - Get active device for IPsec offload
  * @xs: pointer to transformer state struct
@@ -449,6 +451,10 @@ static struct net_device *bond_ipsec_dev(struct xfrm_state *xs)
 	if (!slave)
 		return NULL;
 
+	/* The callbacks of a nested bond would start again from xso.dev */
+	if (slave->dev->xfrmdev_ops == &bond_xfrmdev_ops)
+		return NULL;
+
 	if (!xs->xso.real_dev)
 		return NULL;
 
@@ -682,13 +688,9 @@ static bool bond_ipsec_offload_ok(struct sk_buff *skb, struct xfrm_state *xs)
 
 	rcu_read_lock();
 	real_dev = bond_ipsec_dev(xs);
-	if (!real_dev || netif_is_bond_master(real_dev)) {
-		rcu_read_unlock();
-		return false;
-	}
-
 	rcu_read_unlock();
-	return true;
+
+	return !!real_dev;
 }
 
 /**
-- 
2.53.0

