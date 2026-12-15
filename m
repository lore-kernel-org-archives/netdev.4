Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325852;
	b=rAwo9g62mXCr7BX60n0vPxhYhrqdQGR4P27J9yBuNC+Io5/V44RarpOFhWkjSx+DQsVH
	 85AyVBhcKfzWpg3ts9csbB6mss4tP0MxWC3yZJDgp9dgdz4PHxPTNmmOfjix4fOAOI66g
	 7DNWtf8s7kRExftjcaSl9Q5e0A+EVLK2FAgNDzEoxWXVboFgYt9UnS9adnCt44RpybdSy
	 VAKrVnc1s7zTKAj0h9BwLSCvIAB5z/tVrED47CJpj50G1itn7bfp7aRzOOD8o1l852QGS
	 Z1ClF002Pp+9cK33P2wiaeC2rLle9WJ6xprOU4jNo3GD7Aj03Sz4Wp1qguoVNV60SWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325852;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=iPhs/VMBL/DhZjayb2HsZaHCRUYht351O1FPSM0XoRc=;
	b=QSQJF2zMAvi3ewFKxSnXGphCASSefTD0bCPHsRQ0voURrVpedVMIqSmF9JhXJOF2IToL
	 EIR+BgvaBIF1LTfqfBsVHk6/WkQJZy08LbWSuxnIEpBjnQoW++ouB9I/XriycyT26sSiE
	 vsHWh5FJpo6r4w30oRrGG+Dphp/kTflL9wDk8LYcXvUi6Vze9tDMiVFGup7z+ec8J2IYy
	 f9D1YO+KrHhd8B7wtz2ercmz1O9LGtUMjRIOjYs+DKFD+Z7AFeRzvIlAbY3V6H7RJo94J
	 lixHxDT247us0WBmY+fnPRCcbMygqmiRgb7gcdAWX2AaV8RnBAD/yoRN4eDGz+o8W9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=szG02Cc7;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25485606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25485606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=szG02Cc7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797325851; x=1828861851;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=1FFqXoICk4XinxyYU3XRg83vNCzYu1JHBNiiNx/muYI=;
  b=szG02Cc7rvONU1dtuOtOcuEmubGEllM+faEfz4EhhxT44dylXlIHnoLi
   G8VgyhXJRqp9TS/dKfOfYM5AZh1zEOT8HIKCZKV8LgLb8llyzmJMe9PfC
   EWS8ZCrWHOX7/pYNngWPZv12mBbJqIcmYx7sJhecqg07T33wD6RnRvY0T
   Oa7zTky/EuiJZdGHz7WHJP3rrIcHe5Qh8NWxjajJdDP2oeXPZgOUhSy6a
   fPJ4KWkwGW15TA9/DVXVK2LHmMHejOm/uIO14vsUo0LoJYE7Qgh/cI74X
   WjsL9MXElafYJDknls/pCPhyXfxv0q2/pWOOwmgtA4b6cXtZ501q47R2O
   A==;
X-CSE-ConnectionGUID: B2zFo2kARLCy0o3Pf837gQ==
X-CSE-MsgGUID: AsqGd/kCR7O8MSnrOlSFQQ==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="66916817"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 02:10:51 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 02:10:51 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 02:10:48 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Tue, 15 Dec 2026 10:10:02 +0100
Subject: [PATCH net-next v3 01/10] net: microchip: vcap: fix rule move for
 rules of coprime size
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
Message-ID: <20261215-sparx5-l3-fib-tracking-v3-1-5f6325333bea@microchip.com>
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

The hardware moves a contiguous block of rule addresses by one uniform
offset, while the software updates the address of each rule on its own,
to a space-optimal address relative to its neighbour. The two agree only
while the rule sizes of a VCAP form a divisibility chain, such as 1, 2,
6 and 12, because an offset valid for the largest rule is then valid for
every smaller one. All current VCAP API clients use such sizes. The LPM
VCAP of sparx5 and lan969x, added later in this series, has rules of
size 1, 2, 3 and 6, and is the first to hit the bug.

The VCAP rule model:

- A rule with keyset size K and actionset size M has size N = max(K, M).
- Rules are naturally aligned, start_addr % N == 0.
- Rules are sorted by size, with larger rules at higher addresses.
- The hardware moves a contiguous block of addresses by a uniform offset.

With rules of coprime size, four things go wrong:

1) On insert, the move count includes addresses beyond the moved block.
   With padding between rules of different sizes it overshoots and
   corrupts the rule above.

