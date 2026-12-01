Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131263;
	b=5hbmHS1a1WScq/Fn612okpiiVyFiFZzgUYSV7BHJCm2dbGs6gmGI0IZpk1+rhKgZbqWF
	 NuBEa38ucfNU9zPM8rbslxcdWlsg+ZZWrEOK0+QIqkHe/YwaGJkCJbjVy8Qpw+t6dG4Yr
	 xZ18McJPKjudexD5naN6NH3JIj0lR28jW1QL7es0yhjk7A0REtoYUdz6FPDawHX8eEdpX
	 zooAP3HVi3jPTZ4CL7C6qT2qedaR2rHzRLgG+MudwTrjxKV7pNDAoELfuiZFFzDFQAnTK
	 K3Tq0XCdWi6dTxU5lpwWB6Vj+8G9NY0IemUijxEMQrHeSl/HdMNmR/4OpKNC8kQ/6yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131263;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=FGw+GuWFY4q1fwKrolCVhW/WJE9ZxtYtJk0eTf7O0+c=;
	b=xnq2psuVcVPVfahE6qivuSkl+UhX/nWlywqKkwBGA/GXcEY2LfXnXsZEiyv9U7EWPbQ7
	 TqqY0o9FPOIx0Ip30ru76VkkqeYyFD//meDvBiADTZ+DVbbumO92BxdTB1s4sO+w5bjOD
	 8HUUHFalCGwmKs9NiwGFRA4chxUvP/FYnW+kw0cAGRMzxAJnFeWFhvqAs5wRxqtjWp96Z
	 lgiCpNAfgyCPwuCA9eV1btWzPQQVe7z5i8fgIkM60Fg2f4lVRJO9CCanFRqerGl7GXJaR
	 UseInKpCyAkUFz/Kdyk8HhJ6+hRxdzILah5zif/OTYzaiUFRiziRbwKzcP3D9bgUwvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UUWlkKZs;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB91A606A335
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 13:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB91A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UUWlkKZs
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-33fb4680717so808241eec.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 05:21:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131262; x=1796736062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FGw+GuWFY4q1fwKrolCVhW/WJE9ZxtYtJk0eTf7O0+c=;
        b=LeM7zo/iA0st7bSUtovdOTHTjWIeaZPYNUN7Y8sHeF02t8mp9+OH/W1vSFeWs4r+NO
         6uM6JU+gvUH6IO4oQa5YBSH02t4hTjvX8xVeHPSnki7uwUYJ+Yhf/wmpy0sDjkYta40E
         lfl4f8QDozbsW4GA3EWsWIDwVHUDJQVHxPaOk6eue6SxO+hxvkJz0IqKGhG6hBnky1f4
         1FMS9L50Gd9b7CEgguhe3jbnNQsQhPv3RzPxU8JJzAWCf8oKswRpQpzkTTgSJcguYCWv
         M4nwYhPc2Mzw1sdbxRcTzumvDnv/+EZUEEurq+b+KDKLZkkaNmoK2CqK0rOkhjbimAWT
         nTXQ==
X-Gm-Message-State: APuU4Z/D2RSFcSvVV8sfcdKEPvFkYZg4BrgVURA4LI8k4KCh4crC3k0o
	qXCYgdKxrIwYR3yNLB22pYOz8EkJVWJtxJReUrAeAVgJHog+4BSnOmREUGq/UCf6uE4fT057AQJ
	18hHebQLuImhRw2QEN7GoLcxVHEH6Gl+DThFsAPAMsAUdtPKvHrKdTeJDidyiqnggkO5RUPe6M4
	tEQIHGg0MI/s5ogac/uWicW7DZixHIdOj3k1Gk9zPlZAO/LefTlYrrtmQqUuQIMhk5zOv+0ox6I
	hq6AmhLVQ==
