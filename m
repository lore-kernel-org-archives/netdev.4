Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168689;
	b=KF6K1c2YpKN1DMkDSY8n4mIiYQQINhAKwlj/BJaiDeYRL+snWBOHIOCIAIHkIvyjAe+A
	 iPeTUiCc/cqbZJYGmFEZnPCi1twvWgcPCFas8wMXMjobI5IKoEd1qEbKdjK82IgIgk4hR
	 KdbXMYgv3UDGt8zOmjnltAD+LCuBjoXlPmm5Pr5dXnt6da0j7T09uiv8KifFC5cgXf0qU
	 YZXTCBBPkTGvlfxj+CnN8mQEgHk7xKkT1S8nLb9yeJrTvA5iJu8wwTx+j1gXzEcM/kaR3
	 y/McxhQEuvnV9XTv4jbjCoJ2mUJElAbQ8z+9jSjEIHAOXfELMgcNDMhfdpNJZI798RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=s//JDU2RJoh44CgmaSjaMxgEBtf5ceIy5KGcZCXzvG8=;
	b=Mmf21VBrdHPKYsxKV2b3OcAAl1jUlOUZ3gOzfUxr7cKV3YiJiFK33JDRwi/WsFX7m3k5
	 +aKenx45WB07sRYE0wSKaAFqAa1nOctx4rwD70kohuAcunRXj7R2x3rY9dvSDEq+7pzvD
	 VJx6gNSzQ9HTg4ECshulUZyrPAuztinwUhPzBYCFodbzu1vADTrfQDghJFROPB+b7tAne
	 2A9XHWevl+u4pGA3AChlwft9/mzgu61NXVWweTBW2Sl6GCyLhx0GzsXm+Hk6zK4cMbIve
	 H3ed0Q2WqgZ/hsngRyfQifGn5AfqrkrAnGuMIVgstS0lusGANgUC7CeNkb2adP6IfJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WGkW/AY+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A05606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGkW/AY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A34511F000DB;
	Fri, 25 Dec 2026 03:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798168688;
	bh=s//JDU2RJoh44CgmaSjaMxgEBtf5ceIy5KGcZCXzvG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WGkW/AY+gEJeqshoVm0T8Shp98cGvv4hPVyisGgSpnx4QHk8QbMLCZ7eBlJtMIX1J
	 LhRV4sqhiHjqojV5tHLuWcv9nRuSGQVw8M0QSOhAnLBhuXmUg8GcLx6VZ+xZQv6rB/
	 U4KWR7a6QRlMTx89Eg5eg5Ph8vTprqu67eAe/6+SLSIdDXIesvDrQJV1vGQtCcNJfS
	 9GHC3l68YY3Eq8X6ZNpO1r/rsF8fJVHt3iscGRzgj4SbcGEJaoBNA/ujFE1BTJ6XJi
	 qBzi31R8uEirqYL0XBXR5hXtY6A4gSyGyhjwaMrITEJuljUHlmTUFvIraX4iyzCI9z
	 lFMsh0ORhNSiA==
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
Subject: [PATCH net 4/6] bonding: wait for RCU readers before freeing the old slave's SAs
Date: Thu, 24 Dec 2026 22:17:56 -0500
Message-ID: <20261225031758.2043429-4-sashal@kernel.org>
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

A packet that is received during a failover can use a freed SA.
bond_ipsec_del_sa_all() calls the delete and the free callback of the
old slave's driver back to back, but mlx5 looks up the SA under RCU in
the receive path. xfrm's device flush waits between the two calls since
commit d4a171f1bcd6 ("xfrm: Wait for an RCU grace period before freeing
device state").

Delete all SAs first, wait once with synchronize_net() and then free
them. real_dev is cleared together with the delete, so remember the
device in struct bond_ipsec for the free.

The problem came up in the review of that commit. Zizhen Liu posted a
fix on 2026-12-12 and withdrew it, because it called synchronize_rcu()
under RTNL and left out the delete in bond_ipsec_add_sa_all(). The last
patch of this series, "bonding: don't offload dead xfrm states to the
new slave", takes a reference there, which keeps xfrm's own grace period
after that delete.

Reproduced in a VM with KASAN on a kernel modified for it, since
netdevsim has no free callback: a changed netdevsim frees its entry
there while a thread reads the entries under RCU. The use after free
came in the first round in each of three boots. With this series the
thread held an entry during its removal 112967 times without a report.
Not tested on mlx5. The selftests bond_ipsec_offload.sh and rtnetlink.sh
(IPsec part) pass.

Fixes: ec13009472f4 ("bonding: implement xdo_dev_state_free and call it after deletion")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/bonding/bond_main.c | 26 ++++++++++++++++++++++----
 include/net/bonding.h           |  2 ++
 2 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 4904e6cf6bbf9..b889f4b83d9f8 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -504,7 +504,7 @@ static int bond_ipsec_add_sa(struct net_device *bond_dev,
 		goto out;
 	}
 
-	ipsec = kmalloc_obj(*ipsec);
+	ipsec = kzalloc_obj(*ipsec);
 	if (!ipsec) {
 		err = -ENOMEM;
 		goto out;
@@ -608,6 +608,7 @@ static void bond_ipsec_del_sa_all(struct bonding *bond)
 	struct net_device *bond_dev = bond->dev;
 	struct net_device *real_dev;
 	struct bond_ipsec *ipsec;
+	bool need_free = false;
 	struct slave *slave;
 
 	slave = rtnl_dereference(bond->curr_active_slave);
@@ -637,10 +638,27 @@ static void bond_ipsec_del_sa_all(struct bonding *bond)
 								    ipsec->xs);
 		spin_unlock_bh(&ipsec->xs->lock);
 
-		if (real_dev->xfrmdev_ops->xdo_dev_state_free)
-			real_dev->xfrmdev_ops->xdo_dev_state_free(real_dev,
-								  ipsec->xs);
+		if (real_dev->xfrmdev_ops->xdo_dev_state_free) {
+			ipsec->old_dev = real_dev;
+			need_free = true;
+		}
 	}
+
+	if (!need_free)
+		goto out;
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
+out:
 	mutex_unlock(&bond->ipsec_lock);
 }
 
diff --git a/include/net/bonding.h b/include/net/bonding.h
index fbd49a52b7378..4c2e5605d134d 100644
--- a/include/net/bonding.h
+++ b/include/net/bonding.h
@@ -208,6 +208,8 @@ struct bond_up_slave {
 struct bond_ipsec {
 	struct list_head list;
 	struct xfrm_state *xs;
+	/* the SA is deleted from this device but not freed yet */
+	struct net_device *old_dev;
 };
 
 /*
-- 
2.53.0

