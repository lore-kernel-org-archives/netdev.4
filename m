Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325858;
	b=M3bzMkwhpR6/FK88jNwi8jjDY7FZk0EW3l5y+2ICoTJoF7+drjhHvjfzjBH4ESEIUPuM
	 +wRqQv173Ag6Uqfk+Nf10m2f3I3m6NGx8PwZ2GCxXyO6g4iwlrEDSmW2LieooWUyRqCAd
	 pKRwYX+/gcWzwe8QNjXWGp+uhdoM7ZXrhHxFYQrLRWZ+ni7J+fKDy4DiRPrQChwSnQG8h
	 V+xpD4kYfTTLOmsGhhhVQPkrv2hP3UKln6EMEM2Bb1I45d9VqFTr9sUrfPX+TBdUYPZZy
	 EgcrWsU56PE0a2TiqozWX6P5cBx2ZdobDP4NW9bfKEjpPM4KIQemLYMkLk/S0pCrP4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325858;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=ahxtrK0LLDRHYOohwinNhi6oI9Sj4enLoKV33qqmstY=;
	b=vB9GlbccbK78LXKlkFjlVaYP+laF7bNMfZ1c9so3u74EEMamZOAYjBnWjxklyJ7FK5j2
	 bT49sw02bytZH5Gcs5GBjDgfnIlCmxfHbGvEeqV8QSnixCAq8T4z/h2lMVtHmYJAqcuRW
	 7OcFesxbqJcUJsTT3XfnZ9itoriQtgvO0/pXJIr7yMlwNxYDORTBbersd0kh2DWTqjyxZ
	 FDGyTYuyAl/014OM4gYhS9Xwfe4aO+jodJsoE/f0XnARnpuyntsO8GTOX4wf9Y10LgWFR
	 /OSwoR7alSrQSS8c7p8DbDa4hePfdpmqxgPENc9s1QRkJDRrpYLDuQcYK8jBFHoBy2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="wNB/juPv";
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E43606A32E
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E43606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=wNB/juPv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797325857; x=1828861857;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=roqX68by+SerkgucbbET5ShHvlZJTrbRFdNnYmXjlSw=;
  b=wNB/juPv1CBrMTetGzk/EDe/iuykUVceNkHgfKTOiRc58i+zh6ApSWc/
   qHSX4hrLgTcyseoLrkwkOOcOCjhTBepVxLN/xjNzJVWwW3jXB5UsbSdGJ
   yOpiMEl+Cyq1df6Rn7RfPgZKKsxCNEJNwEslLQ/ImMIuBhMwFLbvWQoo/
   C4CeMm7eQWpJsEFPRU+l32KcbPb6b4jCcrHWK3PaazDcwm7oMZwCZmEoM
   wE09nwcFqE9pVllRm6nQ4wASj6j02v8OvYJEYL8eZQ+FdeQj6nk07IUfI
   397r4GWYBI99Xs80oMCKjLbrBvxya8yqIHlA/jacXIYybnXd7Kn0LhRoF
   Q==;
X-CSE-ConnectionGUID: rsgOluyQTdum0taZBaFrTw==
X-CSE-MsgGUID: KV5GuAVdTiCQ985Ii67MfA==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="68129969"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:10:56 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 15 Dec 2026 02:10:56 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 02:10:54 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Tue, 15 Dec 2026 10:10:04 +0100
Subject: [PATCH net-next v3 03/10] net: microchip: vcap: index rule ids
 with an xarray
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261215-sparx5-l3-fib-tracking-v3-3-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Horatiu Vultur
	<horatiu.vultur@microchip.com>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev

vcap_alloc_rule() picks a rule id by probing ids from 1 and walking the
rule lists of every VCAP instance for each probe, so one allocation is
quadratic in the number of installed rules. Every lookup by id walks the
same lists.

The id is picked in one vcap lock section and the rule is put on its list
in another, in vcap_add_rule(). Only listed rules are checked, so two
allocations in between get the same id. All current callers hold RTNL, so
this does not happen today. The sparx5 LPM rules that follow are
allocated from a workqueue without RTNL.

Keep the rule ids in an xarray in struct vcap_control. vcap_alloc_rule()
reserves the id with xa_alloc(), or xa_insert() for an id given by the
caller, and the slot holds the caller's rule as a tagged pointer.
vcap_insert_rule() stores the installed copy in the slot, and lookups
skip tagged entries, so they only find installed rules. The API copies
rules, so the caller's rule, the installed copy and decoded copies share
an id. vcap_free_rule() releases the slot with xa_cmpxchg(), only when it
frees the rule that the slot holds.

