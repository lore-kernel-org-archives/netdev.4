Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698474;
	b=VYTt3SbaA1DCjiRUHSIPqBRqesMdIRYLv7nPvzQ0FN6yefKFBAMYM5iw4ERnaK4CpGa5
	 1dKXxBjr8xT3Dlsa+x+J2jq196Z42ifnU5Hx2AflfW+QaTHpDRs4ylvEzA5yr/8i+xrA8
	 u2Jn+tqWfhuPLJ+jPoS9fKek4/xpLhpeRZ/v4SVwhdMiL+UjCh5yDmO03SvCG+KTEbc5f
	 nDOCX3ij3zDfem8JW5FA/yHI8jByDls8SvgQOccHj+qAX2blIRApa2nKT9PaJBYvMYMUt
	 vdhWOfw1V4yf71LK+DZtkc+wWU3lVKztKxM3zB3o4d1trt2cCq0QKtC2BAfHH6zasMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698474;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=mHb7Osq3H08CyHrk/SO3sSfgsqoGdwG89xhZZVKTA00=;
	b=gv0UgjStCrGNdosNMnBFhh/s/bSGD2b6TfDIXe0ltqlVieoP2k3Tp+JuLGt4ryrgBlmK
	 9N/qWpIJsyU8fTgEohzaS9apfUWk9CtuQY9GrbMCK3IMVQ1T+ea2knkWDnED94ly/63qj
	 tN+qiw3WBMQnxOI9f1q71/4DhhfN3sWcg7+3WGrtw14IlFr+jvaP47I8B8oqwGEZGUGc6
	 VzqtMrFJhdzzrKGbXeP9srJwFonxNa7rywbq7ju2bw8f4NCsI2hoJq3NjFDSg5JH2Egh+
	 IAEv9ur/e8oeavGlh65Ljn0n1iFqyUYkEK5gAGCJCIuhZ/5PqqtbluqfuWdxO7Bf1Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kfsMlHQf;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85A3606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kfsMlHQf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=mH
	b7Osq3H08CyHrk/SO3sSfgsqoGdwG89xhZZVKTA00=; b=kfsMlHQfeU9ih2z2lN
	Vg/tv3fho6BahdiUdDrAMP7UzW3JSgcfnRvjTe2OVOOcj1903s+RZOnx4Faq/M8M
	BdBDNqPPVvI5zOBIouGHijG/EgDBU69QYaPe6c+lQAVzf88dPbt2rDXokM2P+FNi
	2oXioGDJIYv9Hebt37j5uX0N8=
