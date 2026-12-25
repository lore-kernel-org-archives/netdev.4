Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168693;
	b=XyzXilMZ6438LUMMrXY11EkXedzAHs5AdPUQXwpHZCQ/FVmgicIeVO4/ogfcZyIRnN9A
	 1TFcPwEFmmqpPBRRSMcfd4LYvAAM4ae0eqNIwjsxunVmJnunU2wzaDrZSeDceARzdj+EU
	 6le0+ffuOZBprHNwyRV6UcCSdvW6j+4SM88p0PBC1xUrpbDEbrYaFRUCkYQJGpAf6KVY7
	 E0yUJ2n+khbDhouwCNJrOzjelnxRvIV2wXLeZnqSXl5YsYcmPkFnyq7TYPCkc7VbTd4wc
	 k5CEhzTt2DyHtdpSrRJz7VnJkrlIpCiBs+myjwBuXxG2+7hTcyuWtt4gFAHOUpPgftg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HgRMP8FGT/ssFl9ZQRLwiVS0qJ1gnRFo5jxguT51Hts=;
	b=cUMhmO+qCoKSuw79ddgP2W2wgkRDKH9jgO0Trr8W8xJCyNd47UDujgoCzvjCv4sGytQi
	 NJmzq6mj50ZiyIQ2TwvwRh5Pa1ghyk11mILrTR0k5HlaXwxujgNk9d/Tfh6R6Xk8JDjrH
	 ZAvxkXR2U/O2WNsB/24+TQ9g2jG7FMr1KClwALG6Yw/T1xZwDmDr5TFHTnHkDmdLz9WzA
	 n7uPG7pfquPQgZqScK4M/gop+gGLjfoRhmC09Es9HOWznaQuJjP/viqtmRk7CeyawxATF
	 Q7n0v4Ot/4WzDxvGhqui9wiZJntq4z0Bs4iZtxEndKt3pOXubuI7U6W+zSoCiZnkXKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Za9BcHTc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FAF606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Za9BcHTc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183E21F000DC;
	Fri, 25 Dec 2026 03:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798168693;
	bh=HgRMP8FGT/ssFl9ZQRLwiVS0qJ1gnRFo5jxguT51Hts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Za9BcHTcJPlWM96Rla7gFd8yNsOWoRvNjPrNUoYBFx+uMgf8X9LMO1MpBr+/oT4+6
	 f+U6SfxiVVC82UlvbiZJSp/qooOlxhCv04cjgaNMMAGOLUBD28TFL59bRy8rTHfizU
	 jNNjl5cs1FFkNpVnetAWC63DTOlriq2jBY/Gx2JxsfhacRvuXVv/caW7WX/F6/Cme6
	 /P3d3BSK9ct7XH4XhrFGbJyOKLUfi3c0BJxElPYkVnZgQJVcXmdD/R3qJDx7OeMEMY
	 528chTUv+Y18iF8qom2EBhm8I7HoTOrHFWtSSzkZfgYF/+q9SDMgKC7QU81lnvaOKt
	 CFPdDtGX+DiCw==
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
Subject: [PATCH net 6/6] bonding: don't offload dead xfrm states to the new slave
Date: Thu, 24 Dec 2026 22:17:58 -0500
Message-ID: <20261225031758.2043429-6-sashal@kernel.org>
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

A failover while SAs are deleted can read freed memory.
bond_ipsec_add_sa_all() passes deleted SAs to the driver of the new
slave too. A deleted SA stays on the list until bond_ipsec_free_sa()
runs, and by then xfrm_state_gc_destroy() can have freed its keys:

  BUG: KASAN: slab-use-after-free in nsim_ipsec_add_sa+0xd1b/0x1210
  Read of size 4 at addr ff1100010dc65fc4 by task sh/938
  Call Trace:
   nsim_ipsec_add_sa+0xd1b/0x1210
   bond_change_active_slave+0x195e/0x22b0
   bond_option_active_slave_set+0x3a3/0x4d0

Skip dead SAs and hold a reference to the others while the driver uses
them. The test after the add stays, since an SA can still be deleted
during the add.

A skipped SA must not point to the old slave any more. This needs
"bonding: serialize adding an SA with a failover", which clears that
pointer first.

Found while reviewing a fix for a report from slockdep, a static
lock-order checker, and reproduced on an unmodified kernel in a VM with
KASAN: 30 offloaded SAs on a bond with two netdevsim slaves are deleted
with "ip -batch" while a loop writes the two slaves to active_slave. The
report came within 45 rounds in three of three boots. With this series
the same test ran twice for 35 minutes without a report. That kernel had
test counters in bonding and a netdevsim modified to count its SAs under
a lock, since its counter drifts without one and it then refuses adds.
The selftests bond_ipsec_offload.sh and rtnetlink.sh (IPsec part) pass.

Fixes: d2fddbd34799 ("bonding: Fix multiple long standing offload races")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/bonding/bond_main.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index d8060c7f9e805..bf36da9df0beb 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -579,6 +579,7 @@ static void bond_ipsec_add_sa_all(struct bonding *bond)
 	struct net_device *real_dev;
 	struct bond_ipsec *ipsec;
 	struct slave *slave;
+	bool dead;
 
 	slave = rtnl_dereference(bond->curr_active_slave);
 	real_dev = slave ? slave->dev : NULL;
@@ -605,9 +606,21 @@ static void bond_ipsec_add_sa_all(struct bonding *bond)
 		if (ipsec->xs->xso.real_dev == real_dev)
 			continue;
 
+		/* The keys of a dead state can be freed before
+		 * bond_ipsec_free_sa() takes it off the list.  The reference
+		 * keeps them for the driver.
+		 */
+		spin_lock_bh(&ipsec->xs->lock);
+		dead = ipsec->xs->km.state == XFRM_STATE_DEAD ||
+		       !refcount_inc_not_zero(&ipsec->xs->refcnt);
+		spin_unlock_bh(&ipsec->xs->lock);
+		if (dead)
+			continue;
+
 		if (real_dev->xfrmdev_ops->xdo_dev_state_add(real_dev,
 							     ipsec->xs, NULL)) {
 			slave_warn(bond_dev, real_dev, "%s: failed to add SA\n", __func__);
+			xfrm_state_put(ipsec->xs);
 			continue;
 		}
 
@@ -624,6 +637,7 @@ static void bond_ipsec_add_sa_all(struct bonding *bond)
 								    ipsec->xs);
 		WRITE_ONCE(ipsec->xs->xso.real_dev, real_dev);
 		spin_unlock_bh(&ipsec->xs->lock);
+		xfrm_state_put(ipsec->xs);
 	}
 out:
 	mutex_unlock(&bond->ipsec_lock);
-- 
2.53.0

