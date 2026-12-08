Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734977;
	b=09KvpH0usdLuOgNk8nlT09RBb8Z7KbZyPKHeSMdkK7bSQAejBfk10hYs8/BBtu2PAITp
	 73Cc0Vx2UHiX7QqS+coO0YXha6Tl0a/PDYhbRKtWWXVAUFiqv9nv+l++Daou8PneL75Cm
	 g8ITLUMZZra4oQRjzsv74doUwsrHI/dtpzGd7bjZY6JO/B4ulxjUmPGIBYrzQoZFaFmkF
	 dNfla5Sw+7pu8vI+egtxSGIUGu5ATAMc0WvLzr/tv63rbPqR22AItxPrDt+bYnaid2gnG
	 weFAQhybdu+YYAIh7un91iNeIcyMmJnItgbBv4oMbylZfS0dA9T2+iMU+XbQa7eAXvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734977;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LhGFCyGFJ/YBR1YOVyzDFzvlNOGLWAUrkxpVGklqkgc=;
	b=idGEOJdx9OEje2+U8Q6YlogoolaJv0MrfxOcmwPc8CBIZZAwxenFrr87+wVtjjsk84LZ
	 L1ObKdCAntMdLbOr13OlyhmLAbvKiz1KVX/btf+7YmIT6+uRuOSi8LDX9037NLjhk830p
	 nSbSm4bbJx8zmMSNrj+2hcacPpEq7K7k8I4wcX6L6LN4K2oLMbTHqa7dG48Y+9we1o1Nw
	 wmyLG3bQzcZ76U1PiqG7halK4hIRDIoidPKOfVfG6RZdAqWuQlA5vhQ4SmuLVCXwqD9EG
	 VAcfDxZzcSjNxWjadcg9PDuF4nYV5/p1nj1pPOdkBlfFC2FM8bPx1+6OKdHPGdQwDcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="QBAuLD/B";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A745606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 13:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A745606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QBAuLD/B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Lh
	GFCyGFJ/YBR1YOVyzDFzvlNOGLWAUrkxpVGklqkgc=; b=QBAuLD/BT14fvxNUFV
	cc3Qb6oyTUTmppVkWk8aVJhtZywV/b/K9/pXpoI/+EiWYb/mrB4WM/hGoM/JnueU
	VpfCoRdeszvsUXyavJ4YXY8QPePjZFqz9vmwv/+eaMAlsimH8HZylmW5GtlTDamD
	IkQqJwvPP881OIPwu4lo2akh4=
Received: from colol4bi5.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDnb7nK_xdrcjNpKg--.20015S2;
	Tue, 08 Dec 2026 21:02:03 +0800 (CST)
From: Binbin Deng <18983559317@163.com>
To: shshaikh@marvell.com,
	manishc@marvell.com,
	GR-Linux-NIC-Dev@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	Binbin Deng <18983559317@163.com>
Subject: [PATCH net-next v1] qlcnic: fix use-after-free of learned MAC filters
Date: Tue,  8 Dec 2026 21:02:00 +0800
Message-ID: <20261208130201.93748-1-18983559317@163.com>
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
X-CM-TRANSID:QCgvCgDnb7nK_xdrcjNpKg--.20015S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFyUXrWDJF4xur4kAw1xAFb_yoW5KFWfpa
	y7Wa4UCr1kJFy0qws7Za18GF15WFWjkrZFgF95G39a9Fn8tr1I9Fy5KFyag3s8Ars5Xa9x
	Zr42v3Z8Zrn8AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pREoGPUUUUU=
X-CM-SenderInfo: jprymmytvvmjmrxbiqqrwthudrp/xtbC4AzTt2sX-8wCZgAA3j

qlcnic_prune_lb_filters(), running periodically from the firmware poll
work, ages out learned filters from fhash.fhead and rx_fhash.fhead.  It
unlinks a filter under mac_learn_lock (or rx_mac_learn_lock), but
releases the memory with a plain kfree() OUTSIDE the lock:

      spin_lock_bh(&adapter->mac_learn_lock);
      adapter->fhash.fnum--;
      hlist_del(&tmp_fil->fnode);
      spin_unlock_bh(&adapter->mac_learn_lock);
      kfree(tmp_fil);

The only readers of these hashes are deliberately lockless hot paths:
qlcnic_send_filter() walks fhash.fhead in the TX path and takes
mac_learn_lock only for the insertion (it also writes ->ftime of a
matched filter), and qlcnic_add_lb_filter() walks rx_fhash.fhead in the
NAPI loopback path before taking rx_mac_learn_lock.  The locks therefore
do not cover the lookups, so a prune on another CPU can free a filter
while a lookup is still dereferencing it -- a use-after-free.

Trigger: device up, firmware poll work pruning aged-out filters while
TX traffic with fresh source addresses (re)populates fhash, or loopback
packets from VFs arrive on NAPI (rx_fhash).  Requires real 82xx/83xx
hardware; the fatal window is kfree() racing a concurrent lookup.

Fix it by embedding a struct rcu_head in struct qlcnic_filter and
releasing pruned filters with kfree_rcu(), so any in-flight lockless
reader finishes its grace period before the memory is reused.  The
close-path qlcnic_delete_lb_filters() is converted as well for
uniformity (its caller already quiesces TX, but this keeps all three
free sites of struct qlcnic_filter consistent).  No locks are added or
reordered, so there is no deadlock risk and no hot-path serialization
change.  qlcnic_delete_rx_list_mac() only unlinks the node and is
untouched.

Fixes: b5e5492c0d49 ("qlcnic: support mac learning")
Signed-off-by: Binbin Deng <18983559317@163.com>
---
 drivers/net/ethernet/qlogic/qlcnic/qlcnic.h    | 1 +
 drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c | 6 +++---
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic.h b/drivers/net/ethernet/qlogic/qlcnic/qlcnic.h
index 9728d583b891..e8ef171ad229 100644
--- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic.h
+++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic.h
@@ -1069,6 +1069,7 @@ struct qlcnic_ipaddr {
 
 struct qlcnic_filter {
 	struct hlist_node fnode;
+	struct rcu_head rcu;
 	u8 faddr[ETH_ALEN];
 	u16 vlan_id;
 	unsigned long ftime;
diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c
index e58176badc1f..bbf97df5079f 100644
--- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c
+++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_hw.c
@@ -650,7 +650,7 @@ void qlcnic_prune_lb_filters(struct qlcnic_adapter *adapter)
 				adapter->fhash.fnum--;
 				hlist_del(&tmp_fil->fnode);
 				spin_unlock_bh(&adapter->mac_learn_lock);
-				kfree(tmp_fil);
+				kfree_rcu(tmp_fil, rcu);
 			}
 		}
 	}
@@ -665,7 +665,7 @@ void qlcnic_prune_lb_filters(struct qlcnic_adapter *adapter)
 				adapter->rx_fhash.fnum--;
 				hlist_del(&tmp_fil->fnode);
 				spin_unlock_bh(&adapter->rx_mac_learn_lock);
-				kfree(tmp_fil);
+				kfree_rcu(tmp_fil, rcu);
 			}
 		}
 	}
@@ -692,7 +692,7 @@ void qlcnic_delete_lb_filters(struct qlcnic_adapter *adapter)
 			adapter->fhash.fnum--;
 			hlist_del(&tmp_fil->fnode);
 			spin_unlock_bh(&adapter->mac_learn_lock);
-			kfree(tmp_fil);
+			kfree_rcu(tmp_fil, rcu);
 		}
 	}
 }
-- 
2.43.0