2) The move offset does not keep the whole block aligned. The per-rule
   offsets differ from the uniform hardware offset, so hardware and
   software disagree and rules end up misaligned.

3) On delete, the addresses of the removed rule are not initialized.
   Because of padding, the moved block may not cover all of them, which
   leaves stale data. The source addresses of the move need no init,
   since the VCAP_UPDATE_CTRL register description states that move
   operations disable the rules they move.

4) On delete, the offset is derived from the rule size plus a per-rule
   gap sum rather than from the free span, so the space of the removed
   rule is not reclaimed correctly.

For example, inserting an X6 rule above an X3 rule at 24 and an X2 rule
at 22, which the software moves to 15 and 12, makes the old code move 6
addresses by 10, where the block is 5 addresses:

  Addr  Rule (SW)     Addr  Rule (HW)
    17  X3              17
    16  X3              16  X3
    15  X3              15  X3
    14                  14  X3  <- misaligned (14 % 3 != 0)
    13  X2              13  X2
    12  X2              12  X2

Move all rules below the insertion or deletion point as one block, by
one offset that is a multiple of the LCM of the rule sizes in the block,
so every rule stays aligned and the software addresses follow the
hardware. On insert, the offset is the distance from the address of the
new rule to the top of the block, rounded up to that LCM, and the move
count is exactly the addresses the block occupies. On delete, the
addresses of the removed rule are initialized before the move, and the
free span it leaves, including adjacent padding, is reclaimed rounded
down to the LCM. Padding inside the block is kept, and a span smaller
than the LCM reclaims nothing.

The insert now checks the space under the vcap lock, and fails with
-ENOSPC when the rule or the moved block would end below
first_valid_addr. The old code checked neither, and relied on
vcap_rule_space() in vcap_val_rule(), which counts only the size of the
new rule, while keeping the block aligned can take more room. When there
is a gap between the block and the rule above it, the block moves to
higher addresses, so an insert can now move rules either way. A rule
inserted before the first rule is placed at the top of the VCAP, below
last_valid_addr + 1, instead of directly above the old first rule.

The kunit tests already mix rules of size 2 and 3, and expected the
offsets, counts and addresses of the old code. Update them to the
aligned results, and start the insert tests from an X12 rule at
last_used_addr, which is aligned to its size.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
Changes in v2:
- Describe the -ENOSPC of the append and the move path, moves to higher
  addresses and the placement of a front insert in the commit message.
---
 drivers/net/ethernet/microchip/vcap/vcap_api.c     | 174 +++++++++++++--------
 .../net/ethernet/microchip/vcap/vcap_api_kunit.c   |  81 ++++++----
 2 files changed, 160 insertions(+), 95 deletions(-)

diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
index 0f8d98f2094d..4fed72509422 100644
--- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
+++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c
@@ -4,6 +4,8 @@
  * Copyright (c) 2022 Microchip Technology Inc. and its subsidiaries.
  */
 
+#include <linux/lcm.h>
+#include <linux/math.h>
 #include <linux/types.h>
 
 #include "vcap_api_private.h"
@@ -2106,12 +2108,58 @@ static u32 vcap_set_rule_id(struct vcap_rule_internal *ri)
 	return ri->data.id;
 }
 