X-Gm-Gg: AZFdTZfgooBntOJsR689+ZkYils9ovut2RnfHAjlEEyYu44U6d+jVWd/r38NQXRdbtn
	JfHwKi9QAMb1qR31XdHOhsiAC+iGwepaMgDz7SrLwAzTXdHpeAHlxV1/Ja+r2lOC0fjPoMmlVB8
	uRRmLI+PPQ/wBB/1vCBctdvjmT1LQRI5ezyZdK+/Of9l428nZA0xyNQwaXxZ+8Pm8ok1LmfAEge
	oKnVYVaeKdju72UI/fAU0Ssh3mlwLan9CvduAZU+sUarKgwG8jGosjDs5yk6sW0WTBam5WxjJRl
	m5oxZ2EvFrpNxkrNxZQYObqz/ixjzPmEaWh+JCAMhC8idFR/gFg4cmP2BnXYjPYFeSgu8QR1srK
	PYAkW8yeBVfigQ5ZI7BzvyU94XKVIfIRQRsgyPM5A5tv5vVZAmABOMwY2TyXxtUcXACAOAcKske
	jjnTThUXlPd2Itbz59xy8ybYrz5eO6sULLs53u
X-Received: by 2002:a05:7301:dc3:b0:386:ce5a:41aa with SMTP id 5a478bee46e88-386ce5a47f9mr19400476eec.13.1796131261642;
        Tue, 01 Dec 2026 05:21:01 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-386c22c9eaasm4002015eec.10.2026.12.01.05.21.01
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:21:01 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b18c67095dso155896657b3.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 05:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796131260; x=1796736060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FGw+GuWFY4q1fwKrolCVhW/WJE9ZxtYtJk0eTf7O0+c=;
        b=UUWlkKZsrIca2CCL3+r6+24M2Nu/qVjbVVWXVpgyXWbO3KSNcrL+mEtwLBbA+t2j3h
         SXtowz5Xl4eqdk/sSjk96MK0sp5wASXyzEtGSJPv1YFlEqS25lAdIObkaK5DgzKNU3mA
         4gV+e/nVHo9wwLj5dzPXFFT8RKIo78X7b1kMA=
X-Received: by 2002:a05:690c:31e:b0:8b4:cd7c:fac9 with SMTP id 00721157ae682-8b5204f112fmr154302407b3.54.1796131260286;
        Tue, 01 Dec 2026 05:21:00 -0800 (PST)
X-Received: by 2002:a05:690c:31e:b0:8b4:cd7c:fac9 with SMTP id 00721157ae682-8b5204f112fmr154302167b3.54.1796131259714;
        Tue, 01 Dec 2026 05:20:59 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm143419527b3.37.2026.12.01.05.20.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:20:59 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v12 06/10] bnge: remove refcount from L2 filter
Date: Tue,  1 Dec 2026 18:50:07 +0530
Message-ID: <20261201132011.2705569-7-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261201132011.2705569-1-vikas.gupta@broadcom.com>
References: <20261201132011.2705569-1-vikas.gupta@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A reference count was previously used under the assumption that any
context holding the last reference could delete the L2 filter.

However, going forward, the filter will only be removed by the same
context that created it, making refcount unnecessary.

With no reference to take, bnge_alloc_l2_filter() now returns
ERR_PTR(-EEXIST) when a filter for the same MAC/VLAN key already
exists, instead of taking a reference and returning that filter.

The L2 filter hash table is no longer walked under RCU.
bnge_lookup_l2_filter(), which also takes over the RCU lookup wrapper,
and bnge_del_l2_filter() now rely on the netdev instance lock, and
assert it with netdev_assert_locked_or_invisible().

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_filter.c  | 33 +++++++------------
 .../net/ethernet/broadcom/bnge/bnge_filter.h  |  2 --
 2 files changed, 11 insertions(+), 24 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_filter.c b/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
index a8bb441ebef9..6316f75ca36e 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
@@ -4,6 +4,7 @@
 #include <linux/kernel.h>
 #include <linux/dma-mapping.h>
 #include <linux/jhash.h>
