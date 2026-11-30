Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032267;
	b=JzF88OJYLKUGK5WCVF2qfBPkHCmfqgcdBMjpFufzkMlAOREBzx6EebV034GXsWMhUMlM
	 gRckK2EPQI5Gv7N8rhS48Qr15EEBwnNiArRbu9zD+whDhSQEtFfmE9u7pNJKWo9cVm/wb
	 fY8X+gtMuS8lizJvbO0Wj+ikxucIsyR41+YjNp/E3R3uUogm/SncEYlE6ggAN6/nY74Os
	 zG9OFH0oxUEfNYucvmN06wtX0hv5Y16jWpQ0sA3ZxQLi2cIn90SQSLxXSPLyi+4hpujHv
	 ea9v3CHLpbmBgUJZIZlvRkaXUSXit+aEnyRuX6oWsVSWUKR6Nh4frZ9ga+GjV1tkM/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qa7i3jXDme+tEl1awPkES3SmjRoKGUPmaWIkbbf3xNw=;
	b=HnkU5hXCQsZBLtXkg+Ccp6MWc5k3HOg8Xy8K0tk8RuFs9JZo3Qymp3mhS6OYuOeKuI3b
	 MKsP6y64gqh3z17pX8mIPP269b7/O4Y92OhltOrR6/UA+mtRCWP+cWvSq8tpKFtH4/ETl
	 OwA6fYkn85L5T/CP6Veynx9hzs2/n9394TB2V3WJLz6ktcpVwPkGR76Yw3URhMFAFAVKz
	 r14Z5kulzfSlIxP+BvSoTrkrHqDrsljbRKmA4B1X4yi9pDoTCM8NQj7QXN9k8aIRUeuPJ
	 NegUj/yAEiB+EsmLrYtbPt3pxiErRho9YtfMYrN1ZO7aTXxmQUCxEIbPcGYEghUfciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=NHSfbM4W;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404B8606A69C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 404B8606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=NHSfbM4W
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1ae58d17cd9so11737590c88.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 01:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796032266; x=1796637066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qa7i3jXDme+tEl1awPkES3SmjRoKGUPmaWIkbbf3xNw=;
        b=NHSfbM4WJxyfaF7vk4W+CbreLaeQprAaakXQG3fj09fJeK5HevfPlnNGtM8dsTHvnx
         LJHwZMpqlhzhjT8lKBBUhJRMTBzjTXLV4jV8XWMeQsCRLmMgf8pkNw5JJ/GzMPgPffWp
         R/zu8WK+gy6zbH/LDHDH2yIOQYx+5NBwa36qboFLM10dqjpBrjFDzcAvHyEjCy1Ice5C
         g1jxa0Yx/dPLX4x8oaMnB0vSAuUOVAk/bHc319U6PIUvgWLtOBYzEwuhrvd2rxbUH/8i
         sjyyG6/+9Vex1wxw7OkjWJjWyNOcTaGmM94iXGWVYR9AWWww5VeuMJmlMaz3gimk+R7w
         afFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032266; x=1796637066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qa7i3jXDme+tEl1awPkES3SmjRoKGUPmaWIkbbf3xNw=;
        b=ovUiJPeNl/xWkRhYfG5hl3GOHunTYhk1Rt4YhKmydbRjEUviTXD/nxe/Zvk9JQJ7f+
         DwU+W2VAbixIik6YW00eGy8drm8DRyxyJywGQypOowN7XYujjH/UTVPjsErpfCGgOCZ1
         /Y08MJvUCoDhw85vyJ+5erZK8RNlgWYxK4Kx4hCNjptdh1Ev8AtYPrdOi9efsgzRgDXP
         k87JCSbI6UYMmoPWQg6gAyUCl2CDH4ALZGEaeFuWAnAbAdlSCFCZxHUw2qHcCTA5VWd6
         ZKC+MqCaMH2dYriQ8F+Sam3OWP+7fv6B13qd8hxssE4S+Nhcy8bsx0LBN9pmECXAVIkV
         yk6g==
X-Gm-Message-State: APuU4Z8J+rFAPM3xIFt1zosKoRuNTvslgwlb3gv3qsqO/10VvXGxFdjH
	0Q6/YZyjKlULtBXSIjQ+ciXNteI9umVEkG7FNFVfsssWUSQyBEWIUuNqGKNEwshOZuI=