+static void vcap_move_from_block(u32 base_addr,
+				 struct vcap_rule_internal *block_first,
+				 struct vcap_rule_internal *block_last,
+				 int block_lcm, struct vcap_rule_move *move)
+{
+	int unaligned_offset;
+
+	if (!block_first || !block_last)
+		return;
+
+	move->addr = block_last->addr;
+	move->count = block_first->addr + block_first->size - block_last->addr;
+	unaligned_offset = (block_first->addr + block_first->size) - base_addr;
+	if (unaligned_offset > 0)
+		move->offset = roundup(unaligned_offset, block_lcm);
+	else
+		move->offset = (unaligned_offset / block_lcm) * block_lcm;
+}
+
+static void vcap_move_rules_sw(struct vcap_admin *admin,
+			       struct vcap_rule_internal *pos,
+			       const struct vcap_rule_move *move)
+{
+	if (move->count == 0 || move->offset == 0)
+		return;
+
+	list_for_each_entry_continue(pos, &admin->rules, list)
+		pos->addr -= move->offset;
+}
+
+static int vcap_find_move_block_lcm(struct vcap_admin *admin,
+				    struct vcap_rule_internal *pos)
+{
+	int block_lcm = 1;
+
+	list_for_each_entry_continue(pos, &admin->rules, list) {
+		block_lcm = lcm(block_lcm, pos->size);
+		if (pos->size <= 2)
+			break;
+	}
+
+	return block_lcm;
+}
+
 static int vcap_insert_rule(struct vcap_rule_internal *ri,
 			    struct vcap_rule_move *move)
 {
+	struct vcap_rule_internal *duprule, *iter, *block_first = NULL,
+						   *block_last;
 	int sw_count = ri->vctrl->vcaps[ri->admin->vtype].sw_count;
-	struct vcap_rule_internal *duprule, *iter, *elem = NULL;
 	struct vcap_admin *admin = ri->admin;
+	int block_lcm;
 	u32 addr;
 
 	ri->sort_key = vcap_sort_key(sw_count, ri->size, ri->data.user,
@@ -2124,12 +2172,15 @@ static int vcap_insert_rule(struct vcap_rule_internal *ri,
 	 */
 	list_for_each_entry(iter, &admin->rules, list) {
 		if (ri->sort_key < iter->sort_key) {
-			elem = iter;
+			block_first = iter;
 			break;
 		}
 	}
 
-	if (!elem) {
+	if (!block_first) {
+		if (vcap_rule_space(admin, ri->size))
+			return -ENOSPC;
+
 		ri->addr = vcap_next_rule_addr(admin->last_used_addr, ri);
 		admin->last_used_addr = ri->addr;
 
@@ -2142,10 +2193,13 @@ static int vcap_insert_rule(struct vcap_rule_internal *ri,
 		return 0;
 	}
 
-	/* Reuse the space of the current rule */
-	addr = elem->addr + elem->size;
+	block_last = list_last_entry(&admin->rules, typeof(*ri), list);
+
+	/* Reuse the space and padding of the current rule */
+	addr = admin->last_valid_addr + 1;
+	if (!list_is_first(&block_first->list, &admin->rules))
+		addr = list_prev_entry(block_first, list)->addr;
 	ri->addr = vcap_next_rule_addr(addr, ri);
-	addr = ri->addr;
 
 	/* Add a copy of the rule to the VCAP list */
 	duprule = vcap_dup_rule(ri, ri->state == VCAP_RS_DISABLED);
@@ -2153,29 +2207,33 @@ static int vcap_insert_rule(struct vcap_rule_internal *ri,
 		return PTR_ERR(duprule);
 
 	/* Add before the current entry */
-	list_add_tail(&duprule->list, &elem->list);
+	list_add_tail(&duprule->list, &block_first->list);
 
-	/* Update the current rule */
-	elem->addr = vcap_next_rule_addr(addr, elem);
-	addr = elem->addr;
+	/* Collect block move info in struct move, to update VCAP HW later */
+	block_lcm = vcap_find_move_block_lcm(admin, duprule);
+	vcap_move_from_block(ri->addr, block_first, block_last, block_lcm,
+			     move);
 
-	/* Update the address in the remaining rules in the list */
-	list_for_each_entry_continue(elem, &admin->rules, list) {
-		elem->addr = vcap_next_rule_addr(addr, elem);
-		addr = elem->addr;
+	if ((int)block_last->addr - move->offset < admin->first_valid_addr) {
+		list_del(&duprule->list);
+		vcap_free_rule(&duprule->data);
+		return -ENOSPC;
 	}
 
-	/* Update the move info */
-	move->addr = admin->last_used_addr;
-	move->count = ri->addr - addr;
-	move->offset = admin->last_used_addr - addr;
-	admin->last_used_addr = addr;
+	/* Apply move to SW */
+	vcap_move_rules_sw(admin, duprule, move);
+	admin->last_used_addr =
+		list_last_entry(&admin->rules, typeof(*ri), list)->addr;
+
 	return 0;
 }
 
 static void vcap_move_rules(struct vcap_rule_internal *ri,
 			    struct vcap_rule_move *move)
 {
+	if (move->count == 0 || move->offset == 0)
+		return;
+
 	ri->vctrl->ops->move(ri->ndev, ri->admin, move->addr,
 			 move->offset, move->count);
 }
@@ -2285,8 +2343,7 @@ int vcap_add_rule(struct vcap_rule *rule)
 		       __func__, __LINE__, ret);
 		goto out;
 	}
-	if (move.count > 0)
-		vcap_move_rules(ri, &move);
+	vcap_move_rules(ri, &move);
 
 	/* Set the counter to zero */
 	ret = vcap_write_counter(ri, &ctr);
@@ -2501,59 +2558,51 @@ int vcap_mod_rule(struct vcap_rule *rule)
 }
 EXPORT_SYMBOL_GPL(vcap_mod_rule);
 
-/* Return the alignment offset for a new rule address */
-static int vcap_valid_rule_move(struct vcap_rule_internal *el, int offset)
-{
-	return (el->addr + offset) % el->size;
-}
-
-/* Update the rule address with an offset */
-static void vcap_adjust_rule_addr(struct vcap_rule_internal *el, int offset)
-{
-	el->addr += offset;
-}
-
 /* Rules needs to be moved to fill the gap of the deleted rule */
 static int vcap_fill_rule_gap(struct vcap_rule_internal *ri)
 {
+	struct vcap_rule_internal *block_first = NULL, *block_last = NULL;
 	struct vcap_admin *admin = ri->admin;
-	struct vcap_rule_internal *elem;
-	struct vcap_rule_move move;
-	int gap = 0, offset = 0;
+	struct net_device *ndev = ri->ndev;
+	struct vcap_rule_move move = {};
+	int block_lcm, addr;
 
-	/* If the first rule is deleted: Move other rules to the top */
-	if (list_is_first(&ri->list, &admin->rules))
-		offset = admin->last_valid_addr + 1 - ri->addr - ri->size;
+	if (!list_is_last(&ri->list, &admin->rules)) {
+		block_first = list_next_entry(ri, list);
+		block_last = list_last_entry(&admin->rules, typeof(*ri), list);
+	}
 
-	/* Locate gaps between odd size rules and adjust the move */
-	elem = ri;
-	list_for_each_entry_continue(elem, &admin->rules, list)
-		gap += vcap_valid_rule_move(elem, ri->size);
+	addr = admin->last_valid_addr + 1;
+	if (!list_is_first(&ri->list, &admin->rules))
+		addr = list_prev_entry(ri, list)->addr;
 
-	/* Update the address in the remaining rules in the list */
-	elem = ri;
-	list_for_each_entry_continue(elem, &admin->rules, list)
-		vcap_adjust_rule_addr(elem, ri->size + gap + offset);
+	block_lcm = vcap_find_move_block_lcm(admin, ri);
+	vcap_move_from_block(addr, block_first, block_last, block_lcm, &move);
 
-	/* Update the move info */
-	move.addr = admin->last_used_addr;
-	move.count = ri->addr - admin->last_used_addr - gap;
-	move.offset = -(ri->size + gap + offset);
+	/* Apply move to SW representation */
+	vcap_move_rules_sw(admin, ri, &move);
 
-	/* Do the actual move operation */
+	/* Initialize space used by ri, as it may not be overwritten by move */
+	ri->vctrl->ops->init(ndev, admin, ri->addr, ri->size);
+
+	/* Apply move to HW. Move operations disable the rules they move, as
+	 * VCAP_UPDATE_CTRL documents, so the vacated positions need no init.
+	 */
 	vcap_move_rules(ri, &move);
 
-	return gap + offset;
+	if (block_last)
+		return block_last->addr;
+
+	return addr;
 }
 
 /* Delete rule in a VCAP instance */
 int vcap_del_rule(struct vcap_control *vctrl, struct net_device *ndev, u32 id)
 {
-	struct vcap_rule_internal *ri, *elem;
+	struct vcap_rule_internal *ri;
 	struct vcap_admin *admin;
-	int gap = 0, err;
+	int err;
 
-	/* This will later also handle rule moving */
 	if (!ndev)
 		return -ENODEV;
 	err = vcap_api_check(vctrl);
@@ -2566,23 +2615,12 @@ int vcap_del_rule(struct vcap_control *vctrl, struct net_device *ndev, u32 id)
 
 	admin = ri->admin;
 
-	if (ri->addr > admin->last_used_addr)
-		gap = vcap_fill_rule_gap(ri);
+	admin->last_used_addr = vcap_fill_rule_gap(ri);
 
 	/* Delete the rule from the list of rules and the cache */
 	list_del(&ri->list);
-	vctrl->ops->init(ndev, admin, admin->last_used_addr, ri->size + gap);
 	vcap_free_rule(&ri->data);
 
-	/* Update the last used address, set to default when no rules */
-	if (list_empty(&admin->rules)) {
-		admin->last_used_addr = admin->last_valid_addr + 1;
-	} else {
-		elem = list_last_entry(&admin->rules, struct vcap_rule_internal,
-				       list);
-		admin->last_used_addr = elem->addr;
-	}
-
 	vcap_unlock(admin);
 	return err;
 }
diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
index 83de384d3e3b..675289001a00 100644
--- a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
+++ b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
@@ -1576,7 +1576,7 @@ static void vcap_api_rule_insert_in_order_test(struct kunit *test)
 		.lookups = 4,
 		.last_valid_addr = 3071,
 		.first_valid_addr = 0,
-		.last_used_addr = 800,
+		.last_used_addr = 804,
 		.cache = {
 			.keystream = keydata,
 			.maskstream = mskdata,
@@ -1584,15 +1584,28 @@ static void vcap_api_rule_insert_in_order_test(struct kunit *test)
 		},
 	};
 
+	struct vcap_rule_internal ri0 = {
+		.data = {
+			.id = 2001,
+		},
+		.addr = 804,
+		.size = 12,
+		.sort_key = vcap_sort_key(12, 12, 0, 0),
+		.admin = &admin,
+		.counter_id = 2002,
+		.vctrl = &test_vctrl,
+	};
+
 	vcap_test_api_init(&admin);
+	list_add_tail(&ri0.list, &admin.rules);
 
 	/* Create rules with different sizes and check that they are placed
 	 * at the correct address in the VCAP according to size
 	 */
-	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 10, 500, 12, 780);
-	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 20, 400, 6, 774);
-	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 30, 300, 3, 771);
-	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 40, 200, 2, 768);
+	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 10, 500, 12, 792);
+	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 20, 400, 6, 786);
+	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 30, 300, 3, 783);
+	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 40, 200, 2, 780);
 
 	vcap_del_rule(&test_vctrl, &test_netdev, 200);
 	vcap_del_rule(&test_vctrl, &test_netdev, 300);
