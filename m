Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168691;
	b=Q4h7IamiOmZNlPVd5JY/QKRjstUQNja4j+/dDP5YUBOQ+vM4RX6bgHvGIwVbAdNnuG0B
	 QEZ3fxILUyNg93J6cQfxS/1dQfzOPZIPTEhEEgsMDE7+0/TDMWuVduqhw9L1ENmpGqZIU
	 KGOPGAlzAuutOSLW3bp7su55bTbrT6kpwi/bV1iERy6DnAE9PZi/Qozu2PcLukzql3DSS
	 zttCEFzNntOTf38kUHdlWcEUO3LhD2e/opRuyJj6MVM2iHM2HKiz48lti3RWGvWu0WWkT
	 rxJq6fMZR95vDdKBwvp+RPWuuEBrg/z0pmXUhVlEu4KhDkq0yyesAnOEuRQkht81mXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168691;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q5ehaBOAJGBThfbfsni40hj7nnqf2m445kH/oEptKWQ=;
	b=tA8Wm7pQK14f1xS7hgGNLInxHTuywhrtnFZD3RFk/N2djr9Dhg1SAyV/tb5mU9s16WjV
	 bUQghDkrYTKFJ/PV6oUV7KOJplG+Ul22EY1okbcjpeaMPqoUMjU0JKlPmzU+Ri28Y2iIw
	 zhLwRPoRF8Z4sckGzGEI8Bf6wJD0zPXWcwO8tfxAZlqGVJgP9hAXsUF5UvblZsDBNnvyK
	 Vp+Yx0QgRQjuZvno6HLTivvvttV5eopq+SPoTRP22375JknbChs2Rq/k19hTfJRCOJngl
	 FSO8hxI9+MLHBQi1kiQUq1Ayi+XHK0n69ZGKYVcQUrSVlLgKNwTikYYdQHPO9RvuPhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JBZ/msKS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B92606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBZ/msKS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6E9C1F000D9;
	Fri, 25 Dec 2026 03:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798168690;
	bh=q5ehaBOAJGBThfbfsni40hj7nnqf2m445kH/oEptKWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JBZ/msKSvlXunMJB1jHP+pDxI0LaDQljKuxUTRV+Y0/Xxgc6ToySM8aYZLk/HgsWE
	 UekGXjlsUyz+zmcNX+GG8tSNwewTZISF2VDhONlQYDWCFm1JqMKhm5QNUA3BJYSJsU
	 CL+SuTVQIoHSdZTa2rEZz1dtXvBiIEdlhBad2eafsgoB/49UHd3KPLL+xkTFo12Hlm
	 juAOPI6RCdO/e1lq+oX7pmpWplu+QKsYkD7aPPDunmv1qOb9zQx1SvfB6ZnconIXWd
	 IrqQQkYTDGrslMibMq9YC48JhrK2bGjbfUyAq2LnUhkQ/jV9PZqlB1Y4lgLmCxS7GX
	 Ofb8hB34BY17Q==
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
Subject: [PATCH net 5/6] bonding: serialize adding an SA with a failover
Date: Thu, 24 Dec 2026 22:17:57 -0500
Message-ID: <20261225031758.2043429-5-sashal@kernel.org>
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

An SA that is added during a failover can end up in the old slave, or in
both. The failover runs under RTNL, bond_ipsec_add_sa() does not, and it
takes ipsec_lock only to put the SA on the list. If the SA is only in
the old slave, the new one can drop its packets. Once the old slave is
gone, deleting the SA reads freed memory:

  BUG: KASAN: slab-use-after-free in bond_ipsec_del_sa+0x72/0x160
  Read of size 8 at addr ff110001053c8308 by task ip/986
  Call Trace:
   bond_ipsec_del_sa+0x72/0x160
   __xfrm_state_delete+0x620/0xa60
   xfrm_state_flush+0x22e/0x480

