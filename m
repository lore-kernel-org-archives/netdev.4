Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890288;
	b=kAbRGyaiBrDQP3c9yyYwDn3JsPVAlBOxTw/epZwm5qLxaLhqCYjbbVVxeAOv6bHnkCCw
	 npR0bwW8ZYCboYBy2bDcjUDsQU8rWF9r/8ZdMRS51hTzDPa/a6Ks2BUHnWrM6M4U4kxyR
	 HGwPjUcpHSWutnfLvec+7lWY7lAlq7NM6BWEgRnmHAzlnO0hKKVdkEbSySIJUOCUr2Fv3
	 vjZDNcBd5yi7jWYbNCfeijai5HtVYeYt8Rayb828zPIX1/2SGFnHJjPKiPw4Z7m6UOyW3
	 irVD+iohNxVh59zkTm9ouxHfpsMED5uPDRUlQ9OoBUOPygErOxs250EZhWVY8xfvA3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hjiAOLb7/ar3SQw/1xGpaP2LibkPFBN2bzllJmpTms=;
	b=oQt+FoGSt8VRoHoDc39Oc3DElZ9JKK2rPWRCZuSfKe2Z6zOJhunVYosWq8CQvuD5lghw
	 VE8BBkb7CA5ydaelJfuQxLLPdBHKCtyaH1NvJV3u7xqev50wKvFE9PkOUFQ0HnPrfzqtn
	 v4qe+96Akw+/VQf3J7F+5mJvFdaOewpm5b1bq2Qne9WKOWZk3+bB3SlvMil7EVpL6LSQs
	 +IG8UTbCGpIBEC8G/6QCR+CNItmRQ6SR5Ds7gLIjOLAX7A/tLviGxEPzZQpefEsm3mV1x
	 EbyuCq1rSHRCupOgs4VrQ57NsZJHmqgSK7R1mhmVvkhA3P93pDHM0ykdpPVb5ci9+ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=hlN9uv6m;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B04606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=hlN9uv6m
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99bf7b97f12so419168241.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796890287; x=1797495087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hjiAOLb7/ar3SQw/1xGpaP2LibkPFBN2bzllJmpTms=;
        b=hlN9uv6mogs32eS8oX0N/jsNRUMQl0i1UUWnlXqOreMKyl0MSXr6QaZKugq6Hm0syL
         vG2+shzovo8suK88gEQLXYXLsEspGazuMEjyp1Td6Lq9g6VEA83qJvfzTGA21L1Jn3YQ
         Ctq6ej5QrvVNct+k1t4GvoUCA4B4OnghP5+kI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890287; x=1797495087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5hjiAOLb7/ar3SQw/1xGpaP2LibkPFBN2bzllJmpTms=;
        b=tSvguBXtJMeKNpg5n/IMbCR/g4gJqaxk3a1ypQjie/wMkLIpP2nB17QfWJiVo15BLD
         BMmy5VLQ3GeUf6kC6aqJfqGE1Vw8JBU/5cZFR25gAh6RkQJm0Clc7n+SA5qWXQ8HzWD5
         gDEb8opZBG1KuEW0XNjm0kR7AWvTvRPZnSLijzJhEuu49dIu9BwrPSj/rhM1nzp9SIqI
         VlTR1fAcY0XBBoCgtA1B5a28QLjTitG0j67TVI+0oe3UGfuiJOLYYRnQnMyBPkWn5hqu
         4kxhG2FQDCe5MexsxwehP/YmiRTArBiRbyc7fB6bPjKHoflShEpqTR5/1Wh7lR1T7zHc
         4QuQ==
X-Gm-Message-State: AB4q+uEaAtFBjW1f4JaOv6NOWwT5aDXdAe8yVEkab9iUkjgO61+taSOh
	wttjJOkJ5yVo0WMCrJBA44flXaMEaduzejerHuM7lXLli3gAxPryatr4hIwlh6BsLfaLFZYFdQ6
	7eSMH3w==