@@ -1614,7 +1627,7 @@ static void vcap_api_rule_insert_reverse_order_test(struct kunit *test)
 		.lookups = 4,
 		.last_valid_addr = 3071,
 		.first_valid_addr = 0,
-		.last_used_addr = 800,
+		.last_used_addr = 804,
 		.cache = {
 			.keystream = keydata,
 			.maskstream = mskdata,
@@ -1622,40 +1635,54 @@ static void vcap_api_rule_insert_reverse_order_test(struct kunit *test)
 		},
 	};
 	struct vcap_rule_internal *elem;
-	u32 exp_addr[] = {780, 774, 771, 768, 767};
+	u32 exp_addr[] = {804, 792, 786, 783, 780};
 	int idx;
 
+	/* Existing X12 rule at last_used_addr */
+	struct vcap_rule_internal ri0 = {
+		.data = {
+			.id = 2001,
+		},
+		.addr = 804,
+		.size = 12,
+		.sort_key = vcap_sort_key(12, 12, 0, 0),
+		.admin = &admin,
+		.counter_id = 2002,
+		.vctrl = &test_vctrl,
+	};
+
 	vcap_test_api_init(&admin);
+	list_add_tail(&ri0.list, &admin.rules);
 
 	/* Create rules with different sizes and check that they are placed
 	 * at the correct address in the VCAP according to size
 	 */
