Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646431;
	b=hECxjtotKVcNs/JR2SGJWDnfHHr0hWZTqVWFMu3l1a7NcU1fCi08nXzt9mVIV3nZmHB5
	 DftkW9G1AW413DgPN+AbocgPIdc1B/iXBRxQBbpoXrQ1GcPzTt+wndKcaJLgnbUUK8s2x
	 y6c0CvrpwTlx2t38GZ3gr+kstnIaSp8zGbw7A1ZMayy+iEd4gAVpnCghgFmX2xr8MeZyC
	 Us1bElVm4fUko/ZBvunZXZRJHBWH5L8KoIYg/jXxXFeRg04/eUa0O2RJ0FQ/H/LaInLFq
	 eBNkYxY8hYOBPMPZgRlbFxouMCmcLRuhuQUmBa8ljQenSiDHt9zBqY7piwL6ybRVJiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646431;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=tTjPdktvEClV5jr/yK1zykPtnWEc1KWudeeozclYR9A=;
	b=TOvhrf0xvmw8BEdtqFpTn2HxakJgk1bDC0TYt3xIsCULQ1c2AVZdytXqxv3WGBaEIfCc
	 D3ZiPxAFqrIhNjENBTlwY9/TzoKm1gpzFGeN+JFgPFHlJYq6EwWobV4lT+uMNFI2Xj+J3
	 umc4bNJZJvYH/83okwZAJRMmxQ9V/JyiPsaj3B7naxmg/o8z4lVuGIRmDf9UX+GkaBsMM
	 Jrb9pC8vFvlyNeNhZF9gAqe8rOfgnWy39NGn1P+lgmJN6W4qCYlPrFR3jPCsZQ2ZzokxI
	 LMHNA+tLcVoZTYUqk5rYfzuA69YHDO/bxaO9/nsNkqMW9clrYqxEijT/vBJc3AefrOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=tDs5qPMu;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4E6606A32F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 12:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A4E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=tDs5qPMu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796646439; x=1828182439;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=kH9GoSMVwdV3mNCFsiE0AiexEamCWEoQuXLnHwY7ifs=;
  b=tDs5qPMuZ9F0OCUGFmAqBn0hSKFCOIpdS/sariU0mhlAd/+141MjeERI
   Q2TXIztOoubWil7lDvCxkRsR+OXxCdfg7PEVIM91TT/aL7fuHny4qb/Sf
   BPGNvtFRDfrKmw3i2zMhtiiK3Ln7KAo6MkHGQDfveOCIVi1wI2l8cnJW6
   WBi6IPzCWBbOJiSRk7jOs2w99bhXkCGxiX/AMhPiKWWGYLQLqXjV7Zh/q
   fraNoDtlJf7WVYnv47/riRjjJkWIgEpwcIpG9hjT1UOG/HMNDfLxNFKEY
   XR5/i2CYAajv8QCzeCP6wVf5Y2/RBnjz/iX3AFCTZdqb6pIlAXapCxuHV
   w==;
X-CSE-ConnectionGUID: UOy4t/o3TjehqIt6riwLPg==
X-CSE-MsgGUID: HTe83335SvKkYpzEp9+daQ==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="67557644"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:27:19 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 05:27:09 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Mon, 7 Dec 2026 05:27:07 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Mon, 7 Dec 2026 13:26:24 +0100
Subject: [PATCH net-next 9/9] net: sparx5: report the offload state of
 trapped routes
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
Message-ID: <20261207-sparx5-l3-fib-tracking-v1-9-bb83dbbff918@microchip.com>
References: <20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918@microchip.com>
In-Reply-To: <20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918@microchip.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev

Set the route hardware flags from the driver state for each tracked
FIB entry. Every rule the driver programs traps to the CPU, so a route
with an installed rule is reported as trap.

A route the driver tried and failed to hold, because its rule or its
tracking state could not be created, is reported offload_failed.
For an IPv6 append the incoming siblings are marked on their own, since
the entry does not hold them. That includes an append to a prefix whose
entry was never created or was dropped, as mlxsw does.

Before the driver drops its reference to a route, it clears the flags
of that route, so a route that stays in the FIB without the driver is
not left marked as trapped. A replace is one such case: the replaced
route stays in the FIB when the new route only has a better metric. The
entry keeps its rule across the replace, so the new route is reported
as trap.