X-Gm-Gg: AZFdTZd8qTCHE5ZLK1vDk5X4IQ6KB4RbfEBoGoU++EZsKgyk06aG6wTJT6DUS4CZP+G
	C2WiDXJ1Pir+iatFI9pQnhhZ/c7I+WwPey6z+1dQohD9GSJgB/ZmhdxQoaCO6/QOSXyZ7UZWhev
	c5ws1jjFolWqGyPq8Nd0AuEKmfo5F/sB5keZxoKpMmHefYeG3FCTF/INyPaOF8O4LcJ/61UpfDB
	vkLHgn/eOvhTsNEdHJFibhjR7CkJrAtBXw5Mp8LATmNHdZyXRk2pGNjzSyAPVH9ZYauksNqTV9l
	d7s3LoIaR+tYc4wgw8qG1rAzRAwcJ1eASIUFZaBNKcLNpZNicqCnUv9b94sTsw5/LFlGX0pw8uw
	cttX8cUP7gLK396SW8MB0FSOfLiihqNzi4DvJOc6qUiEZoVUVhsXaoOeC415FtKLIfMnSXAweDO
	ijhnrmIq2HhKhcqoX3WPcKkjX0Tou7U6LFGZ335UhTcpvY3yaC7hb7EbvGaV741XHhUdvOSYl4e
	fCmYNesmTNuPVfm2ncllRkQsqW0LtGL0v4ey/GCXfNlClyapnmGyB1Gd8yJzTlQOqe7sz2btIh6
	mPs+Udh1YEUTk9hCBVwzXORuUo5oqhzZusU3TqTJbdYxEtlw0uHeFiivUg39+ZG51i9INfmU0SY
	J6cdQR1KmsE8XXYQ0IN7lHkV5vhv+PP2gWv6d+Jr3TeSx+bgw7+uKuqw0HK6PYxnVctnh9dzKln
	aInyB19MFVlL3cSxSkYf6wxaothvfXdIGcTH25MNLTRtjzMQy8jCJ268girVQJr/4=
X-Received: by 2002:a05:6123:552:10b0:5f0:2b3a:3882 with SMTP id 71dfb90a1353d-5f05c0dc0e9mr727626e0c.3.1796890287332;
        Thu, 10 Dec 2026 00:11:27 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05304addfsm1762188e0c.8.2026.12.10.00.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:11:26 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shawnq1@163.com,
	victor@mojatatu.com
Subject: [PATCH net-next 1/8] net/sched: validate the size table before a qdisc change
Date: Thu, 10 Dec 2026 03:10:56 -0500
Message-ID: <SER-FAOP.v1.r0.20261209135118-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
References: <SER-FAOP.v1.r0.20261209135118@mojatatu.com>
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

Reported by shaos <shawnq1@163.com> with a reproducer, which was verified
in our test environment.

The issue:
qdisc_change() runs the qdisc's ->change() callback and only then parses
TCA_STAB. A request that carries both valid options and a malformed size
table therefore returns -EINVAL after the change was committed, so the
caller sees a failed change that took effect. qdisc_create() already
validates the size table before ->init(); the change path did not.

The Fix:
Parse and validate TCA_STAB before calling ->change(), and drop the new
table when the callback rejects the request.

Conditions to recreate the bug:
Add a netem qdisc with a 20 ms delay, then change it to 100 ms in one
RTM_NEWQDISC request that also carries an empty TCA_STAB. The request
fails with -EINVAL, but a dump still reports the 100 ms delay. Needs
CAP_NET_ADMIN in the qdisc's network namespace; unshare -Urn is enough
and no traffic is required.

Fixes: 175f9c1bba9b ("net_sched: Add size table for qdiscs")
Reported-by: shaos <shawnq1@163.com>
Link: https://lore.kernel.org/netdev/20261022144817.66648-1-shawnq1@163.com/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
 net/sched/sch_api.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index f36c41224bcc..ed2679d35107 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -1462,9 +1462,6 @@ static int qdisc_change(struct Qdisc *sch, struct nlattr **tca,
 			NL_SET_ERR_MSG(extack, "Change of blocks is not supported");
 			return -EOPNOTSUPP;
 		}
-		err = sch->ops->change(sch, tca[TCA_OPTIONS], extack);
-		if (err)
-			return err;
 	}
 
 	if (tca[TCA_STAB]) {
@@ -1473,6 +1470,14 @@ static int qdisc_change(struct Qdisc *sch, struct nlattr **tca,
 			return PTR_ERR(stab);
 	}
 
+	if (tca[TCA_OPTIONS]) {
+		err = sch->ops->change(sch, tca[TCA_OPTIONS], extack);
+		if (err) {
+			qdisc_put_stab(stab);
+			return err;
+		}
+	}
+
 	ostab = rtnl_dereference(sch->stab);
 	rcu_assign_pointer(sch->stab, stab);
 	qdisc_put_stab(ostab);
-- 
2.43.0

