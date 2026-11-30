Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032265;
	b=j3T+SQBpuDI3Wg/1FadfqmAW9OgzN3284nwqqrDWBT5gr4+5ubBjtIqNTtvngFCf32QZ
	 97JRphQnqrlzI/TZcyAsa598skZ0cZ/Mpz1qadH4DigZMFNacxOyI0ptiL+twtygzZOtR
	 gVkOguyLAdlw++M1isCtvqH1aE4GRGyfiual4dZzeXrwb2/N+bJORTbT6f06RQcbatdr1
	 w+W4XA1U+EX3zS8ry/pCKBa3ieMAarf1lKtLifUxfi22S9v4/ooVbYbLPnZQa8+KzuaEY
	 0Lzyn1cB56bk+5Q42B8qN892yjckz5yuw5/cKhcPFTrUUArvgeFrLsgicFZEFuMpy2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TOxDWdA5O1cOnQxd3M9/+J3EyDkUDCIaRm1MwXWoP4U=;
	b=Nl0cQRJN/nusAi8aDEqYSOC//7I5kOMnr1RwYZRiRnJxu0sQW/g1AtWTBYoelWPWnjGH
	 ++pVubwscA9FiQBsiIhqOtU5zgyFvf2ubvX+sZuyJh3uztxGZzroP7DCcs944ilQQ6DyG
	 JNDEsmnOEwBAJCXVIxdvDfZBeoKcvAym5h8pgb+oZ2hw1ngIf5vEQbwW/x6OIYEfRe0hR
	 FRSo4gkfyA+u3nc9QyvCOkoEr2ZxRzAgJw9RaisEJplwBlTnbdvgTD9MEjDrHXZ5ptGuB
	 9ptpXrkJVwBOKpVtLB909KywGfLemX5MR6+6wIrHW4SwqjbEMLyErrkPecvcKOs/eOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=gf5VXGMa;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86819606A6A9
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86819606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=gf5VXGMa
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-14394530ec6so5013180c88.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 01:51:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796032265; x=1796637065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TOxDWdA5O1cOnQxd3M9/+J3EyDkUDCIaRm1MwXWoP4U=;
        b=gf5VXGMajd3/7+507JCeiaHiA79C5UipBHCT7NSIGT2+c3z8SjKvbITSOvc27RaMMi
         K/vfNFYGvxJ5cEMNAeG/2yNd2ugYicrrCIY/Uk/N0yCHI8KE2xMsKNZuedwtlE/em6jD
         jIHpnj98rf9aIoPsWxnjtHO8/tP0TjKx/rtSjTeZCxAjbtMx4+amx+NhoZLwn7Wg8Jlo
         NPP/FZXzospJAQBRJXM2XN/9cvR7wTopBk73KcheLmm+z/mBzgdAHlNCNLVUr1VTXf2n
         WD3VDTcjIz7QLxkdu2u3h//oPJTnZL2Wz+ZavqvGDBPeztDeHeHe9AFsV9CsW8DD+jii
         1nwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032265; x=1796637065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TOxDWdA5O1cOnQxd3M9/+J3EyDkUDCIaRm1MwXWoP4U=;
        b=1cbvROoUgkgLNEYHIJJwXvDmbZ5GwvSYSGO/2HBLvHu4DdEuOCl/OLCqsqtguTzsrs
         zN/erTy0VlrTK89qLxX5/hqFP6ZhK4hKDLSrEqsiDxIYe+SeCVEx44RqlWR5uZ9NsFd3
         rfzbh1YGsn5l0vrQQqxvuDyMSlWUVzKaLco13J8Q0E6sT3JwzNbxorPhqzf1TcCZ0yAG
         SiEgnb0o3redpji0WBC9sGjCQB/aLAxtkIcG0W0GjYhy4YVM3Arngeh74XidKH6ZDYUz
         vo+N0CsVvDd2pUv3mhAuzY/0Dmjaiq3pPpQJ1dgacxwjJGNLcmnY909trN43CPdGDBbD
         wo1A==
