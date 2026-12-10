Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894258;
	b=Skz5+IoVaAOwbThgzMxZ1aEssC6HR5g8BiXVQAL/YkIHADde82Vc6DCiQP8vKVSqGqMZ
	 5VnU3lrDPyZu6vaPV03A5Q4rkjpHq4BWPsD7+aTG5PPN6dWYFmoBcFGSCf9XdwFA0UWMY
	 lWtNjfukpPWroHXCmgGl/igQMsiJomBQnLYkJ2bjG65zrHU4KoblbImGPjfJzKecSAxGc
	 BoWBAS1qz104OWrmF3p6ag1FHCF6/D+hqydqP1jebVDyEKjDQ9cH0VRKOTZC0MRNfOjBC
	 ErhFa7NDKYRHxymn2B+NdWh4gCH+NFOZOslwDCkuZsAY2kmWKRmJZAK6j2eNsKyUJAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N/ILURvT2rt1obhxxtuDTk4GbhAxNK43QJ1PKpw+DPU=;
	b=aDp+tVeRTuyVXfMmmpKyalqNICTZZuUYMoQcruI5N632OulSRZN4kJVIO0b851MBYkYN
	 U+FI2/z03ttrRbg5l2szF8sJc108Yf5hWKcUDggXUpQEjqkujoYJOnzpLV+bpDC2h+1UB
	 vdG2Ua54DDKasmQuY231nALBpKKFBfnL2oWeA8S6IUYKYMTcX5yWFyHcf9UZbdn3qrbNa
	 d87wVn0HlYl13xPA7iKAJYd8wMgPS71oIGbGj7k9Bsc1BdGWwyRn7DPXxf4nA2HG791ZS
	 qlz8a7FPZrE8IEVygq4x9WHvcfQQZ3R5evnH1NLJ85E3KtyWUhXSx4JntXYmqXX5jZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=j4hnFwbs;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42A2606A33B
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B42A2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=j4hnFwbs
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3866a784546so2762068eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796894257; x=1797499057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/ILURvT2rt1obhxxtuDTk4GbhAxNK43QJ1PKpw+DPU=;
        b=j4hnFwbsOV3zdyD0CMtf6+Od2WtRWjyFVeT05P9jA+i3nnqCvm9XVYltY/p5//WcjN
         39ZHGTsR4azwwooH4tLvQoAqM2b8yvbUqEhj9+o+ZjbaSlx6FKjWx6x8ZXWtOwGcMpiL
         v3Zlm06Z2JTiB2PtxiJ6ZjdtoZWa0zmSmDtEOwKHdUtdTujtrdA8d5dnqjjycst56/9c
         W8Qpx6wFyaYdDIBWdVFA/09qeo9xhZuJTdoAFRVrsJi3aqv4jyin2Wb++4JyeLdH4K0J
         sOKs0FuywufM/OCdVaiI3umqdxpScvo252FA8sd9yKwB6K0QMoxVqygBZn4bXo7cSZLU
         SLjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894257; x=1797499057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/ILURvT2rt1obhxxtuDTk4GbhAxNK43QJ1PKpw+DPU=;
        b=uGSYq+9e3Q5+tiI3MKKUAl66LbYBnJICYdXdDQzPY228XLiM4ldavJ+/EVgbt1td/I
         dIIEQSEihNmJn9/p65pKeRlH4k5YQDNCX37WHS4hNOeMsXuhZq1gaqC3mOQ5oTy1LKFC
         H27qp64Z2lxbgnhs+r+SinjXabd/heVfqX9horeXbI93eRDSvBUkQAakx+ZmBJF36Iu0
         RwEh36fmnTzrppCEQvcGkGcIG8+tUAZD8uh/6tiFqhFO8xsp7t27a7UED8wfPKWrwHD5
         ED2+einomS6qXo4DIDDQ94jokMKJyIadOd5pERcpi2JsKBx8lIA+24GDJHQudIvYUQVE
         6jzQ==
X-Gm-Message-State: AB4q+uF5ZKe6BzOw/bwhqN/q8Zg6ZIya9wry6Jcw6XRolqOCLxNAVsiR
	O2OGEqusRr48i1+2ZoeAO69jiLdMEjLwME3BDlM6AcJxH7+Jg6L+ynEYh3RB4o0w/MQ=