xa_alloc() returns the lowest free id, so the assigned ids are unchanged.
They are capped at INT_MAX, as vcap_lookup_rule_by_cookie() returns an id
as an int. An id given by the caller that is in use now fails with
-EEXIST instead of -EINVAL.

Add a kunit test of the id lifecycle.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
Changes in v3:
- Take PTR_ERR() out of KUNIT_EXPECT_EQ() in the id test, reported by
  coccicheck.
- Check the xarray slot itself where the id test checks that an id is
  reserved or released.

Changes in v2:
- New patch.
---
 .../ethernet/microchip/lan966x/lan966x_vcap_impl.c |   2 +
 .../ethernet/microchip/sparx5/sparx5_vcap_impl.c   |   2 +
 drivers/net/ethernet/microchip/vcap/vcap_api.c     | 121 +++++++++++++--------
 drivers/net/ethernet/microchip/vcap/vcap_api.h     |   2 +
 .../microchip/vcap/vcap_api_debugfs_kunit.c        |   1 +
 .../net/ethernet/microchip/vcap/vcap_api_kunit.c   |  62 +++++++++++
 6 files changed, 144 insertions(+), 46 deletions(-)

diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_vcap_impl.c b/drivers/net/ethernet/microchip/lan966x/lan966x_vcap_impl.c
index c0bd831a32a8..12335de70fea 100644
--- a/drivers/net/ethernet/microchip/lan966x/lan966x_vcap_impl.c
+++ b/drivers/net/ethernet/microchip/lan966x/lan966x_vcap_impl.c
@@ -721,6 +721,7 @@ int lan966x_vcap_init(struct lan966x *lan966x)
 
 	INIT_LIST_HEAD(&ctrl->list);
 	mutex_init(&ctrl->lock);
+	xa_init_flags(&ctrl->rules, XA_FLAGS_ALLOC1);
 	for (int i = 0; i < ARRAY_SIZE(lan966x_vcap_inst_cfg); ++i) {
 		cfg = &lan966x_vcap_inst_cfg[i];
 
@@ -781,5 +782,6 @@ void lan966x_vcap_deinit(struct lan966x *lan966x)
 	}
 
 	mutex_destroy(&ctrl->lock);
+	xa_destroy(&ctrl->rules);
 	kfree(ctrl);
 }
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_vcap_impl.c b/drivers/net/ethernet/microchip/sparx5/sparx5_vcap_impl.c
index b2e76bec8edb..f9f2ec8e4b09 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_vcap_impl.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_vcap_impl.c
@@ -2059,6 +2059,7 @@ int sparx5_vcap_init(struct sparx5 *sparx5)
 
 	INIT_LIST_HEAD(&ctrl->list);
 	mutex_init(&ctrl->lock);
+	xa_init_flags(&ctrl->rules, XA_FLAGS_ALLOC1);
 	for (idx = 0; idx < ARRAY_SIZE(sparx5_vcap_inst_cfg); ++idx) {
 		cfg = &consts->vcaps_cfg[idx];
 		admin = sparx5_vcap_admin_alloc(sparx5, ctrl, cfg);
@@ -2099,5 +2100,6 @@ void sparx5_vcap_deinit(struct sparx5 *sparx5)
 		sparx5_vcap_admin_free(admin);
 	}
 	mutex_destroy(&ctrl->lock);
+	xa_destroy(&ctrl->rules);
 	kfree(ctrl);
 }
diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
index 6563bd7187ab..0df468d1223b 100644
--- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
+++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c
@@ -922,18 +922,16 @@ int vcap_set_rule_set_actionset(struct vcap_rule *rule,
 }
 EXPORT_SYMBOL_GPL(vcap_set_rule_set_actionset);
 