X-Gm-Message-State: APuU4Z8XROm6I1YWLjYfYxTfKO+RnXouDZPypCQsbBGQXGlBEWWcsJBB
	VA6esft5eQgeSj6+s5IQOe5i1RPs9wBhiqNtoibpFKxOp0BsVyxY2pW670jxJe8AdGM=
X-Gm-Gg: AZFdTZc4XK45vEht6k/+HmApFAbPX1tUbqcUBygWma+E7LwveOaBOWSJnBSIc0C6vcL
	FDWoN4ylcJ7L3GLhGZOYQiWJnUFZd7L0OuPQhooW609iZMo+an/9xyjCgcH1ZLSMPMYfD1DtrHe
	F5TBBVOG6mQY6TctUoIiDawaVxDtOULpNhmjjK1gNIDYMpnHtZ++CvoDKgE8HSLPqfAvfpucNNG
	AgBmyJcWRfp5Td/e1P1dQGj7qPZMrF+PfVs9WYN4XmrqOlhbF3I0NzNpAQ4OLdC1mfQlOeoLW47
	klPu36ZxEIywRXVuTRwboGhwI96QDCAkY2cgwa6II3xS1eqt7jr3jqOeO1Gg8MQl6iyX/ew2jqi
	oXdFEMIWXA3DU9BGzt8t+62sbCeImv3hs1CZcrHFy21EyytE1eWF3l0VyawjufseHRP+Tqcxi0a
	em2wzvpCIa9uriXTA/TAaPVGN3NcOEEwqU/IgQxBOfyXXkNstd4I3D9iRJ6PGFn0zSYxak+5fbd
	f0n/Mk9VHuzBKZftTKvxOt5GD/dT+CWW71Oraf3tP/qKlUzc+LhKN8fsmPku+9cVv5qf+kBOP9a
	Cjy5nokXjoP2VmWpC59E4GeyD5ZnV7b5XAAcpt5VncP02H3UfXsIeGytCpxhYZ84+p7jh2/e3D1
	J1CCpmx/yiYqJVP2hxJN4kmJw2lEm
X-Received: by 2002:a05:701b:20ce:20b0:1b5:709f:d57a with SMTP id a92af1059eb24-1b5709fd6e6mr23965131c88.31.1796032264540;
        Mon, 30 Nov 2026 01:51:04 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm93595422c88.5.2026.11.30.01.51.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:51:03 -0800 (PST)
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
Subject: [PATCH net-next v5 2/3] amt: bound the source-state work of one Membership Update
Date: Mon, 30 Nov 2026 09:50:58 +0000
Message-ID: <20261130095059.1301582-3-omar@blockcast.net>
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

The relay applies every group record in a Membership Update under
tunnel->lock in softirq, and ip_mc_may_pull() is the only bound on how
many records it applies.  Each record walks its group's hash buckets and
sources several times, so a report that names the same full group in
many short records costs far more than one that refreshes the whole
tunnel.  At the current defaults a 1.5 KB Update of about 180 empty
records against one group already walks the group's 256 buckets some
nine hundred times.

Charge each record for the passes the mode handlers and
amt_cleanup_srcs() make over its group and for its per-source lookups,
and stop applying records once the total exceeds twice what refreshing
every group the tunnel may hold, with every source, would cost. A report
that refreshes the tunnel's whole state uses half the budget; one that
exceeds it is truncated, as a lost report would be, and the next
periodic report restores the state. A record for a group the tunnel has
no room for does no walk of the group and is charged only for the lookup
that found no group, at most max_groups chain entries. Records the relay
refuses therefore cannot use up the budget and truncate the same records
from every report, and a report of them cannot repeat that lookup
thousands of times uncharged.

