Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907574;
	b=RdbNaFnTbVsjGQreCHGWG8NC8/QPJp2MqnvSKb+uRtLC11efn+g3bWDe0YfBTEdpBvHY
	 12Zn9xz9L5v31p7lrKR5rSxTkZ3YrupAnFy/5wmMnF5zC6y5XAb26yOUh7/A3tpwAC7IG
	 b1cyI1gfvL/lakrNabgInBz81yn0W29UtXYexrGK9dKTpihA1nN0pMVmDez1QGa7dkbVQ
	 ExUu4XpZWM828bh340kG+dSR7d5O3DXzaO0zJScAZgdw7iDkTTPiXOTrVcBxLyeu6N3Gs
	 6tD0hbx/TJrJNhD+kq7UFA3e3cL562pjbnFNu5GvGujMxMpRlOI0sDWD2Q4HhWpIdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L71fiJwGwbwaBPli2KDpBmXeUqmGOm+zlKlR+VZZInk=;
	b=hIPE1V4nKZry/Mzs5u74nPmnGiitnQSRI39zYdmTXqdVUmw4zEdh8qkm++zyfi6PiH8S
	 kGJg8LOe2Khbu+rA89XxPBeWwkYc5g7oSUcMkTTN1hbGuh71aVaKLIuzxS7GsZ4SeD9yI
	 Di/Z5vCQB0Yk6RhstQ1QbJ9gmdmCnEB84psBuK/1YpdL7htfE4u4rudg94biskhnCllT8
	 ElSphkC/ScUWvbDsl8cas8T/aTAw80cKZAn4fSg6chqatp2LWB7zPpEAqhpZPmdEC7zY0
	 Guq7Q8mLnuXb2rPwsAP0LZ3YwgGWlz2/fNXhmv7+iqcb35ykNqXCbfuGbUfHniwv5qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=goEa7wJk;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F77606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F77606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=goEa7wJk
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso5693565e9.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907572; x=1797512372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L71fiJwGwbwaBPli2KDpBmXeUqmGOm+zlKlR+VZZInk=;
        b=goEa7wJk4K+VWd4Ud+t6VyaCYdxNSdTe17Jd6NGKfwADBGZYaBoUHyQM1/UhNSdw3z
         eD0wYocahKp5NQEGgnYZESoHAnXVEBTWf/WJOjELeMZMe7oTP8VKvBY+Z+FYcDKLzLWJ
         6z4prd5mp8txZ4EsPsbNF0G4YclWlQ0cW5ZubHSaxy+jQLPdzlD73VSTPIK31AkiKyo5
         4uoawISW47yrU7841vjSiBZITOhZ6+DRDbj8Z3MkT90dMsvSaQZkrq/L3duj069Dmkar
         yjtZCjE4NVN3l4dRNuJd+W8ftzWgE0V3YpPzLM7WF7EzYibph3ex6lwBLFiR+d9pYhyc
         +OiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907572; x=1797512372;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L71fiJwGwbwaBPli2KDpBmXeUqmGOm+zlKlR+VZZInk=;
        b=qk/N0P+YHdKUGNXl4RXVJZeFUcHZuu03hS0LspitKlHx7vC4mO5EjbPKyTy5mziKXr
         qneVMVdq6zOG1gAhtgKU+88dxW7QblWkS34V3ZDPuTFj9zeGxN7hawz52ADhuOat95rq
         TRBw7/bka5uM8bqAKU0BWt1AOYrGzTncvn+s8DtHW9iL2I92VZ144a2bH4gauUUTBxQn
         7mHn5Ty41/WxR5mq/0AJYaLl2JpbqiDHYZslci70D6QUzgcZmi6YZKxgWThjUF/G9l1J
         N0eSdDdij9oqE6ZwPdKZ4JFp/QL/BB7hOzAs/6oEODBRZZI2aspTEOna8Nilc6GHkpNn
         a65A==
X-Forwarded-Encrypted: i=1; AL+hErGu98cicHvd2WEnYWlAcssSZGIIbGmkSa+Hm6pqayHoBj7+FtVtB4h3y44P/Idtq9RfeiTzSu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0a3NHZ+aMwaILxPK3TcqWOKtRQAx6XtxDR3ILdoYUUqCbv20b
	/9n3AsSHAQYnkgestd0PDplHUEwhemEueFY+Z8bXIDzzVWiNRKRM6e7f