-/* Check if a rule with this id exists */
-static bool vcap_rule_exists(struct vcap_control *vctrl, u32 id)
-{
-	struct vcap_rule_internal *ri;
-	struct vcap_admin *admin;
+#define VCAP_RULE_RESERVED 1
 
-	/* Look for the rule id in all vcaps */
-	list_for_each_entry(admin, &vctrl->list, list)
-		list_for_each_entry(ri, &admin->rules, list)
-			if (ri->data.id == id)
-				return true;
-	return false;
+static struct vcap_rule_internal *vcap_rule_load(struct vcap_control *vctrl,
+						 u32 id)
+{
+	void *entry = xa_load(&vctrl->rules, id);
+
+	if (xa_pointer_tag(entry) == VCAP_RULE_RESERVED)
+		return NULL;
+	return entry;
 }
 
 void vcap_lock(struct vcap_admin *admin)
@@ -951,17 +949,12 @@ static struct vcap_rule_internal *
 vcap_get_locked_rule(struct vcap_control *vctrl, u32 id)
 {
 	struct vcap_rule_internal *ri;
-	struct vcap_admin *admin;
 
-	/* Look for the rule id in all vcaps */
-	list_for_each_entry(admin, &vctrl->list, list) {
-		vcap_lock(admin);
-		list_for_each_entry(ri, &admin->rules, list)
-			if (ri->data.id == id)
-				return ri;
-		vcap_unlock(admin);
-	}
-	return NULL;
+	mutex_lock(&vctrl->lock);
+	ri = vcap_rule_load(vctrl, id);
+	if (!ri)
+		mutex_unlock(&vctrl->lock);
+	return ri;
 }
 
 /* Find a rule id with a provided cookie */
@@ -2094,21 +2087,6 @@ static u32 vcap_next_rule_addr(u32 addr, struct vcap_rule_internal *ri)
 	return ((addr - ri->size) /  ri->size) * ri->size;
 }
 