+#include <net/netdev_lock.h>
 
 #include "bnge.h"
 #include "bnge_netdev.h"
@@ -13,8 +14,8 @@
 
 void bnge_del_l2_filter(struct bnge_net *bn, struct bnge_l2_filter *fltr)
 {
-	if (!refcount_dec_and_test(&fltr->refcnt))
-		return;
+	netdev_assert_locked_or_invisible(bn->netdev);
+
 	hlist_del_rcu(&fltr->base.hlist);
 	kfree_rcu(fltr, base.rcu);
 }
@@ -31,18 +32,19 @@ static void bnge_init_l2_filter(struct bnge_net *bn,
 
 	head = &bn->l2_fltr_hash_tbl[idx];
 	hlist_add_head_rcu(&fltr->base.hlist, head);
-	refcount_set(&fltr->refcnt, 1);
 }
 
-static struct bnge_l2_filter *__bnge_lookup_l2_filter(struct bnge_net *bn,
-						      struct bnge_l2_key *key,
-						      u32 idx)
+static struct bnge_l2_filter *bnge_lookup_l2_filter(struct bnge_net *bn,
+						    struct bnge_l2_key *key,
+						    u32 idx)
 {
 	struct bnge_l2_filter *fltr;
 	struct hlist_head *head;
 
+	netdev_assert_locked_or_invisible(bn->netdev);
+
 	head = &bn->l2_fltr_hash_tbl[idx];
-	hlist_for_each_entry_rcu(fltr, head, base.hlist) {
+	hlist_for_each_entry(fltr, head, base.hlist) {
 		struct bnge_l2_key *l2_key = &fltr->l2_key;
 
 		if (ether_addr_equal(l2_key->dst_mac_addr, key->dst_mac_addr) &&
@@ -52,20 +54,6 @@ static struct bnge_l2_filter *__bnge_lookup_l2_filter(struct bnge_net *bn,
 	return NULL;
 }
 
-static struct bnge_l2_filter *bnge_lookup_l2_filter(struct bnge_net *bn,
-						    struct bnge_l2_key *key,
-						    u32 idx)
-{
-	struct bnge_l2_filter *fltr;
-
-	rcu_read_lock();
-	fltr = __bnge_lookup_l2_filter(bn, key, idx);
-	if (fltr)
-		refcount_inc(&fltr->refcnt);
-	rcu_read_unlock();
-	return fltr;
-}
-
 static struct bnge_l2_filter *bnge_alloc_l2_filter(struct bnge_net *bn,
 						   struct bnge_l2_key *key,
 						   gfp_t gfp)
@@ -75,9 +63,10 @@ static struct bnge_l2_filter *bnge_alloc_l2_filter(struct bnge_net *bn,
 
 	idx = jhash2(&key->filter_key, BNGE_L2_KEY_SIZE, bn->hash_seed) &
 	      BNGE_L2_FLTR_HASH_MASK;
+
 	fltr = bnge_lookup_l2_filter(bn, key, idx);
 	if (fltr)
-		return fltr;
+		return ERR_PTR(-EEXIST);
 
 	fltr = kzalloc_obj(*fltr, gfp);
 	if (!fltr)
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_filter.h b/drivers/net/ethernet/broadcom/bnge/bnge_filter.h
index ea1acefd70b4..372657cba43c 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_filter.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_filter.h
@@ -6,7 +6,6 @@
 
 #include <linux/types.h>
 #include <linux/if_ether.h>
-#include <linux/refcount.h>
 #include <linux/jhash.h>
 
 struct bnge_net;
@@ -49,7 +48,6 @@ struct bnge_l2_filter {
 	/* base filter must be the first member */
 	struct bnge_filter_base	base;
 	struct bnge_l2_key	l2_key;
-	refcount_t		refcnt;
 };
 
 void bnge_del_l2_filter(struct bnge_net *bn, struct bnge_l2_filter *fltr);
-- 
2.52.0