Hold ipsec_lock from the choice of the slave until the SA is on the
list. bond_ipsec_add_sa_all() first removes what an add has left in the
old slave. Both removals now use the device that has the SA, and both
add paths require a delete callback. Until an SA has moved,
bond_ipsec_dev() returns NULL without a warning and packets are
encrypted in software. bond_ipsec_del_sa() reads real_dev once, since
xfrm can call it without x->lock; closing the race with such a delete
needs a change in net/xfrm. mutex_destroy() moves to bond_destructor(),
as an add or a free can take the lock after bond_uninit().

Found with slockdep, a static lock-order checker, while analysing its
report on ipsec_lock, and reproduced on an unmodified kernel in a VM
with KASAN: the only slave, a netdevsim port, is deleted while
"ip -batch" adds and deletes SAs, and the SAs that are left are flushed
afterwards. The report came within 25 rounds in four of four boots.
Another test there switched the slave and found SAs in both. With this
series tests that delete the slave, switch it or delete the bond during
the adds ran for more than 30 minutes each without a report. For the two
tests that delete a device the kernel had test counters in bonding and a
netdevsim modified to count its SAs under a lock, since its counter
drifts without one. No hardware was used. The selftests
bond_ipsec_offload.sh, bond-eth-type-change.sh,
bond_stacked_header_parse.sh and rtnetlink.sh (IPsec part) pass.

Fixes: 18cb261afd7b ("bonding: support hardware encryption offload to slaves")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/bonding/bond_main.c | 162 ++++++++++++++++----------------
 1 file changed, 80 insertions(+), 82 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index b889f4b83d9f8..d8060c7f9e805 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -455,13 +455,10 @@ static struct net_device *bond_ipsec_dev(struct xfrm_state *xs)
 	if (slave->dev->xfrmdev_ops == &bond_xfrmdev_ops)
 		return NULL;
 
-	if (!xs->xso.real_dev)
+	/* During a failover the SA can still be in the old slave. */
+	if (READ_ONCE(xs->xso.real_dev) != slave->dev)
 		return NULL;
 
-	if (xs->xso.real_dev != slave->dev)
-		pr_warn_ratelimited("%s: (slave %s): not same with IPsec offload real dev %s\n",
-				    bond_dev->name, slave->dev->name, xs->xso.real_dev->name);
-
 	return slave->dev;
 }
 