-	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 20, 200, 2, 798);
+	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 20, 200, 2, 802);
 	KUNIT_EXPECT_EQ(test, 0, test_move_offset);
 	KUNIT_EXPECT_EQ(test, 0, test_move_count);
 	KUNIT_EXPECT_EQ(test, 0, test_move_addr);
 
-	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 30, 300, 3, 795);
-	KUNIT_EXPECT_EQ(test, 6, test_move_offset);
-	KUNIT_EXPECT_EQ(test, 3, test_move_count);
-	KUNIT_EXPECT_EQ(test, 798, test_move_addr);
+	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 30, 300, 3, 801);
+	KUNIT_EXPECT_EQ(test, 4, test_move_offset);
+	KUNIT_EXPECT_EQ(test, 2, test_move_count);
+	KUNIT_EXPECT_EQ(test, 802, test_move_addr);
 
-	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 40, 400, 6, 792);
+	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 40, 400, 6, 798);
 	KUNIT_EXPECT_EQ(test, 6, test_move_offset);
 	KUNIT_EXPECT_EQ(test, 6, test_move_count);
-	KUNIT_EXPECT_EQ(test, 792, test_move_addr);
+	KUNIT_EXPECT_EQ(test, 798, test_move_addr);
 
-	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 50, 500, 12, 780);
-	KUNIT_EXPECT_EQ(test, 18, test_move_offset);
+	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 50, 500, 12, 792);
+	KUNIT_EXPECT_EQ(test, 12, test_move_offset);
 	KUNIT_EXPECT_EQ(test, 12, test_move_count);