Found by review (Sashiko, on the limits patch), not seen at runtime. A
gateway that completes the Request and Query exchange can send such an
Update, so the cost is reachable from the network.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 70 +++++++++++++++++++++++++++++++++++++++++++++++
 include/net/amt.h | 10 +++++++
 2 files changed, 80 insertions(+)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 79d68bcc7..125db76e0 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -2157,6 +2157,30 @@ static void amt_igmpv2_leave_handler(struct amt_dev *amt, struct sk_buff *skb,
 		amt_del_group(amt, gnode);
 }
 
+/* The source-state work one group record can cause: AMT_REC_WALKS passes
+ * over the group's buckets and sources, which add_srcs may grow by nsrcs,
+ * plus AMT_REC_LOOKUPS hash lookups per record source.
+ */
+static u64 amt_rec_cost(const struct amt_dev *amt, u32 nr_sources, u16 nsrcs)
+{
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
@@ -2167,8 +2191,10 @@ static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
 	union amt_addr group, host;
 	struct igmpv3_grec *grec;
 	__be32 saddr;
+	u64 budget = amt_report_budget(amt), work = 0;
 	u16 nsrcs;
 	u16 ngrec;
+	bool full;
 	int i;
 
 	saddr = ip_hdr(skb)->saddr;
@@ -2194,6 +2220,27 @@ static void amt_igmpv3_report_handler(struct amt_dev *amt, struct sk_buff *skb,
 		memset(&host, 0, sizeof(union amt_addr));
 		host.ip4 = saddr;
 		gnode = amt_lookup_group(tunnel, &group, &host, false);
+		/* A record for a group the tunnel has no room for does no
+		 * walk of the group, so it is charged only for the lookup
+		 * above, which visits at most max_groups entries of a
+		 * chain.  Charging it a walk would let a host joined to more
+		 * than max_groups groups lose the same tail records from
+		 * every report; charging it nothing would let one report of
+		 * such records, all naming one group, repeat that lookup
+		 * thousands of times.
+		 */
+		full = !gnode && tunnel->nr_groups >= amt->max_groups;
+		work += full ? amt->max_groups :
+			       amt_rec_cost(amt, gnode ? gnode->nr_sources : 0,
+					    nsrcs);
+		if (work > budget) {
+			netdev_dbg(amt->dev,
+				   "Membership Update over work budget, %u of %u records ignored\n",
+				   ngrec - i, ngrec);
+			break;
+		}
+		if (full)
+			continue;
 		if (!gnode) {
 			gnode = amt_add_group(amt, tunnel, &group, &host,
 					      false);
@@ -2335,8 +2382,10 @@ static void amt_mldv2_report_handler(struct amt_dev *amt, struct sk_buff *skb,
 	union amt_addr group, host;
 	struct mld2_grec *grec;
 	struct in6_addr saddr;
+	u64 budget = amt_report_budget(amt), work = 0;
 	u16 nsrcs;
 	u16 ngrec;
+	bool full;
 	int i;
 
 	saddr = ipv6_hdr(skb)->saddr;
@@ -2362,6 +2411,27 @@ static void amt_mldv2_report_handler(struct amt_dev *amt, struct sk_buff *skb,
 		memset(&host, 0, sizeof(union amt_addr));
 		host.ip6 = saddr;
 		gnode = amt_lookup_group(tunnel, &group, &host, true);
+		/* A record for a group the tunnel has no room for does no
+		 * walk of the group, so it is charged only for the lookup
+		 * above, which visits at most max_groups entries of a
+		 * chain.  Charging it a walk would let a host joined to more
+		 * than max_groups groups lose the same tail records from
+		 * every report; charging it nothing would let one report of
+		 * such records, all naming one group, repeat that lookup
+		 * thousands of times.
+		 */
+		full = !gnode && tunnel->nr_groups >= amt->max_groups;
+		work += full ? amt->max_groups :
+			       amt_rec_cost(amt, gnode ? gnode->nr_sources : 0,
+					    nsrcs);
+		if (work > budget) {
+			netdev_dbg(amt->dev,
+				   "Membership Update over work budget, %u of %u records ignored\n",
+				   ngrec - i, ngrec);
+			break;
+		}
+		if (full)
+			continue;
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
 
