Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429041;
	b=LD+rPxBxnuKLtyUamXZkuFJBVKMyPANDeIuLNfD9QTwG34Vxb98R7wiGghU7dxdUQotF
	 nV9tg+AjLCW1qkeotUXN9ZwcROKeZ5++e+0MwT1jTyjmqWICQaaAGSVkkBO0LdIIvAsOA
	 bBz+Ez6ZwzW1EsFBrgl17rYdm7ghfM9EmQStLPrlZ0jr+Lu9sV2ym0yCfTWQo6CCe/ayW
	 /O4/eHFrx4cax9OUjD17hQWy1wpDaPNhTLkb+SLb4RkzmLxyw8Xubvxlg5+SCWTfkwN28
	 Mk9SAvmtX5dO/Gq4zZBJi1v6jGNGFRggL1HgXpO2WgjIBvwo2xNIAUESb4pkm9oLU9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F8IWJnx+75LeMi6Lms2GwUQZ3yijRa65xeSQTD18z9M=;
	b=FzbL8PH4tX4BxE/voyOfb0nxYrWSTxUYGL8C4UGuGvlFqsvsndnHM11wldE6pzCNTz2I
	 s/vE/RfZ94GZswGGiB6lvaLjr27djADS2+fDu0lX3XBq9Tonnlj6nZSfoukV6C6a/rOyN
	 gbcNPgmAKvdvMRDQVlAZSjyGb3aKBOpsfRlR9alKL/Qsdewh/e0g9stFViQQPNeSnF/Z1
	 fD1Q2L6Hta0SPy9mqkynTuBV3suDCOe7kb5G6CwwVq5dBb+qMC4RE6Jgrv/VJPiRkXvZ5
	 O+y3705L4DcXTRs0dkqp20H9OrN5X8bw0ur8dkJZvhgZlGvX7JoSXFpsDvzx6zYC2YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orYJWyfF;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B41E606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B41E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orYJWyfF
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so443365eec.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429041; x=1798033841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F8IWJnx+75LeMi6Lms2GwUQZ3yijRa65xeSQTD18z9M=;
        b=orYJWyfFT/XxhDXB84Y2CNAGF2eDNZaKMJsiE5bEg5V9K9Ru7uIdrrhE4zyQtJIob0
         gKH3xOYDN9fE7oVTf8KCUqeZrcqWkLQ21eU1VztUJ/tBX8yqYA6rA6zOuj0pPGJpgRUs
         1tIeBI6AIQmYtMCXKsDgH3iy4Ie68z3xTSrMnSPeWBssrKhuK+PPe11h+8/DZPJj+2Z9
         apQXAP4QOGSKZDq9yHRW61rmllF6gUaT+wf+rNRkTwQJLGZdJ3MbtdXY1jPl6NLhfBRq
         PJGejnKgi3fHR9zdX7sDJClWSwCtE0hPN0jsUHQ93+9i34tbUrfJ3lR+X06c99auOQ2X
         mqgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429041; x=1798033841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F8IWJnx+75LeMi6Lms2GwUQZ3yijRa65xeSQTD18z9M=;
        b=nX24LBsa+bNlGnyXFDcIRt1LTL1CKZ2CM3Cp2VU5/UneZ6Ct+hGlLMVJZlJWEemU2r
         FFz7NWjJ7accpruWNe9RnS8lv7BmdUP6XOJw0Uj0uCI3tbfFT2ccH9D/aD6J3vPJhKeQ
         E0WID9Rd8jnow0/GkXcTF1LNjO9pYpIpRsFstX9ta5ASNgjJjVVOXMsHQi6owuCYKr9J
         uYmRiB79J9LmD+nEUI420VQYWk9CgZKDSFg640A9prmPj5+6b4CbDWuhJ0csecYBoAs1
         dsrofYMZXb/BdJcI5ZusUCHwvligubfcsyK9KdkOsm0VTHwGbXkrZ55e1LITJoDOr3lC
         q77w==