-	KUNIT_EXPECT_EQ(test, 786, test_move_addr);
+	KUNIT_EXPECT_EQ(test, 792, test_move_addr);
 
 	idx = 0;
 	list_for_each_entry(elem, &admin.rules, list) {
 		KUNIT_EXPECT_EQ(test, exp_addr[idx], elem->addr);
 		++idx;
 	}
-	KUNIT_EXPECT_EQ(test, 768, admin.last_used_addr);
+	KUNIT_EXPECT_EQ(test, 780, admin.last_used_addr);
 
 	vcap_del_rule(&test_vctrl, &test_netdev, 500);
 	vcap_del_rule(&test_vctrl, &test_netdev, 400);
@@ -1775,7 +1802,7 @@ static void vcap_api_rule_remove_in_middle_test(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, 768, test_move_addr);
 	KUNIT_EXPECT_EQ(test, -6, test_move_offset);
 	KUNIT_EXPECT_EQ(test, 6, test_move_count);
-	KUNIT_EXPECT_EQ(test, 768, test_init_start);
+	KUNIT_EXPECT_EQ(test, 774, test_init_start);
 	KUNIT_EXPECT_EQ(test, 6, test_init_count);
 	KUNIT_EXPECT_EQ(test, 774, admin.last_used_addr);
 
@@ -1785,8 +1812,8 @@ static void vcap_api_rule_remove_in_middle_test(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, 774, test_move_addr);
 	KUNIT_EXPECT_EQ(test, -4, test_move_offset);
 	KUNIT_EXPECT_EQ(test, 2, test_move_count);
-	KUNIT_EXPECT_EQ(test, 774, test_init_start);
-	KUNIT_EXPECT_EQ(test, 4, test_init_count);
+	KUNIT_EXPECT_EQ(test, 777, test_init_start);
+	KUNIT_EXPECT_EQ(test, 3, test_init_count);
 	KUNIT_EXPECT_EQ(test, 778, admin.last_used_addr);
 
 	test_init_rule_deletion();
@@ -1795,8 +1822,8 @@ static void vcap_api_rule_remove_in_middle_test(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, 778, test_move_addr);
 	KUNIT_EXPECT_EQ(test, -20, test_move_offset);
 	KUNIT_EXPECT_EQ(test, 2, test_move_count);
-	KUNIT_EXPECT_EQ(test, 778, test_init_start);
-	KUNIT_EXPECT_EQ(test, 20, test_init_count);
+	KUNIT_EXPECT_EQ(test, 780, test_init_start);
+	KUNIT_EXPECT_EQ(test, 12, test_init_count);
 	KUNIT_EXPECT_EQ(test, 798, admin.last_used_addr);
 
 	test_init_rule_deletion();
@@ -1856,11 +1883,11 @@ static void vcap_api_rule_remove_in_front_test(struct kunit *test)
 	ret = vcap_del_rule(&test_vctrl, &test_netdev, 400);
 	KUNIT_EXPECT_EQ(test, 0, ret);
 	KUNIT_EXPECT_EQ(test, 786, test_move_addr);
-	KUNIT_EXPECT_EQ(test, -8, test_move_offset);
+	KUNIT_EXPECT_EQ(test, -6, test_move_offset);
 	KUNIT_EXPECT_EQ(test, 6, test_move_count);
-	KUNIT_EXPECT_EQ(test, 786, test_init_start);
-	KUNIT_EXPECT_EQ(test, 8, test_init_count);
-	KUNIT_EXPECT_EQ(test, 794, admin.last_used_addr);
+	KUNIT_EXPECT_EQ(test, 792, test_init_start);
+	KUNIT_EXPECT_EQ(test, 6, test_init_count);
+	KUNIT_EXPECT_EQ(test, 792, admin.last_used_addr);
 
 	vcap_del_rule(&test_vctrl, &test_netdev, 200);
 	vcap_del_rule(&test_vctrl, &test_netdev, 300);

-- 
2.52.0