An IPv6 source-specific route in a table the driver offloads, which the
driver ignores, is reported offload_failed, as mlxsw does, so userspace
can see that the hardware does not hold it.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
 .../net/ethernet/microchip/sparx5/sparx5_router.c  | 126 +++++++++++++++++++--
 1 file changed, 117 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
index 0e789d85b802..906c4711fb5b 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
@@ -126,6 +126,7 @@ struct sparx5_rr_fib_entry {
 	struct list_head fib_node; /* Router member, all fib entries */
 	struct sparx5_rr_hw_route hw_route;
 	struct sparx5_rr_fib_info fi;
+	bool offload_fail;
 };
 
 static void sparx5_rr_schedule_work(struct sparx5 *sparx5,
@@ -545,6 +546,80 @@ sparx5_rr_fib_entry_create(struct sparx5 *sparx5, struct sparx5_rr_fib_key *key,
 	return ERR_PTR(err);
 }
 
+#if IS_ENABLED(CONFIG_IPV6)
+static void
+sparx5_rr_fib6_entry_offload_mark(struct sparx5_rr_fib6_entry_info *fen6_info,
+				  bool offload,
+				  bool trap,
+				  bool offload_failed)
+{
+	for (int i = 0; i < fen6_info->nrt6; i++)
+		fib6_info_hw_flags_set(&init_net, fen6_info->rt_arr[i], offload,
+				       trap, offload_failed);
+}
+#else
+static void
+sparx5_rr_fib6_entry_offload_mark(struct sparx5_rr_fib6_entry_info *fen6_info,
+				  bool offload,
+				  bool trap,
+				  bool offload_failed)
+{
+}
+#endif
+
+static void
+sparx5_rr_fib4_entry_offload_mark(struct fib_entry_notifier_info *fen4_info,
+				  bool offload,
+				  bool trap,
+				  bool offload_failed)
+{
+	struct fib_rt_info fri;
+
+	fri.fi = fen4_info->fi;
+	fri.tb_id = fen4_info->tb_id;
+	fri.dst = cpu_to_be32(fen4_info->dst);
+	fri.dst_len = fen4_info->dst_len;
+	fri.dscp = fen4_info->dscp;
+	fri.type = fen4_info->type;
+	fri.offload = offload;
+	fri.trap = trap;
+	fri.offload_failed = offload_failed;
+
+	fib_alias_hw_flags_set(&init_net, &fri);
+}
+
+static void sparx5_rr_fib_info_offload_mark(struct sparx5_rr_fib_info *fi,
+					    bool offload, bool trap,
+					    bool offload_failed)
+{
+	switch (fi->version) {
+	case SPARX5_IPV4:
+		sparx5_rr_fib4_entry_offload_mark(&fi->fen4_info, offload, trap,
+						  offload_failed);
+		break;
+	case SPARX5_IPV6:
+		sparx5_rr_fib6_entry_offload_mark(&fi->fe6_info, offload, trap,
+						  offload_failed);
+		break;
+	}
+}
+
+static void sparx5_rr_fib_info_src_mark(struct sparx5_rr_fib_info *fi)
+{
+	if (fi->version == SPARX5_IPV6 && fi->fe6_info.rt_arr[0]->fib6_src.plen)
+		sparx5_rr_fib_info_offload_mark(fi, false, false, true);
+}
+
+static void
+sparx5_rr_fib_entry_offload_mark(struct sparx5_rr_fib_entry *fib_entry)
+{
+	/* Every rule the driver programs traps to the CPU. */
+	sparx5_rr_fib_info_offload_mark(&fib_entry->fi, false,
+					fib_entry->hw_route.vrule_id_valid &&
+					!fib_entry->offload_fail,
+					fib_entry->offload_fail);
+}
+
 static int
 sparx5_rr_lpm_arp_entry_create(struct sparx5 *sparx5,
 			       struct sparx5_iaddr *addr,
@@ -649,6 +724,11 @@ static void sparx5_rr_fib_entry_destroy(struct sparx5 *sparx5,
 	if (fib_entry->hw_route.vrule_id_valid)
 		sparx5_rr_lpm_rule_del(sparx5, fib_entry->hw_route.vrule_id,
 				       "route");
+	/* Clear the flags before dropping the references, the route may
+	 * outlive the offload.
+	 */
+	sparx5_rr_fib_info_offload_mark(&fib_entry->fi, false, false,
+					fib_entry->offload_fail);
 	sparx5_rr_fib_info_put(&fib_entry->fi);
 	kfree(fib_entry);
 }
@@ -663,6 +743,7 @@ sparx5_rr_fib_entry_fi_replace(struct sparx5_rr_fib_entry *fib_entry,
 	fib_entry->fi = *fi;
 	sparx5_rr_fib_info_init(fi, fi->version);
 
+	sparx5_rr_fib_info_offload_mark(&old_fi, false, false, false);
 	sparx5_rr_fib_info_put(&old_fi);
 
 	fib_entry->type = sparx5_rr_fib_info_fib_type(&fib_entry->fi);
@@ -1006,29 +1087,37 @@ static int sparx5_rr_fib_replace(struct sparx5 *sparx5,
 	struct sparx5_rr_fib_key key;
 	int err;
 
-	if (sparx5_rr_fib_info_should_ignore(fi))
-		return 0;
-
 	if (!sparx5_rr_fib_info_should_track(fi))
 		return 0;
 
+	if (sparx5_rr_fib_info_should_ignore(fi)) {
+		sparx5_rr_fib_info_src_mark(fi);
+		return 0;
+	}
+
 	sparx5_rr_fib_info_to_fib_key(fi, &key);
 
 	fib_entry = sparx5_rr_fib_entry_lookup(sparx5, &key);
 	if (fib_entry) {
 		sparx5_rr_fib_entry_fi_replace(fib_entry, fi);
+		sparx5_rr_fib_entry_offload_mark(fib_entry);
 		return 0;
 	}
 
 	/* Holds refs to kernel fib_info */
 	fib_entry = sparx5_rr_fib_entry_create(sparx5, &key, fi);
-	if (IS_ERR(fib_entry))
+	if (IS_ERR(fib_entry)) {
+		sparx5_rr_fib_info_offload_mark(fi, false, false, true);
 		return PTR_ERR(fib_entry);
+	}
 
 	/* The kernel routes whatever the hardware does not hold. */
 	err = sparx5_rr_fib_entry_hw_apply(sparx5, fib_entry);
+	fib_entry->offload_fail = !!err;
 	if (err)
 		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);
+	else
+		sparx5_rr_fib_entry_offload_mark(fib_entry);
 
 	return err;
 }
@@ -1073,20 +1162,36 @@ static int sparx5_rr_fib6_append(struct sparx5 *sparx5,
 	struct sparx5_rr_fib_key key;
 	int err;
 
-	if (sparx5_rr_fib_info_should_ignore(fi))
+	if (sparx5_rr_fib_info_should_ignore(fi)) {
+		if (sparx5_rr_fib_info_should_track(fi))
+			sparx5_rr_fib_info_src_mark(fi);
 		return 0;
+	}
 
 	sparx5_rr_fib_info_to_fib_key(fi, &key);
 
 	fib_entry = sparx5_rr_fib_entry_lookup(sparx5, &key);
-	if (!fib_entry)
+	if (!fib_entry) {
+		if (sparx5_rr_fib_info_should_track(fi))
+			sparx5_rr_fib_info_offload_mark(fi, false, false, true);
 		return 0;
+	}
 
 	err = sparx5_rr_fib_entry_fib_info_add(fib_entry, fi);
-	if (err)
+	if (err) {
+		/* The appended siblings are not in fib_entry->fi, so mark
+		 * them on their own.
+		 */
+		sparx5_rr_fib_info_offload_mark(fi, false, false, true);
+		fib_entry->offload_fail = true;
 		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);
+		return err;
+	}
 
-	return err;
+	/* The rule already traps the prefix, the new siblings included. */
+	sparx5_rr_fib_entry_offload_mark(fib_entry);
+
+	return 0;
 }
 
 static bool sparx5_rr_fib6_rt_exists(struct sparx5_rr_fib6_entry_info *f6i,
@@ -1681,8 +1786,11 @@ static void sparx5_rr_fib_flush(struct sparx5 *sparx5)
 	struct sparx5_rr_fib_entry *fib_entry, *tmp;
 
 	list_for_each_entry_safe(fib_entry, tmp, &sparx5->router->fib_list,
-				 fib_node)
+				 fib_node) {
+		/* Nothing offloads the tracked routes now, clear the flags. */
+		fib_entry->offload_fail = false;
 		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);
+	}
 }
 
 /* Called when the initial fib dump has to be retried. */

-- 
2.52.0