X-Gm-Gg: AZFdTZepxZmZ2IhkYOOblqnkUsxpySLZpGTOgfL//lO7VzHxSn8QAHxR0so+B0aCNV3
	pRe3hGAK6LNo47MmicOVhVD02pZf2bvQakEY56IEyTlm/fupsZ//LmWcoBD+1bwwI1qXm0/Rfjk
	WGlFK2T5C2e8pLUuEjOd+SixlLJl+Ain80c16WzPmnzd9Zg+CBoN2AkAADeC/giODF8cnk+9yXy
	+FOdWG5YQ3qXgePiwSHjIsDDYIv1AQucnTBtwQv6Z68dE7l0V1XZCCFFxTUr1+fbpXcbsaEY8lL
	uMa4jA/5ar6QI+//XQtJcb9l7NGjpwUeQdrWvYmQ+Is+1FSjF2up6nmMXZUW3NkToNaezRSWvTF
	BLEvc3DqvV/MUtT4RYXmP8lNKEOW6xV4uwC4Zg4YrFOgqPhq7x0vXoNoCh/olYJMNJWUl9sIG2X
	Y1VmJik5GD74W8BWgBtSFxVz79Q/jArJhKmp2sOk/GqqHRagDxtDAaWvRQIdvxrzTPGF4SIUhI8
	Sx0bnfpovCtAEdR81WA066gCXTjUjyOzfjVCRQgTUDRRzOk+2spQKlimfGq6cMGLnNi1N9iXRH0
	co0e3EqlnibXUqQU5TRpu1rou3kJUF5qhS5TfT5pJNgILi4CeqlFedOI4gR2Bt92h1dscbJB0db
	j9NLK6v0d/9qkG/Ww1m8L/k6LV2s3M+zPAqxgxruDofjKzCdRT4NrjBxt
X-Received: by 2002:a05:600c:46c8:b0:4bc:1d21:f1ce with SMTP id 5b1f17b1804b1-4bc1d21f302mr36853425e9.10.1796907572500;
        Thu, 10 Dec 2026 04:59:32 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1bcad1b3sm48049605e9.14.2026.12.10.04.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:59:32 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net] net: phylink: make PCS phylink instance access RCU protected
Date: Thu, 10 Dec 2026 13:59:12 +0100
Message-ID: <20261210125914.1112762-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

In the context of phylink_pcs_change(), phylink instance is dereferenced
from the pcs pointer present in the phylink_pcs struct.

There is currently a fragility where this pcs pointer is never set NULL in
phylink_destroy() and would reference invalid memory after phylink instance
is freed.

In this scenario, if a PCS driver calls phylink_pcs_change(), invalid
memory can be dereferenced and phylink_link_changed() is called on freed
memory.

To address this, make the phylink pointer saved in phylink_pcs struct RCU
protected and access it under an RCU read lock. Use rcu_assign_pointer()
to update the pointer in phylink_major_config().

Also correctly reset the phylink instance pointer on phylink_destroy() and
synchronize RCU to wait for any in-flight phylink_pcs_change() calls,
even if phylink_major_config() already cleared the association.

Conditional RCU synchronize logic is used to handle case where a PCS is
not used by tracking the RCU state for the phylink instance.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---

Sending this out of the phylink PCS series, to reduce series
delta and since it did introduce some additional RCU API and
worth discussing separately.

 drivers/net/phy/phylink.c | 32 +++++++++++++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 6b6c521f7b35..d53b60ef4b1f 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -17,6 +17,7 @@
 #include <linux/phy_link_topology.h>
 #include <linux/phy_port.h>
 #include <linux/phylink.h>
+#include <linux/rcupdate.h>
 #include <linux/rtnetlink.h>
 #include <linux/spinlock.h>
 #include <linux/timer.h>
@@ -45,7 +46,10 @@ struct phylink {
 	struct net_device *netdev;
 	const struct phylink_mac_ops *mac_ops;
 	struct phylink_config *config;
+
 	struct phylink_pcs *pcs;
+	unsigned long pcs_rcu_state;
+
 	struct device *dev;
 	unsigned int old_link_state:1;
 
@@ -1240,6 +1244,13 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
 	pl->act_link_an_mode = mode;
 }
 
+static void phylink_pcs_clear_phylink(struct phylink *pl,
+				      struct phylink_pcs *pcs)
+{
+	rcu_assign_pointer(pcs->phylink, NULL);
+	pl->pcs_rcu_state = start_poll_synchronize_rcu();
+}
+
 static void phylink_major_config(struct phylink *pl, bool restart,
 				  const struct phylink_link_state *state)
 {
@@ -1295,10 +1306,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			phylink_pcs_clear_phylink(pl, pl->pcs);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2070,6 +2081,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (!pl)
 		return ERR_PTR(-ENOMEM);
 
+	pl->pcs_rcu_state = get_completed_synchronize_rcu();
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
@@ -2157,6 +2169,15 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		phylink_pcs_clear_phylink(pl, pl->pcs);
+
+	/*
+	 * Wait for readers that may have obtained this phylink through
+	 * a PCS while phylink_major_config() was clearing the association.
+	 */
+	cond_synchronize_rcu(pl->pcs_rcu_state);
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2642,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
+
+	rcu_read_lock();
 
+	pl = rcu_dereference(pcs->phylink);
 	if (pl)
 		phylink_link_changed(pl, up, "pcs");
+
+	rcu_read_unlock();
 }
 EXPORT_SYMBOL_GPL(phylink_pcs_change);
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index a7b6294cc4a0..27515d0bc57e 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -494,7 +494,7 @@ struct phylink_pcs_ops;
 struct phylink_pcs {
 	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
 	const struct phylink_pcs_ops *ops;
-	struct phylink *phylink;
+	struct phylink __rcu *phylink;
 	bool poll;
 	bool rxc_always_on;
 };
-- 
2.55.0