X-Gm-Message-State: AB4q+uHvpki6jNED7RnjDhCa2a0ROcZRTp8YklRsZM8pEA8oTnUwYio4
	OXG/l42uY2JA8F57a+opMW/ViR1krHA0faIJucFrHxyc5RxQmiijbk+IbigDaUGcasc=
X-Gm-Gg: AZFdTZeUdKChhHg8VmnUo2LGKtqpq7lnGQO26FyF0MbDwLt/lHOJ/dv5bIU2EGqUMm3
	dP7d6nhl8D8PLscnBTcPWuHVvcLv3gxKPSi0vywxDrbUVlh3P6IiL99Uti0tu4MDi9MLfFMYH+h
	pP0CpmyvZQdRMv3pJ35moJF5uhNltz6Ayw+Q6wWSRhWIs2DpLMXlvoy8B1qEZgRPPfCWKhjzNJr
	4PR3qpEybr8K1XaY4zODgJXJVVbgEZLH6DATdt0OWKF1JKY123noRs6GR8SONHnK+E4U+41MmiU
	DdFVJ/E+rCLW4EvypkcIvFqbtpkvOMOuU0gZbnsD9+rcm/frxiYwfg4QyUvwxM3qviUED00U6SS
	tr3SUTPGLk/zemcAgfR8p5cOM7EYSURkIfZYqLbcFoRgbXWq1D0qzIxNB21cs/jSQT/tkQGHpmL
	wKF3kWc/1xoty5tIfiZDud7p/xHhFEQjnSautpgbmwYfEP53ZuP2mG8o4lwDEz5Id6hGc486586
	GWl4tkm2giUpK46yfbPX2o4YGO0H0WD10bK6IG5fOEehfgXxBh5VqlQoi0kTOAWntPh+pgtEm4O
	hO6iBxbc6Vj3lffKbXCcLRG0pplbZzend/4Qi7lL6yl7tLI2YJLx5g==
X-Received: by 2002:a05:7300:b50d:b0:376:b957:bfb with SMTP id 5a478bee46e88-38a542d910dmr3890751eec.17.1797429040615;
        Wed, 16 Dec 2026 05:50:40 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm11785499eec.24.2026.12.16.05.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:40 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	ipsec@lists.linux.dev
Subject: [PATCH net v3 4/5] ipv6: route: protect neighbour lookup device access
Date: Wed, 16 Dec 2026 21:50:16 +0800
Message-ID: <20261216135017.742-5-n0ps1edzz@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261216135017.742-1-n0ps1edzz@gmail.com>
References: <20261216135017.742-1-n0ps1edzz@gmail.com>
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

ip6_dst_neigh_lookup() passes dst->dev into the neighbour lookup without
an RCU read-side critical section.  Route teardown can replace that
pointer and release the old device concurrently.  Keep the lookup inside
RCU and use dst_dev_rcu().

OpenAI Codex analyzed the public v2 feedback and helped prepare this v3
revision.  The author directed that their DCO sign-off be added.

The five-patch series builds in a W=1 kernel.  A targeted QEMU test passed
100 iterations of IPv4, IPv6, XFRM, and device-unregister churn paths.

Fixes: f12d2907992d ("ipv6: Batch rt6_uncached_list_flush_dev() in netdev_run_todo().")
Link: https://lore-kernel.gnuweeb.org/netdev/cover.1795754281.git.n0ps1edzz@gmail.com/
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/ipv6/route.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 8e1d155..6bbb647 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -249,9 +249,14 @@ static struct neighbour *ip6_dst_neigh_lookup(const struct dst_entry *dst,
 					      const void *daddr)
 {
 	const struct rt6_info *rt = dst_rt6_info(dst);
+	struct neighbour *n;
+
+	rcu_read_lock();
+	n = __ip6_dst_neigh_lookup(rt6_nexthop(rt, &in6addr_any),
+				   dst_dev_rcu(dst), skb, daddr);
+	rcu_read_unlock();
 
-	return __ip6_dst_neigh_lookup(rt6_nexthop(rt, &in6addr_any),
-				      dst_dev(dst), skb, daddr);
+	return n;
 }
 
 static void ip6_confirm_neigh(const struct dst_entry *dst, const void *daddr)
-- 
2.56.1.windows.1