X-Gm-Gg: AZFdTZcJqO3h/W/XSzugc5nT0+hxZcOyCASPFD/nXRCP0EI0hB3xTQazewSLtPodsnR
	cUfVvWJZ2B4A+BotAVnGu/KPxgF4leh4ItayJT4nlW1SJFcYehuD5wK4UyBRdKc61FxjKXl6GOL
	2qCE3oCRykicvsdQlBES57Y2S0IBxub1uYSN4OMXcehirJAZ11R6t0nXDLmryPa63/LsRRIdW54
	x8b087NGpzHW4zTwrEM2aNOkrkRS5CzZKEfBIOayLzIy2ygK8NJ/4MNJc1Gq8cxBaS1G8+z1vB/
	5RbHGl8ibM9t7o6iPJHDByfoCAm/y1wJVE3UmFtCqWMqMttoSXxgE0JMEC+2topRmcnMLsLmOqu
	AK5s6RjI0BXHZMTE+/FVyowUCgX8ME+F+gTEbi8CXibmUfrRbaYQiJ4O40wyndafWt1QYAaK0SY
	XvRPQ9Yc7uGbyDa6rJjClyouzvUbWGyhLT5PeCpLRK/xrTp9QS/A5FBS+3zusNlyFLpwxlCxR26
	H3pajpnVFkqbQgsu75z3E/oU8PL9w8tRD7Ypo7rYqhGzrWxVb3T1Rvn9b9TWpufzB5AbS37oDrg
	+wfqKV8dsaZXKa9l76OVTm03nH180P1+9zlYJBwbF4V5krhOFVHWap8TdhBbSNgeVNHy+YwYavm
	d7deBO2ja0AAuunA3ITjtio7e65s=
X-Received: by 2002:a05:7301:da83:b0:387:44ca:2d6 with SMTP id 5a478bee46e88-389bc32ff2fmr4204310eec.8.1796894256867;
        Thu, 10 Dec 2026 01:17:36 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm15643309eec.24.2026.12.10.01.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:17:36 -0800 (PST)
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
Subject: [PATCH net-next v6 2/3] amt: bound the source-state work of one Membership Update
Date: Thu, 10 Dec 2026 09:17:31 +0000
Message-ID: <20261210091732.4091243-3-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210091732.4091243-1-omar@blockcast.net>
References: <20261210091732.4091243-1-omar@blockcast.net>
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

The relay applies every group record of a Membership Update under
tunnel->lock in softirq, and ip_mc_may_pull() is the only bound on how
many. A record walks its group's buckets and sources several times, so a
report naming one full group in many short records costs far more than
one refreshing the whole tunnel: at the defaults an Update of about 180
empty records against one group, 1.5 KB, walks its 256 buckets some nine
hundred times.

Charge each record for the passes the mode handlers and
amt_cleanup_srcs() make over its group and for its per-source lookups,
and stop applying records once the total exceeds twice what refreshing
every group the tunnel may hold, with every source, costs. A report that
refreshes the whole tunnel uses half of that; a larger one is truncated,
as a lost report would be, and the next periodic report restores the
state. A record for a group the tunnel has no room for walks nothing and
is charged only for the lookup that found no group, max_groups chain
entries: a refused record costs max_groups and cannot repeat that lookup
uncharged.

Found by review (Sashiko), not seen at runtime; a gateway that completes
the Request and Query exchange can send such an Update.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 49 +++++++++++++++++++++++++++++++++++++++++++++++
 include/net/amt.h | 10 ++++++++++
 2 files changed, 59 insertions(+)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 79d68bcc7..f24964831 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -2157,11 +2157,45 @@ static void amt_igmpv2_leave_handler(struct amt_dev *amt, struct sk_buff *skb,
 		amt_del_group(amt, gnode);
 }
 