X-Gm-Gg: AZFdTZe/LgKYxjigGcNHqTtFQBhX+KxJMFyAn0s2MvuXK2L1yZj6xqOQ3o7j8+61A0O
	7E1Se6V5JyxLOLw+Szia6XsgbVq0haH3yKBjrJVpR6uyAfz2Ja1jiAbQtLMiYcqkADmhAn/8y3J
	RGCfLd9nydFmCTCjI5cQwyaaO36uIFbgn3K7LepOJ5L4Ln8pbh2T+pDPkzRdyNwJ03RBPByH8K6
	3D6epKGdntd92jk9Hdxf3XaSi28qZt2vpHBO1kAduCpB7u/iPNj3W2lY4HJq5JUWDastwIMz9jS
	zQRz9XNaEqCOYmGasZn1CnGY8sYbcBvUCwHRK8NKduzDc5ZyULIMMstKR3EpixIM+WDGv3aIgLF
	YkNBMVQTtpdizPv/SM16GAwdlSe9eMFdgH9VsoaXh8mhfAHASEP3MDOHVxd3EXWOmTfcdRpK6eo
	ZtsRVUXLQrTpq10kMreu5GPxrfuSmxRPyX5RWp02P0yabENRkftpcyNxIY42of/ELEWSIJNKxXv
	fgsiaR9wB9eC8iuV+nLuFMG1dkBYHb0UqmCAUU2uUV68LEYr1mPLqeJ1799k8qO9LLanof1lg13
	qLLxZ4ZY8Z3TfAaEnMCTBU3T/R3eE31bPcjETGiGYz0bOg+P+KBhwf6Y2iZhoNXNmBWm0xFDwa+
	3ATLlO1nOH+QQLJqalCEKl34p6Gw=
X-Received: by 2002:a05:701b:428a:10b0:190:da74:2c89 with SMTP id a92af1059eb24-1b5568a287cmr33817487c88.21.1796032266137;
        Mon, 30 Nov 2026 01:51:06 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm93595422c88.5.2026.11.30.01.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:51:05 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v5 3/3] amt: make the per-tunnel group and source limits configurable
Date: Mon, 30 Nov 2026 09:50:59 +0000
Message-ID: <20261130095059.1301582-4-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130095059.1301582-1-omar@blockcast.net>
References: <20261130095059.1301582-1-omar@blockcast.net>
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

A relay caps the state one gateway tunnel can hold at AMT_MAX_GROUP (32)
group records and AMT_MAX_SOURCE (128) source records, counted across
all of the tunnel's groups. Both are compile-time constants. An SSM
receiver uses a source record for every (S,G) it joins, so a gateway that
needs more than 32 groups or 128 channels through one tunnel has the
excess joins dropped, and the relay operator cannot raise either limit.

Add IFLA_AMT_MAX_GROUPS and IFLA_AMT_MAX_SOURCES, read when the link is
created, like IFLA_AMT_MAX_TUNNELS. Zero or an absent attribute keeps the
current defaults. Gateways drive these allocations, so the policy caps
them at 512 groups and 4096 sources per tunnel, and strict_start_type
has it validate them, and any attribute added after them, strictly.
Report both limits in amt_fill_info().

The group and source hashes keep their AMT_HSIZE (256) buckets. Sizing
them from max_sources would push every group node and tunnel node into
kmalloc-8k once max_sources passed 2048, doubling per-group memory; at
4096 sources in one group a chain averages 16 entries, which only makes
a lookup longer.

Raising the limits also raises the previous patch's bound on the work of
one Membership Update, twice what refreshing every group the tunnel may
hold costs. A lookup that misses walks the whole chain of its bucket,
which averages max_sources / hash_buckets entries, so the cost now
counts each lookup for that many visits: one at the defaults, 16 at 4096
sources. The bound is then about 3.0 million bucket, source and chain
visits at 512 groups and 4096 sources, 25 times the default 120,320. Cap
it at what one legitimate report can cost. A host splits its report to
the MTU, so a report names at most mtu / 8 groups, IGMPv3 records being
the smallest, and at most mtu / 4 sources, which caps the lookups it may
charge. On a 1500-byte stream link that caps one Update at about 440,000
visits at the ceilings, 3.7 times the default, above the roughly 357,000
that the largest legitimate report costs. A gateway sizes its reports to
its own MTU, not to the relay's, so the cap assumes at least an Ethernet
link so a relay whose own MTU was lowered does not truncate a legitimate
refresh. At the defaults that covers all 32 groups: the previous bound
stays unless that MTU is below 528, which lowers it to no less than the
60,160 that refreshing 32 groups costs. A report larger than the relay's
own MTU, from a gateway on a jumbo link to a relay on a standard one,
has the records past the bound ignored at high limits, as an over-budget
report already does.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c        | 68 +++++++++++++++++++++++++++++++++-------
 include/net/amt.h        |  9 ++++++
 include/uapi/linux/amt.h |  8 +++++
 3 files changed, 73 insertions(+), 12 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 125db76e0..b3e43fc1e 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -2157,6 +2157,15 @@ static void amt_igmpv2_leave_handler(struct amt_dev *amt, struct sk_buff *skb,
 		amt_del_group(amt, gnode);
 }
 
