Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894256;
	b=RDlwMYnAm0cmhaH9SN/PbyK9HuxeZTDYEcogYDNNxBAyk4qOn+P3N0VsafK7L7Ex+WqW
	 RFamOaKv2SCEgGG+1/sNLtJ9b2o+aWMiz77dSqNndi7vD+HNzKSAe54GwZ2BUfMPCxulV
	 6yN9sGh3Msw3m7QOSVpCQ93P1LV/xYPXR6sd0Sx/foNmLjD9pETC4TS7hjJYSFePTxtlZ
	 RAtZzxgubJh10+eq609hF41wQRdeTKIc3ua7HnFSkiuH0BBjQceiCxYtXqdZ/XzP6W9TX
	 BS7PYCIXtBNdOZUtE2nI9Me8K+6D0CRu2zIbLvk07qLrfKk7f1eTxbXDcQcH7NHE9yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iXis4fxEItnSH/lyL6SNUDz2Gol1016V2ZVpgBOXcEw=;
	b=tjXSwJrSHGjmypB3Tt0WhoeOeWHjy27wzxwAEfGE+ZCHY0dmYVT1Q1NARSRoPrp1YEup
	 Zw4u1vIqTkE74igRm5kxkROTWyAYyVFp/8JRdHI+o2u8BLf9RoYyUi21b73kijlrS/SM4
	 Vc2JcrevYXOqCyjobJvgUioFBm/MKn4jBo2QXngGNFgYxlmSqAurx4HRwDZ7QM7ESrT/0
	 Ndzd5BcAg35xnassn+7U6n947OE2UDZ4l27+T5AxooDJcXoNe89+MaRI4M7dWfsYPpy0K
	 7dy3ZJEiAiZ+HA1f5v/uMHVp8DPpxFtP3zxaEbwYcCPXPUiZJfI2tj7TGqrwdUb6eEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=p5Hnku+s;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FA6606A335
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88FA6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=p5Hnku+s
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so3770996eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796894256; x=1797499056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iXis4fxEItnSH/lyL6SNUDz2Gol1016V2ZVpgBOXcEw=;
        b=p5Hnku+sXc8g0EErZyr2X3avUm/GJsRRklGgvJlaFBUDEF/7GdHj7JlrcRwtitk0oq
         7I1tX/rNQTF9BrdUe1d/dewrRXn+t1FXF6GZhbA8VQpSb5sna/Z5SH+qdzxFiGzpY09i
         LE9rm7ZjZH2PNy7ItsUwtUUNIMGAhRMOfe4tbapxb2EC2iWXlIkVyvPvI7u7zr98hbq2
         CyPo4PeMGEZTRwXmOYMlg0i9oAvUwFE+l/I0Sjva34aSJ/mOnVp0idpiBjDh280weXbZ
         c4rzURLxZjUe4JqBb0X7icOS8aYgLoU+CfhdqJmSeaKAmqjHN4sHLZ8CUorKm8gUEOJb
         br8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894256; x=1797499056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iXis4fxEItnSH/lyL6SNUDz2Gol1016V2ZVpgBOXcEw=;
        b=uSQcGYnPmEcuJI2npAlUGXwMfWnAVToAIU6nSgsgUtN2Wkh4WucEPjs28svcBp/oF2
         hbiLn9GoeQTcB4YGaQvb3zr8+ARANxysdfjNHSf1m4tjZGsSWbD7PRPMkEiZyMb/65cj
         PQ8yGX2M5YK4i0o/iSSMEVuzuCvyx7+1WLamo/4ZFEDN9U8hqZJdSPnMHm8DK6YlFVp9
         A+n0Ctok2mfA7rpVgT1Q+d8kUe5ScIuUWUfXNYhQdiNAo6uy3GQ1RBer8oIpbZBqwlp/
         XugNY/VmGiZsIYIHKsYFoaGuF6FW707Y+4ioDRtbs2Njnj8+2jFs9V4R3knHmmBxequX
         QTPg==
X-Gm-Message-State: AB4q+uFkuSEzHX+upWboLCnHMImOH9CcTW2XuHcfkt0lhVwYlwEiQlg5
	tkawHEF3TvT9dkGn3e1TalUVAqzCeVt2qJg2+Npw6IQaL7VIFo6Tkb7sq1s2CjsQ7ro=