-/* Assign a unique rule id and autogenerate one if id == 0 */
-static u32 vcap_set_rule_id(struct vcap_rule_internal *ri)
-{
-	if (ri->data.id != 0)
-		return ri->data.id;
-
-	for (u32 next_id = 1; next_id < ~0; ++next_id) {
-		if (!vcap_rule_exists(ri->vctrl, next_id)) {
-			ri->data.id = next_id;
-			break;
-		}
-	}
-	return ri->data.id;
-}
-
 static void vcap_move_from_block(u32 base_addr,
 				 struct vcap_rule_internal *block_first,
 				 struct vcap_rule_internal *block_last,
@@ -2153,6 +2131,24 @@ static int vcap_find_move_block_lcm(struct vcap_admin *admin,
 	return block_lcm;
 }
 
+/* The rule id was reserved against the caller's rule in vcap_alloc_rule().
+ * Move the id to the installed copy so that id lookups resolve to the rule
+ * that actually lives in the list.
+ */
+static int vcap_install_rule_id(struct vcap_rule_internal *ri,
+				struct vcap_rule_internal *duprule)
+{
+	int err;
+
+	err = xa_err(xa_store(&ri->vctrl->rules, ri->data.id, duprule,
+			      GFP_KERNEL));
+	if (err) {
+		list_del(&duprule->list);
+		vcap_free_rule(&duprule->data);
+	}
+	return err;
+}
+
 static int vcap_insert_rule(struct vcap_rule_internal *ri,
 			    struct vcap_rule_move *move)
 {
@@ -2162,6 +2158,7 @@ static int vcap_insert_rule(struct vcap_rule_internal *ri,
 	struct vcap_admin *admin = ri->admin;
 	int block_lcm;
 	u32 addr;
+	int err;
 
 	ri->sort_key = vcap_sort_key(sw_count, ri->size, ri->data.user,
 				     ri->data.priority);
@@ -2183,7 +2180,6 @@ static int vcap_insert_rule(struct vcap_rule_internal *ri,
 			return -ENOSPC;
 
 		ri->addr = vcap_next_rule_addr(admin->last_used_addr, ri);
-		admin->last_used_addr = ri->addr;
 
 		/* Add a copy of the rule to the VCAP list */
 		duprule = vcap_dup_rule(ri, ri->state == VCAP_RS_DISABLED);
@@ -2191,6 +2187,11 @@ static int vcap_insert_rule(struct vcap_rule_internal *ri,
 			return PTR_ERR(duprule);
 
 		list_add_tail(&duprule->list, &admin->rules);
+
+		err = vcap_install_rule_id(ri, duprule);
+		if (err)
+			return err;
+		admin->last_used_addr = ri->addr;
 		return 0;
 	}
 
@@ -2221,6 +2222,10 @@ static int vcap_insert_rule(struct vcap_rule_internal *ri,
 		return -ENOSPC;
 	}
 
+	err = vcap_install_rule_id(ri, duprule);
+	if (err)
+		return err;
+
 	/* Apply move to SW */
 	vcap_move_rules_sw(admin, duprule, move);
 	admin->last_used_addr =
@@ -2399,12 +2404,6 @@ struct vcap_rule *vcap_alloc_rule(struct vcap_control *vctrl,
 		return ERR_PTR(-EINVAL);
 
 	vcap_lock(admin);
-	/* Check if a rule with this id already exists */
-	if (vcap_rule_exists(vctrl, id)) {
-		err = -EINVAL;
-		goto out_unlock;
-	}
-
 	/* Check if there is room for the rule in the block(s) of the VCAP */
 	maxsize = vctrl->vcaps[admin->vtype].sw_count; /* worst case rule size */
 	if (vcap_rule_space(admin, maxsize)) {
@@ -2432,9 +2431,26 @@ struct vcap_rule *vcap_alloc_rule(struct vcap_control *vctrl,
 	ri->admin = admin; /* refer to the vcap instance */
 	ri->vctrl = vctrl; /* refer to the client */
 
-	if (vcap_set_rule_id(ri) == 0) {
-		err = -EINVAL;
-		goto out_free;
+	/* Reserve the rule id in the control wide index. The slot holds this
+	 * rule as a tagged pointer until vcap_add_rule() stores the installed
+	 * copy in it (see vcap_insert_rule()). Id lookups skip tagged entries,
+	 * so they only ever find installed rules.
+	 */
+	if (id == 0) {
+		err = xa_alloc(&vctrl->rules, &id,
+			       xa_tag_pointer(ri, VCAP_RULE_RESERVED),
+			       XA_LIMIT(1, INT_MAX), GFP_KERNEL);
+		if (err < 0)
+			goto out_free;
+		ri->data.id = id;
+	} else {
+		err = xa_insert(&vctrl->rules, id,
+				xa_tag_pointer(ri, VCAP_RULE_RESERVED),
+				GFP_KERNEL);
+		if (err == -EBUSY)
+			err = -EEXIST;
+		if (err)
+			goto out_free;
 	}
 
 	vcap_unlock(admin);
@@ -2456,6 +2472,19 @@ void vcap_free_rule(struct vcap_rule *rule)
 	struct vcap_client_actionfield *caf, *next_caf;
 	struct vcap_client_keyfield *ckf, *next_ckf;
 
+	/* A rule id is shared by the caller's rule, the copy installed in the
+	 * list and any decoded copy from vcap_get_rule(), but the index slot
+	 * holds only one of them: the caller's rule as a tagged pointer until
+	 * it is added, then the installed copy. Release the id only when
+	 * freeing the rule that the slot holds, so freeing the other copies is
+	 * a no-op.
+	 */
+	if (ri->vctrl) {
+		xa_cmpxchg(&ri->vctrl->rules, ri->data.id,
+			   xa_tag_pointer(ri, VCAP_RULE_RESERVED), NULL, 0);
+		xa_cmpxchg(&ri->vctrl->rules, ri->data.id, ri, NULL, 0);
+	}
+
 	/* Deallocate the list of keys and actions */
 	list_for_each_entry_safe(ckf, next_ckf, &ri->data.keyfields, ctrl.list) {
 		list_del(&ckf->ctrl.list);
diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.h b/drivers/net/ethernet/microchip/vcap/vcap_api.h
index 05b4b02e59ef..0685652d2878 100644
--- a/drivers/net/ethernet/microchip/vcap/vcap_api.h
+++ b/drivers/net/ethernet/microchip/vcap/vcap_api.h
@@ -9,6 +9,7 @@
 #include <linux/types.h>
 #include <linux/list.h>
 #include <linux/netdevice.h>
+#include <linux/xarray.h>
 
 /* Use the generated API model */
 #include "vcap_ag_api.h"
@@ -276,6 +277,7 @@ struct vcap_control {
 	const struct vcap_statistics *stats; /* client supplied vcap stats */
 	struct list_head list; /* list of vcap instances */
 	struct mutex lock; /* serialize access to all vcap instances */
+	struct xarray rules; /* rule id -> struct vcap_rule_internal lookup */
 };
 
 #endif /* __VCAP_API__ */
diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api_debugfs_kunit.c b/drivers/net/ethernet/microchip/vcap/vcap_api_debugfs_kunit.c
index ac2a3b8c4f32..526dbed68915 100644
--- a/drivers/net/ethernet/microchip/vcap/vcap_api_debugfs_kunit.c
+++ b/drivers/net/ethernet/microchip/vcap/vcap_api_debugfs_kunit.c
@@ -244,6 +244,7 @@ static void vcap_test_api_init(struct vcap_admin *admin)
 	/* Initialize the shared objects */
 	INIT_LIST_HEAD(&test_vctrl.list);
 	mutex_init(&test_vctrl.lock);
+	xa_init_flags(&test_vctrl.rules, XA_FLAGS_ALLOC1);
 	INIT_LIST_HEAD(&admin->list);
 	INIT_LIST_HEAD(&admin->rules);
 	INIT_LIST_HEAD(&admin->enabled);
diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
index 675289001a00..1187a30fa056 100644
--- a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
+++ b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
@@ -234,6 +234,7 @@ static void vcap_test_api_init(struct vcap_admin *admin)
 	/* Initialize the shared objects */
 	INIT_LIST_HEAD(&test_vctrl.list);
 	mutex_init(&test_vctrl.lock);
+	xa_init_flags(&test_vctrl.rules, XA_FLAGS_ALLOC1);
 	INIT_LIST_HEAD(&admin->list);
 	INIT_LIST_HEAD(&admin->rules);
 	INIT_LIST_HEAD(&admin->enabled);
@@ -1690,6 +1691,66 @@ static void vcap_api_rule_insert_reverse_order_test(struct kunit *test)
 	vcap_del_rule(&test_vctrl, &test_netdev, 200);
 }
 
+static void vcap_api_rule_id_test(struct kunit *test)
+{
+	static u32 keydata[32] = {};
+	static u32 mskdata[32] = {};
+	static u32 actdata[32] = {};
+
+	struct vcap_admin admin = {
+		.vtype = VCAP_TYPE_IS0,
+		.first_cid = 10000,
+		.last_cid = 19999,
+		.lookups = 4,
+		.last_valid_addr = 3071,
+		.first_valid_addr = 0,
+		.last_used_addr = 3072,
+		.cache = {
+			.keystream = keydata,
+			.maskstream = mskdata,
+			.actionstream = actdata,
+		},
+	};
+	struct vcap_rule *rule, *copy;
+	long err;
+
+	vcap_test_api_init(&admin);
+
+	rule = vcap_alloc_rule(&test_vctrl, &test_netdev, 10000, VCAP_USER_QOS,
+			       10, 100);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(rule));
+	KUNIT_EXPECT_EQ(test, VCAP_RULE_RESERVED,
+			xa_pointer_tag(xa_load(&test_vctrl.rules, 100)));
+	KUNIT_EXPECT_NULL(test, vcap_rule_load(&test_vctrl, 100));
+	err = PTR_ERR(vcap_get_rule(&test_vctrl, 100));
+	KUNIT_EXPECT_EQ(test, -ENOENT, err);
+	err = PTR_ERR(vcap_alloc_rule(&test_vctrl, &test_netdev, 10000,
+				      VCAP_USER_QOS, 10, 100));
+	KUNIT_EXPECT_EQ(test, -EEXIST, err);
+	vcap_free_rule(rule);
+
+	rule = vcap_alloc_rule(&test_vctrl, &test_netdev, 10000, VCAP_USER_QOS,
+			       10, 100);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(rule));
+	vcap_free_rule(rule);
+	KUNIT_EXPECT_NULL(test, xa_load(&test_vctrl.rules, 100));
+
+	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 10, 100, 12,
+				  3060);
+	KUNIT_EXPECT_NOT_NULL(test, vcap_rule_load(&test_vctrl, 100));
+
+	copy = vcap_get_rule(&test_vctrl, 100);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(copy));
+	KUNIT_EXPECT_EQ(test, 100, copy->id);
+	vcap_free_rule(copy);
+	KUNIT_EXPECT_NOT_NULL(test, vcap_rule_load(&test_vctrl, 100));
+
+	KUNIT_EXPECT_EQ(test, 0, vcap_del_rule(&test_vctrl, &test_netdev, 100));
+	KUNIT_EXPECT_NULL(test, xa_load(&test_vctrl.rules, 100));
+	KUNIT_EXPECT_EQ(test, -ENOENT,
+			vcap_del_rule(&test_vctrl, &test_netdev, 100));
+}
+
 static void vcap_api_rule_remove_at_end_test(struct kunit *test)
 {
 	/* Data used by VCAP Library callback */
@@ -2288,6 +2349,7 @@ static struct kunit_suite vcap_api_rule_remove_test_suite = {
 static struct kunit_case vcap_api_rule_insert_test_cases[] = {
 	KUNIT_CASE(vcap_api_rule_insert_in_order_test),
 	KUNIT_CASE(vcap_api_rule_insert_reverse_order_test),
+	KUNIT_CASE(vcap_api_rule_id_test),
 	{}
 };
 

-- 
2.52.0