+/* What one source lookup can cost: a miss walks the whole chain of its
+ * bucket, which holds max_sources / hash_buckets entries on average once
+ * the tunnel may hold more sources than the group has buckets.
+ */
+static u32 amt_lookup_cost(const struct amt_dev *amt)
+{
+	return DIV_ROUND_UP(amt->max_sources, amt->hash_buckets);
+}
+
 /* The source-state work one group record can cause: AMT_REC_WALKS passes
  * over the group's buckets and sources, which add_srcs may grow by nsrcs,
  * plus AMT_REC_LOOKUPS hash lookups per record source.
@@ -2164,21 +2173,45 @@ static void amt_igmpv2_leave_handler(struct amt_dev *amt, struct sk_buff *skb,
 static u64 amt_rec_cost(const struct amt_dev *amt, u32 nr_sources, u16 nsrcs)
 {
 	return (u64)AMT_REC_WALKS * (amt->hash_buckets + nr_sources + nsrcs) +
-	       (u64)AMT_REC_LOOKUPS * nsrcs;
+	       (u64)AMT_REC_LOOKUPS * amt_lookup_cost(amt) * nsrcs;
+}
+
+/* The work of a report naming @recs groups, each walked in full, plus two
+ * passes over every source the tunnel may hold and @lookups source lookups.
+ */
+static u64 amt_report_cost(const struct amt_dev *amt, u64 recs, u64 lookups)
+{
+	return (u64)AMT_REC_WALKS *
+	       (recs * amt->hash_buckets + 2 * (u64)amt->max_sources) +
+	       (u64)AMT_REC_LOOKUPS * amt_lookup_cost(amt) * lookups;
 }
 
-/* The most work one Membership Update may cause: twice what refreshing
- * every group the tunnel may hold, with every source, costs.  The packet
- * length used to be the only bound, and a report that names one full
- * group many times costs far more than one that refreshes the whole
- * tunnel.
+/* The most work one Membership Update may cause.  The packet length used
+ * to be the only bound, and a report that names one full group many times
+ * costs far more than one that refreshes the whole tunnel.
+ *
+ * Twice what refreshing every group the tunnel may hold costs, but never
+ * more than a report as large as this device's MTU can legitimately cost:
+ * a host splits its report to the MTU (RFC 3376 s4.2.16, RFC 3810
+ * s5.2.15), so one report names at most mtu / 8 groups, IGMPv3 records
+ * being the smallest, or mtu / 4 sources.  The second bound is what limits
+ * the work at high IFLA_AMT_MAX_GROUPS and IFLA_AMT_MAX_SOURCES; at the
+ * defaults the first is the smaller, unless the device's MTU is below 528.
+ * A gateway sizes its reports to its own MTU, not to this device's, so the
+ * second bound assumes at least an Ethernet link: it never covers fewer
+ * than min(max_groups, 187) groups.
  */
 static u64 amt_report_budget(const struct amt_dev *amt)
 {
-	return 2 * ((u64)AMT_REC_WALKS *
-		    ((u64)amt->max_groups * amt->hash_buckets +
-		     2 * amt->max_sources) +
-		    (u64)AMT_REC_LOOKUPS * amt->max_sources);
+	u64 mtu = max_t(u64, READ_ONCE(amt->dev->mtu), ETH_DATA_LEN);
+	u64 recs = max_t(u64, READ_ONCE(amt->dev->mtu) /
+			      sizeof(struct igmpv3_grec),
+			 min_t(u32, amt->max_groups,
+			       ETH_DATA_LEN / sizeof(struct igmpv3_grec)));
+	u64 srcs = min_t(u64, amt->max_sources, mtu / sizeof(__be32));
+
+	return min(2 * amt_report_cost(amt, amt->max_groups, amt->max_sources),
+		   amt_report_cost(amt, recs, srcs));
 }
 
 static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
@@ -3599,6 +3632,7 @@ static void amt_link_setup(struct net_device *dev)
 }
 
 static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
+	[IFLA_AMT_UNSPEC]	= { .strict_start_type = IFLA_AMT_MAX_GROUPS },
 	[IFLA_AMT_MODE]		= { .type = NLA_U32 },
 	[IFLA_AMT_RELAY_PORT]	= { .type = NLA_U16 },
 	[IFLA_AMT_GATEWAY_PORT]	= { .type = NLA_U16 },
@@ -3607,6 +3641,8 @@ static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
 	[IFLA_AMT_REMOTE_IP]	= { .len = sizeof_field(struct iphdr, daddr) },
 	[IFLA_AMT_DISCOVERY_IP]	= NLA_POLICY_EXACT_LEN(sizeof(__be32)),
 	[IFLA_AMT_MAX_TUNNELS]	= { .type = NLA_U32 },
