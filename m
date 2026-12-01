Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129053;
	b=J/Rjcm7F8DgNtc/ctpHu3LQ6n8HFsO7nU5+IEnrELYt1/T99eJ6c4mlmhmLkpMGYYcR5
	 zk50mGP0JVwvdB9LeBanQrya3MNeOns1dQngO3xrx5EA1RLExzmODRRRgWbMnZ21KNjvP
	 efj6bZCheo75Xe2r+2NxRzcC1rmZvsk54HmRWooIkARohRr6oz9k+Kh+uRXRiwW+RLa89
	 QvXaSM0eNBjvtdAswhiXwEEAIR0yuV8ji5BipaCCbqcrQxUcKp4EMXh4W+WTupV49+AiR
	 ni6t1RDxuEUdCoa+jZ95IEUtKGeE4oDR3IE/Rf3oljVF2ej4RSKwh+U1mOg+wOA5cPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129053;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy;
	bh=4Ie9Psaxsg60rkajimgZkvWXy4PAvkVuOFAvH8Suucc=;
	b=l86v277NPAtW9IoPMYFMfo7xlE+4fNsuFp12a6tKNZLe3jKMEe/GcTKuXFcamlcjkvKL
	 vv5qPVegcp8Bzj77a0mSq4/6IMa1q9fk6TpJx1Xzw5GsHh0b0K/G9M73M1xYSWU+wExzF
	 WObvkTeFE9lvuc7c/XkBARU3MLxp8nlFhtKzqA0hxixkBmGNLelj9liUiLrflKirnaVhP
	 HVAQwZ9ZoZFWa+EtdTLuxf25QQJ8dVUJ2wmabNjGk8Ce4puqDHLDULZMRH8U1NdyRTQiO
	 2kHoBex8UwX/jWkWFWfP69TrmX/Kpp5zo8ylVXUtRor4UjNJDVd5byaSD65VF4mBx8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=Q1Voh1EL;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F53560A260A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 12:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F53560A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=Q1Voh1EL
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id D1270205E5;
	Tue,  1 Dec 2026 13:44:11 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id SzX1krApELAd; Tue,  1 Dec 2026 13:44:11 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 3A5D420684;
	Tue,  1 Dec 2026 13:44:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 3A5D420684
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796129051;
	bh=4Ie9Psaxsg60rkajimgZkvWXy4PAvkVuOFAvH8Suucc=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:From;
	b=Q1Voh1ELBtuuBYWHCHDrY7lVk3zTkCWNh26hNHfA76ezzqXVdvYp2QnNz/nbm5rIR
	 kcIWFHKEJMZEtNItyBlYDVsxq5sHZjnRuGLuX9pGWVSzJR/hXlZvGZvTYYlckrFcin
	 iPM1Kr0QkxM+xWWa4KA890IXBgYFF0JpKbdUrX+aKXAH+XhvRpG29X5NQqs0a+khp7
	 LNli526DL5ib47JMqrYAmQNjXldKBnQYKDg+/qa4UdorqLe16LpEQ6BgPamy7XbRI7
	 6skuHlpt9/NfsIICDrdHagcUSQrpTEnN+3ilfGodPzZmku42yTRcqCJ0UQgIZQy+I+
	 ZRXaSY1QfQj4w==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Tue, 1 Dec
 2026 13:44:10 +0100
Received: (nullmailer pid 1165835 invoked by uid 1000);
	Tue, 01 Dec 2026 12:43:56 -0000
From: Steffen Klassert <steffen.klassert@secunet.com>
To: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>
CC: Herbert Xu <herbert@gondor.apana.org.au>, Steffen Klassert
	<steffen.klassert@secunet.com>, <netdev@vger.kernel.org>
Subject: [PATCH 20/22] xfrm: Wait for an RCU grace period before freeing device state
Date: Tue, 1 Dec 2026 13:41:46 +0100
Message-ID: <20261201124252.1163254-21-steffen.klassert@secunet.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124252.1163254-1-steffen.klassert@secunet.com>
References: <20261201124252.1163254-1-steffen.klassert@secunet.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EXCH-02.secunet.de (10.32.0.172) To EXCH-01.secunet.de
 (10.32.0.171)

From: Jianbo Liu <jianbol@nvidia.com>

xfrm_dev_state_flush() can call xdo_dev_state_free() immediately after
xdo_dev_state_delete(), without waiting for pre-existing RCU readers
of the driver's SA state to complete.

The normal state GC path waits for an RCU grace period before
destroying the state, but the device flush path does not.

Remove the immediate xfrm_dev_state_free() following
xfrm_state_delete(). The delete path queues the state on
xfrm_state_dev_gc_list. The subsequent collection pass picks it up if
a reference is left. If the flush dropped the last one, the state GC
frees it after its own grace period and xfrm_flush_gc() waits for it.

Wait for one RCU grace period after collecting the states and before
freeing them. This establishes the required
xdo_dev_state_delete() -> synchronize_rcu() -> xdo_dev_state_free()
ordering while using a single grace period for the whole flush.

Fixes: 07b87f9eea0c ("xfrm: Fix unregister netdevice hang on hardware offload.")
Signed-off-by: Jianbo Liu <jianbol@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
---
 net/xfrm/xfrm_state.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index 6f98c5c1a823..92c3631a43bf 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -1000,7 +1000,6 @@ int xfrm_dev_state_flush(struct net *net, struct net_device *dev, bool task_vali
 				spin_unlock_bh(&net->xfrm.xfrm_state_lock);
 
 				err = xfrm_state_delete(x);
-				xfrm_dev_state_free(x);
 
 				xfrm_audit_state_delete(x, err ? 0 : 1,
 							task_valid);
@@ -1038,6 +1037,9 @@ int xfrm_dev_state_flush(struct net *net, struct net_device *dev, bool task_vali
 	spin_unlock_bh(&xfrm_state_dev_gc_lock);
 	mutex_unlock(&xfrm_state_gc_mutex);
 
+	if (!hlist_empty(&flush_list))
+		synchronize_rcu();
+
 	hlist_for_each_entry_safe(x, tmp, &flush_list, gclist) {
 		hlist_del_init(&x->gclist);
 		xfrm_dev_state_free(x);
-- 
2.53.0