+/* The work one group record can cause: AMT_REC_WALKS passes over the
+ * group's buckets and sources, which add_srcs may grow by nsrcs, plus
+ * AMT_REC_LOOKUPS lookups per record source.  A record for a group the
+ * tunnel has no room for is refused by amt_add_group(), walks nothing and
+ * is charged only for the failed lookup, at most max_groups chain entries.
+ */
+static u64 amt_rec_cost(const struct amt_dev *amt,
+			const struct amt_tunnel_list *tunnel,
+			const struct amt_group_node *gnode, u16 nsrcs)
+{
+	u32 nr_sources = gnode ? gnode->nr_sources : 0;
+
+	if (!gnode && tunnel->nr_groups >= amt->max_groups)
+		return amt->max_groups;
+
+	return (u64)AMT_REC_WALKS * (amt->hash_buckets + nr_sources + nsrcs) +
+	       (u64)AMT_REC_LOOKUPS * nsrcs;
+}
+
+/* The most work one Membership Update may cause: twice what refreshing
+ * every group the tunnel may hold, with every source, costs.  The packet
+ * length used to be the only bound, and a report that names one full
+ * group many times costs far more than one that refreshes the whole
+ * tunnel.
+ */
+static u64 amt_report_budget(const struct amt_dev *amt)
+{
+	return 2 * ((u64)AMT_REC_WALKS *
+		    ((u64)amt->max_groups * amt->hash_buckets +
+		     2 * amt->max_sources) +
+		    (u64)AMT_REC_LOOKUPS * amt->max_sources);
+}
+
 static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
 				      struct amt_tunnel_list *tunnel)
 {
 	struct igmpv3_report *ihrv3 = igmpv3_report_hdr(skb);
 	int len = skb_transport_offset(skb) + sizeof(*ihrv3);
+	u64 budget = amt_report_budget(amt), work = 0;
 	void *zero_grec = (void *)&igmpv3_zero_grec;
 	struct amt_group_node *gnode;
 	union amt_addr group, host;
@@ -2194,6 +2228,13 @@ static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
 		memset(&host, 0, sizeof(union amt_addr));
 		host.ip4 = saddr;
 		gnode = amt_lookup_group(tunnel, &group, &host, false);
+		work += amt_rec_cost(amt, tunnel, gnode, nsrcs);
+		if (work > budget) {
+			netdev_dbg(amt->dev,
+				   "Membership Update over work budget, %u of %u records ignored\n",
+				   ngrec - i, ngrec);
+			break;
+		}
 		if (!gnode) {
 			gnode = amt_add_group(amt, tunnel, &group, &host,
 					      false);
@@ -2330,6 +2371,7 @@ static void amt_mldv2_report_handler(struct amt_dev *amt, struct sk_buff *skb,
 {
 	struct mld2_report *mld2r = (struct mld2_report *)icmp6_hdr(skb);
 	int len = skb_transport_offset(skb) + sizeof(*mld2r);
+	u64 budget = amt_report_budget(amt), work = 0;
 	void *zero_grec = (void *)&mldv2_zero_grec;
 	struct amt_group_node *gnode;
 	union amt_addr group, host;
@@ -2362,6 +2404,13 @@ static void amt_mldv2_report_handler(struct amt_dev *amt, struct sk_buff *skb,
 		memset(&host, 0, sizeof(union amt_addr));
 		host.ip6 = saddr;
 		gnode = amt_lookup_group(tunnel, &group, &host, true);
+		work += amt_rec_cost(amt, tunnel, gnode, nsrcs);
+		if (work > budget) {
+			netdev_dbg(amt->dev,
+				   "Membership Update over work budget, %u of %u records ignored\n",
+				   ngrec - i, ngrec);
+			break;
+		}
 		if (!gnode) {
 			gnode = amt_add_group(amt, tunnel, &group, &host,
 					      ETH_P_IPV6);
diff --git a/include/net/amt.h b/include/net/amt.h
index f36efcdd9..f4ccc871c 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -392,6 +392,16 @@ struct amt_dev {
 #define AMT_GC_KICK		2048
 #define AMT_MAX_GROUP		32
 #define AMT_MAX_SOURCE		128
+/* Per group record, an upper bound on the passes the mode handlers plus
+ * amt_cleanup_srcs() make over a group's buckets and sources, and on the
+ * hash lookups they make per record source.  The handlers need at most 5
+ * passes and 6 lookups (EXCLUDE TO_IN and EXCLUDE BLOCK), and amt_add_srcs(),
+ * which runs before every handler, adds one more lookup; the bound is
+ * rounded up so a later pass does not silently exceed it.  See
+ * amt_rec_cost().
+ */
+#define AMT_REC_WALKS		7
+#define AMT_REC_LOOKUPS		8
 #define AMT_HSIZE_SHIFT		8
 #define AMT_HSIZE		(1 << AMT_HSIZE_SHIFT)
 