+	[IFLA_AMT_MAX_GROUPS]	= NLA_POLICY_MAX(NLA_U32, AMT_MAX_GROUP_LIMIT),
+	[IFLA_AMT_MAX_SOURCES]	= NLA_POLICY_MAX(NLA_U32, AMT_MAX_SOURCE_LIMIT),
 };
 
 static int amt_validate(struct nlattr *tb[], struct nlattr *data[],
@@ -3673,8 +3709,10 @@ static int amt_newlink(struct net_device *dev,
 
 	spin_lock_init(&amt->lock);
 	seqcount_spinlock_init(&amt->key_seq, &amt->lock);
-	amt->max_groups = AMT_MAX_GROUP;
-	amt->max_sources = AMT_MAX_SOURCE;
+	amt->max_groups = nla_get_u32_default(data[IFLA_AMT_MAX_GROUPS], 0) ?:
+			  AMT_MAX_GROUP;
+	amt->max_sources = nla_get_u32_default(data[IFLA_AMT_MAX_SOURCES], 0) ?:
+			   AMT_MAX_SOURCE;
 	amt->hash_buckets = AMT_HSIZE;
 	amt->nr_tunnels = 0;
 	get_random_bytes(&amt->hash_seed, sizeof(amt->hash_seed));
@@ -3790,6 +3828,8 @@ static size_t amt_get_size(const struct net_device *dev)
 	       nla_total_size(sizeof(__u16)) + /* IFLA_AMT_GATEWAY_PORT */
 	       nla_total_size(sizeof(__u32)) + /* IFLA_AMT_LINK */
 	       nla_total_size(sizeof(__u32)) + /* IFLA_MAX_TUNNELS */
+	       nla_total_size(sizeof(__u32)) + /* IFLA_AMT_MAX_GROUPS */
+	       nla_total_size(sizeof(__u32)) + /* IFLA_AMT_MAX_SOURCES */
 	       nla_total_size(sizeof(__be32)) + /* IFLA_AMT_DISCOVERY_IP */
 	       nla_total_size(sizeof(__be32)) + /* IFLA_AMT_REMOTE_IP */
 	       nla_total_size(sizeof(__be32)); /* IFLA_AMT_LOCAL_IP */
@@ -3820,6 +3860,10 @@ static int amt_fill_info(struct sk_buff *skb, const struct net_device *dev)
 			goto nla_put_failure;
 	if (nla_put_u32(skb, IFLA_AMT_MAX_TUNNELS, amt->max_tunnels))
 		goto nla_put_failure;
+	if (nla_put_u32(skb, IFLA_AMT_MAX_GROUPS, amt->max_groups))
+		goto nla_put_failure;
+	if (nla_put_u32(skb, IFLA_AMT_MAX_SOURCES, amt->max_sources))
+		goto nla_put_failure;
 
 	rcu_read_unlock();
 	return 0;
diff --git a/include/net/amt.h b/include/net/amt.h
index f4ccc871c..f1a2293bf 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -392,6 +392,15 @@ struct amt_dev {
 #define AMT_GC_KICK		2048
 #define AMT_MAX_GROUP		32
 #define AMT_MAX_SOURCE		128
+/* Upper bounds for IFLA_AMT_MAX_GROUPS and IFLA_AMT_MAX_SOURCES. Gateways
+ * drive these allocations: at the bounds one tunnel holds about 2 MiB of
+ * group nodes (each a kmalloc-4k object with AMT_HSIZE bucket heads) and
+ * under 1 MiB of source nodes, and max_tunnels multiplies that.  The work
+ * one Membership Update may cause is bounded separately, by
+ * amt_report_budget().
+ */
+#define AMT_MAX_GROUP_LIMIT	512
+#define AMT_MAX_SOURCE_LIMIT	4096
 /* Per group record, an upper bound on the passes the mode handlers plus
  * amt_cleanup_srcs() make over a group's buckets and sources, and on the
  * hash lookups they make per record source.  The handlers need at most 5
diff --git a/include/uapi/linux/amt.h b/include/uapi/linux/amt.h
index 2dccff417..a106d7a07 100644
--- a/include/uapi/linux/amt.h
+++ b/include/uapi/linux/amt.h
@@ -54,6 +54,14 @@ enum {
 	IFLA_AMT_DISCOVERY_IP,
 	/* This attribute specify number of maximum tunnel. */
 	IFLA_AMT_MAX_TUNNELS,
+	/* Maximum number of group records one tunnel may hold.
+	 * Zero or absent means the default of 32.
+	 */
+	IFLA_AMT_MAX_GROUPS,
+	/* Maximum number of source records one tunnel may hold, counted
+	 * across all of its groups. Zero or absent means the default of 128.
+	 */
+	IFLA_AMT_MAX_SOURCES,
 	__IFLA_AMT_MAX,
 };
 