Received: from flipped.mshome.net (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3nxKr9TVrqqtpRg--.56718S2;
	Thu, 31 Dec 2026 14:26:52 +0800 (CST)
From: Sicong Huang <congei42@163.com>
To: netdev@vger.kernel.org,
	Steen.Hegelund@microchip.com,
	daniel.machon@microchip.com,
	UNGLinuxDriver@microchip.com
Cc: bjarni.jonasson@microchip.com,
	lars.povlsen@microchip.com,
	linux-arm-kernel@lists.infradead.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Sicong Huang <congei42@163.com>
Subject: [PATCH net] net: sparx5: fix sparx5_owq use-after-free with switchdev notifier
Date: Thu, 31 Dec 2026 14:26:50 +0800
Message-Id: <20261231062650.2344265-1-congei42@163.com>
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
X-CM-TRANSID:_____wD3nxKr9TVrqqtpRg--.56718S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AFykXry3GF1rZFWkKw17ZFb_yoW7Xr43pa
	yfCF93Gr48tr4Uua1j9F18CFy5Ww4xG3y8ur1rtry0k3Z0kF93Ga48tFy5ta4rC3srZ3s3
	Xa98ZayxZ3yUArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pE-txDUUUUU=
X-CM-SenderInfo: 5frqwvrlusqiywtou0bp/xtbC9QzQw2s19aym+AAA3z

The Sparx5 switchdev driver registers sparx5_switchdev_event() on the
global atomic switchdev notifier chain. For every FDB add or delete
event, the callback allocates a work item, takes a netdevice reference
via dev_hold(), and queues it onto the file-global ordered workqueue
sparx5_owq without filtering by sparx5_netdevice_check(). As a result,
bridge FDB activity unrelated to Sparx5 ports can reach sparx5_owq.

During teardown, however, sparx5_unregister_notifier_blocks() invokes
destroy_workqueue(sparx5_owq) before unregistering the atomic switchdev
notifier. destroy_workqueue() sets __WQ_DESTROYING and schedules
RCU-delayed freeing of the workqueue_struct via rcu_free_wq(), while
the subsequent unregister_switchdev_blocking_notifier() acquires
rtnl_lock() and may sleep. Because the atomic notifier remains active
in this window, concurrent FDB events violate memory safety:

  CPU0 (remove)                     CPU1 (any bridge FDB event)
  -------------                     ---------------------------
  sparx5_unregister_notifier_blocks()
    destroy_workqueue(sparx5_owq)
      /* sets __WQ_DESTROYING;
       * call_rcu(rcu_free_wq) */
    unregister_switchdev_blocking_notifier()
      rtnl_lock()  /* may block */
                                    /* RCU grace period ends;
                                     * sparx5_owq is kfree'd */
                                    br_switchdev_fdb_notify()
                                      sparx5_switchdev_event()
                                        kzalloc(); dev_hold(dev)
                                        queue_work(sparx5_owq, ...)
                                          /* UAF read of wq->flags */
    unregister_switchdev_notifier()

If the event arrives before the RCU grace period finishes,
__queue_work() observes __WQ_DESTROYING, warns, and drops the work,
leaking the allocated work item, MAC address buffer, and netdevice
reference. Symmetrically, sparx5_register_notifier_blocks() registers
the notifiers before allocating sparx5_owq, allowing events in that
window to queue work onto a NULL pointer (on initial probe) or a stale
freed pointer left behind by a previously removed instance.

Fix both windows by allocating sparx5_owq before registering any
notifier in sparx5_register_notifier_blocks(), and destroying it only
after unregistering the notifiers on error. In
sparx5_unregister_notifier_blocks(), unregister the atomic switchdev
notifier first (so its synchronize_rcu() waits for in-flight callbacks
to finish queueing), followed by the remaining notifiers, then destroy
sparx5_owq and reset the global pointer to NULL.

AI-assisted code review identified the race by tracing workqueue
lifetime ordering across notifier registration and teardown.

Fixes: d6fce5141929 ("net: sparx5: add switching support")
Signed-off-by: Sicong Huang <congei42@163.com>
---
 .../microchip/sparx5/sparx5_switchdev.c       | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
index 030544c69cc5..e5c91879cdc6 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
@@ -837,44 +837,44 @@ int sparx5_register_notifier_blocks(struct sparx5 *s5)
 {
 	int err;
 
+	sparx5_owq = alloc_ordered_workqueue("sparx5_order", 0);
+	if (!sparx5_owq)
+		return -ENOMEM;
+
 	s5->netdevice_nb.notifier_call = sparx5_netdevice_event;
 	s5->switchdev_blocking_nb.notifier_call = sparx5_switchdev_blocking_event;
 	err = register_netdevice_notifier(&s5->netdevice_nb);
 	if (err)
-		return err;
+		goto err_free_workqueue;
 
 	s5->switchdev_nb.notifier_call = sparx5_switchdev_event;
 	err = register_switchdev_notifier(&s5->switchdev_nb);
 	if (err)
-		goto err_switchdev_nb;
+		goto err_unregister_netdevice_nb;
 
 	err = register_switchdev_blocking_notifier(&s5->switchdev_blocking_nb);
 	if (err)
-		goto err_switchdev_blocking_nb;
-
-	sparx5_owq = alloc_ordered_workqueue("sparx5_order", 0);
-	if (!sparx5_owq) {
-		err = -ENOMEM;
-		goto err_alloc_workqueue;
-	}
+		goto err_unregister_switchdev_nb;
 
 	return 0;
 
-err_alloc_workqueue:
-	unregister_switchdev_blocking_notifier(&s5->switchdev_blocking_nb);
-err_switchdev_blocking_nb:
+err_unregister_switchdev_nb:
 	unregister_switchdev_notifier(&s5->switchdev_nb);
-err_switchdev_nb:
+err_unregister_netdevice_nb:
 	unregister_netdevice_notifier(&s5->netdevice_nb);
+err_free_workqueue:
+	destroy_workqueue(sparx5_owq);
+	sparx5_owq = NULL;
 
 	return err;
 }
 
 void sparx5_unregister_notifier_blocks(struct sparx5 *s5)
 {
-	destroy_workqueue(sparx5_owq);
-
-	unregister_switchdev_blocking_notifier(&s5->switchdev_blocking_nb);
 	unregister_switchdev_notifier(&s5->switchdev_nb);
+	unregister_switchdev_blocking_notifier(&s5->switchdev_blocking_nb);
 	unregister_netdevice_notifier(&s5->netdevice_nb);
+
+	destroy_workqueue(sparx5_owq);
+	sparx5_owq = NULL;
 }

base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
-- 
2.34.1