@@ -485,8 +482,17 @@ static int bond_ipsec_add_sa(struct net_device *bond_dev,
 	if (!bond_dev)
 		return -EINVAL;
 
-	rcu_read_lock();
+	ipsec = kzalloc_obj(*ipsec);
+	if (!ipsec)
+		return -ENOMEM;
+
 	bond = netdev_priv(bond_dev);
+
+	/* Held until the SA is on the list, so that a change of the active
+	 * slave either finds the SA or is seen here.
+	 */
+	mutex_lock(&bond->ipsec_lock);
+	rcu_read_lock();
 	slave = rcu_dereference(bond->curr_active_slave);
 	real_dev = slave ? slave->dev : NULL;
 	netdev_hold(real_dev, &tracker, GFP_ATOMIC);
@@ -498,34 +504,75 @@ static int bond_ipsec_add_sa(struct net_device *bond_dev,
 
 	if (!real_dev->xfrmdev_ops ||
 	    !real_dev->xfrmdev_ops->xdo_dev_state_add ||
+	    !real_dev->xfrmdev_ops->xdo_dev_state_delete ||
 	    real_dev->xfrmdev_ops == &bond_xfrmdev_ops) {
 		NL_SET_ERR_MSG_MOD(extack, "Slave does not support ipsec offload");
 		err = -EOPNOTSUPP;
 		goto out;
 	}
 
-	ipsec = kzalloc_obj(*ipsec);
-	if (!ipsec) {
-		err = -ENOMEM;
-		goto out;
-	}
-
 	err = real_dev->xfrmdev_ops->xdo_dev_state_add(real_dev, xs, extack);
 	if (!err) {
-		xs->xso.real_dev = real_dev;
+		WRITE_ONCE(xs->xso.real_dev, real_dev);
 		ipsec->xs = xs;
-		INIT_LIST_HEAD(&ipsec->list);
-		mutex_lock(&bond->ipsec_lock);
 		list_add(&ipsec->list, &bond->ipsec_list);
-		mutex_unlock(&bond->ipsec_lock);
-	} else {
-		kfree(ipsec);
 	}
 out:
+	mutex_unlock(&bond->ipsec_lock);
 	netdev_put(real_dev, &tracker);
+	if (err)
+		kfree(ipsec);
 	return err;
 }
 
+/* Remove the SAs from the slaves that have them, except from @keep. */
+static void bond_ipsec_unprogram(struct bonding *bond,
+				 const struct net_device *keep)
+{
+	struct net_device *real_dev;
+	struct bond_ipsec *ipsec;
+	bool need_free = false;
+	struct xfrm_state *xs;
+
+	lockdep_assert_held(&bond->ipsec_lock);
+
+	list_for_each_entry(ipsec, &bond->ipsec_list, list) {
+		xs = ipsec->xs;
+
+		spin_lock_bh(&xs->lock);
+		real_dev = xs->xso.real_dev;
+		if (!real_dev || real_dev == keep) {
+			spin_unlock_bh(&xs->lock);
+			continue;
+		}
+		WRITE_ONCE(xs->xso.real_dev, NULL);
+		/* Don't double delete states killed by the user. */
+		if (xs->km.state != XFRM_STATE_DEAD)
+			real_dev->xfrmdev_ops->xdo_dev_state_delete(real_dev, xs);
+		spin_unlock_bh(&xs->lock);
+
+		if (real_dev->xfrmdev_ops->xdo_dev_state_free) {
+			ipsec->old_dev = real_dev;
+			need_free = true;
+		}
+	}
+
+	if (!need_free)
+		return;
+
+	/* Wait for the drivers' RCU readers of the deleted SAs. */
+	synchronize_net();
+
+	list_for_each_entry(ipsec, &bond->ipsec_list, list) {
+		real_dev = ipsec->old_dev;
+		if (!real_dev)
+			continue;
+
+		ipsec->old_dev = NULL;
+		real_dev->xfrmdev_ops->xdo_dev_state_free(real_dev, ipsec->xs);
+	}
+}
+
 static void bond_ipsec_add_sa_all(struct bonding *bond)
 {
 	struct net_device *bond_dev = bond->dev;
@@ -535,12 +582,16 @@ static void bond_ipsec_add_sa_all(struct bonding *bond)
 
 	slave = rtnl_dereference(bond->curr_active_slave);
 	real_dev = slave ? slave->dev : NULL;
-	if (!real_dev)
-		return;
 
 	mutex_lock(&bond->ipsec_lock);
+	/* SAs added after bond_ipsec_del_sa_all() can be in the old slave. */
+	bond_ipsec_unprogram(bond, real_dev);
+	if (!real_dev)
+		goto out;
+
 	if (!real_dev->xfrmdev_ops ||
 	    !real_dev->xfrmdev_ops->xdo_dev_state_add ||
+	    !real_dev->xfrmdev_ops->xdo_dev_state_delete ||
 	    netif_is_bond_master(real_dev)) {
 		if (!list_empty(&bond->ipsec_list))
 			slave_warn(bond_dev, real_dev,
@@ -571,7 +622,7 @@ static void bond_ipsec_add_sa_all(struct bonding *bond)
 		    real_dev->xfrmdev_ops->xdo_dev_state_delete)
 			real_dev->xfrmdev_ops->xdo_dev_state_delete(real_dev,
 								    ipsec->xs);
-		ipsec->xs->xso.real_dev = real_dev;
+		WRITE_ONCE(ipsec->xs->xso.real_dev, real_dev);
 		spin_unlock_bh(&ipsec->xs->lock);
 	}
 out:
@@ -588,11 +639,10 @@ static void bond_ipsec_del_sa(struct net_device *bond_dev,
 {
 	struct net_device *real_dev;
 
-	if (!bond_dev || !xs->xso.real_dev)
+	real_dev = READ_ONCE(xs->xso.real_dev);
+	if (!bond_dev || !real_dev)
 		return;
 
-	real_dev = xs->xso.real_dev;
-
 	if (!real_dev->xfrmdev_ops ||
 	    !real_dev->xfrmdev_ops->xdo_dev_state_delete ||
 	    netif_is_bond_master(real_dev)) {
@@ -605,60 +655,8 @@ static void bond_ipsec_del_sa(struct net_device *bond_dev,
 
 static void bond_ipsec_del_sa_all(struct bonding *bond)
 {
-	struct net_device *bond_dev = bond->dev;
-	struct net_device *real_dev;
-	struct bond_ipsec *ipsec;
-	bool need_free = false;
-	struct slave *slave;
-
-	slave = rtnl_dereference(bond->curr_active_slave);
-	real_dev = slave ? slave->dev : NULL;
-	if (!real_dev)
-		return;
-
 	mutex_lock(&bond->ipsec_lock);
-	list_for_each_entry(ipsec, &bond->ipsec_list, list) {
-		if (!ipsec->xs->xso.real_dev)
-			continue;
-
-		if (!real_dev->xfrmdev_ops ||
-		    !real_dev->xfrmdev_ops->xdo_dev_state_delete ||
-		    netif_is_bond_master(real_dev)) {
-			slave_warn(bond_dev, real_dev,
-				   "%s: no slave xdo_dev_state_delete\n",
-				   __func__);
-			continue;
-		}
-
-		spin_lock_bh(&ipsec->xs->lock);
-		ipsec->xs->xso.real_dev = NULL;
-		/* Don't double delete states killed by the user. */
-		if (ipsec->xs->km.state != XFRM_STATE_DEAD)
-			real_dev->xfrmdev_ops->xdo_dev_state_delete(real_dev,
-								    ipsec->xs);
-		spin_unlock_bh(&ipsec->xs->lock);
-
-		if (real_dev->xfrmdev_ops->xdo_dev_state_free) {
-			ipsec->old_dev = real_dev;
-			need_free = true;
-		}
-	}
-
-	if (!need_free)
-		goto out;
-
-	/* Wait for the drivers' RCU readers of the deleted SAs. */
-	synchronize_net();
-
-	list_for_each_entry(ipsec, &bond->ipsec_list, list) {
-		real_dev = ipsec->old_dev;
-		if (!real_dev)
-			continue;
-
-		ipsec->old_dev = NULL;
-		real_dev->xfrmdev_ops->xdo_dev_state_free(real_dev, ipsec->xs);
-	}
-out:
+	bond_ipsec_unprogram(bond, NULL);
 	mutex_unlock(&bond->ipsec_lock);
 }
 
@@ -680,7 +678,7 @@ static void bond_ipsec_free_sa(struct net_device *bond_dev,
 
 	real_dev = xs->xso.real_dev;
 
-	xs->xso.real_dev = NULL;
+	WRITE_ONCE(xs->xso.real_dev, NULL);
 	if (real_dev->xfrmdev_ops &&
 	    real_dev->xfrmdev_ops->xdo_dev_state_free)
 		real_dev->xfrmdev_ops->xdo_dev_state_free(real_dev, xs);
@@ -6106,6 +6104,10 @@ static void bond_destructor(struct net_device *bond_dev)
 {
 	struct bonding *bond = netdev_priv(bond_dev);
 
+#ifdef CONFIG_XFRM_OFFLOAD
+	mutex_destroy(&bond->ipsec_lock);
+#endif /* CONFIG_XFRM_OFFLOAD */
+
 	if (bond->wq)
 		destroy_workqueue(bond->wq);
 
@@ -6192,10 +6194,6 @@ static void bond_uninit(struct net_device *bond_dev)
 		__bond_release_one(bond_dev, slave->dev, true, true);
 	netdev_info(bond_dev, "Released all slaves\n");
 
-#ifdef CONFIG_XFRM_OFFLOAD
-	mutex_destroy(&bond->ipsec_lock);
-#endif /* CONFIG_XFRM_OFFLOAD */
-
 	bond_set_slave_arr(bond, NULL, NULL);
 
 	list_del_rcu(&bond->bond_list);
-- 
2.53.0