X-Gm-Gg: AZFdTZcgA6NWsiKl6lCgdtVMoLBAJdqvO86/Sfsq53nSgWCi4Q90dwM8wmTx8Gp5/mb
	Xj55RgoR8LAu0ZTkUWCEnGXZrfO3yATVEPLlKm1A+avSJu26bPujn5w2q01H9GqM88KJgym5u5q
	7cR9o1biV0PICwc0sYKh182JFVWrMmEZ2cyepdDVmg7BwwumuCDvDCoPZktTHsc68kEOGD3jrwZ
	ZvzUQDah926M9+LtaR4xDjDZ1pthkqo8WK1vCwJ6ZlOMGN9pIs9jvvCuV0kzl4MTP3wra6MWEdx
	Dorlhfccmn57ouo2z0SXP+PdZgL06BHQhNQ3OQafW3OKij1PdrvOE87yxmYJZ+QwtT+faIELpDM
	BY7JW3CrBScjrMuXGJKo7/xvKVsiE/wH29Y1GZmuYK6m0UJSXbnHn+hAR2P+lvFvWZNzX2ZhMqd
	62qdl2y4+BfwkhsUClWrGZw1+nifoVtr0je2UvbNxYZYA2FvCyAdF4TTk4LV+mUFpReAEYxjWXY
	1k6UCRZrfBwmT6RfL6bsiF1dMvdcTgF4GCeLucgBKvm2g1PlNWtouEzYgrCQ/OLk2BAu+EtdHFk
	3hKqv8hZ2C/eZdCO+PdXhRd7Wmg90ZQIwoMa6KPQwW0nwcRAy/gUb97tUlDLJ5ga0QDyOg8MPUl
	SgsRAAmQUpvLYHQpdThEFEC+zMZAi
X-Received: by 2002:a05:7301:1b:b0:35d:4185:5395 with SMTP id 5a478bee46e88-389bc52324cmr5348653eec.16.1796894255482;
        Thu, 10 Dec 2026 01:17:35 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm15643309eec.24.2026.12.10.01.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:17:34 -0800 (PST)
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
Subject: [PATCH net-next v6 1/3] amt: make the A-B source walk linear
Date: Thu, 10 Dec 2026 09:17:30 +0000
Message-ID: <20261210091732.4091243-2-omar@blockcast.net>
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

amt_lookup_act_srcs() computes A-B, the sources of a group that a
received record does not name, by comparing every source in the group
with every source in the record. That runs under tunnel->lock in
softirq and only the packet length bounds the record, so one Membership
Update can already cost |A| * |B| address compares at the 128-source
default.

Mark the group's sources that the record names with one hash lookup per
record source, then act on the unmarked ones in one pass over the group,
clearing the marks as it goes. The cost becomes O(|A| + |B|) and the
result is unchanged: a marked source is skipped whatever its filter
state, as the pairwise compare skipped it.

Found by review (Sashiko, on the limits patch); not seen at runtime.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 43 ++++++++++++++++++++++---------------------
 include/net/amt.h |  2 ++
 2 files changed, 24 insertions(+), 21 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index b145ed3ca..79d68bcc7 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -1649,7 +1649,7 @@ static void amt_lookup_act_srcs(struct amt_tunnel_list *tunnel,
 	union amt_addr src = {0,};
 	struct hlist_node *t;
 	u16 nsrcs;
-	int i, j;
+	int i;
 
 	if (!v6) {
 		igmp_grec = grec;
@@ -1705,28 +1705,29 @@ static void amt_lookup_act_srcs(struct amt_tunnel_list *tunnel,
 		}
 		break;
 	case AMT_OPS_SUB:
-		/* A-B */
-		for (i = 0; i < amt->hash_buckets; i++) {
-			hlist_for_each_entry_safe(snode, t, &gnode->sources[i],
-						  node) {
-				if (!amt_status_filter(snode, filter))
-					continue;
-				for (j = 0; j < nsrcs; j++) {
-					if (!v6)
-						src.ip4 = igmp_grec->grec_src[j];
+		/* A-B: mark every source of A that B names, then act on the
+		 * unmarked ones in a single pass over the group, clearing the
+		 * marks as we go.  This is O(|A| + |B|) rather than |A| * |B|.
+		 */
+		for (i = 0; i < nsrcs; i++) {
+			if (!v6)
+				src.ip4 = igmp_grec->grec_src[i];
 #if IS_ENABLED(CONFIG_IPV6)
-					else
-						memcpy(&src.ip6,
-						       &mld_grec->grec_src[j],
-						       sizeof(struct in6_addr));
+			else
+				memcpy(&src.ip6, &mld_grec->grec_src[i],
+				       sizeof(struct in6_addr));
 #endif
-					if (amt_addr_equal(&snode->source_addr,
-							   &src))
-						goto out_sub;
-				}
-				amt_act_src(tunnel, gnode, snode, act);
-				continue;
-out_sub:;
+			snode = amt_lookup_src(tunnel, gnode, AMT_FILTER_ALL,
+					       &src);
+			if (snode)
+				snode->sub_mark = true;
+		}
+		for (i = 0; i < amt->hash_buckets; i++) {
+			hlist_for_each_entry(snode, &gnode->sources[i], node) {
+				if (snode->sub_mark)
+					snode->sub_mark = false;
+				else if (amt_status_filter(snode, filter))
+					amt_act_src(tunnel, gnode, snode, act);
 			}
 		}
 		break;
diff --git a/include/net/amt.h b/include/net/amt.h
index 9ba097127..f36efcdd9 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -287,6 +287,8 @@ struct amt_source_node {
 	struct delayed_work     source_timer;
 	union amt_addr		source_addr;
 	enum amt_source_status	status;
+	/* Scratch mark for the A-B source walk, under tunnel_list->lock. */
+	bool			sub_mark;
 #define AMT_SOURCE_OLD	0
 #define AMT_SOURCE_NEW	1
 	u8			flags;
