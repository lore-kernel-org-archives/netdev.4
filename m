Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427989;
	b=bNPMSXrroQq5F28YIS3FbZnbzhw/tc29sZbEzLtTNmAxwYsApuWZ0X6z9HuI6hI/1H3h
	 VHxMyjCHd/srSULdC1ymHPXe+vn4lLcq5Y2URsSdl6AqFyzdE5fwR3cAayUhhKYWMf+JQ
	 /e4gVL8Qi0iYb7QtYom1bXHNyWUFNJwyNMLLouUWKFWcpGC3pwj8GzwqQsCGo5PhA54C4
	 91jcbiNEoGDE2GT0wbmOVFQutOvesiqunqn28KRmytG29oewtjFaAKsEEek3HKgwiDQoQ
	 Prp3IX4BWoOv02VHfXTqGyY9WDb5xNqRVRRklQlWR+DzkHrCpq2qHZ/q9M77tmECwSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hjiAOLb7/ar3SQw/1xGpaP2LibkPFBN2bzllJmpTms=;
	b=YHkPVIqNghNKw0YyNg5xKwODhziXQUIn2PAsbVxB0UJKtt15Enc/SElVE4F7R4QpRgGS
	 W8wvO5ExrTYDNMJFbXmQKw+cGF5VsDrr4qZtY2OR8w9JU/cUrJ0VJiF3N+SybpsKxb25U
	 zf6Gvc1jlk6HNDIdTrf5eiOMFo775/8fuY70iyXWu1WVJ2nwnR6Pa7szknTlQysQ9O2HN
	 1OiYN1OzwrGSwdiGtgEUDs1Gs7nmJdykbO9YPcIX0Z4kjEnGIF8Q8FRcxS/ngy/z05V9Q
	 i8hDAikWFIL2TozQPV40bnn3dzVhakzyCz7pDkEWcml5tbZleOE+kOkpHCkKo0s//DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZE+uryvY;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D57606A324
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D57606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZE+uryvY
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93f269e335eso197254785a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797427988; x=1798032788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hjiAOLb7/ar3SQw/1xGpaP2LibkPFBN2bzllJmpTms=;
        b=ZE+uryvYQTBH6g6RoXdmoc1SfruNBiTXlBCOZC3p2ZF3xofWW1gF4mU3UNCZ9MzdGr
         IaQvshwVUwmCWBXQov5ovv2zJccJPl9Q/RbegwLhaDYZSaVrLcQ3j977NfMv3+eSUuSS
         AIPd6AmMYKE1i0NWbetjxDarUicgNKu8B2LCU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427988; x=1798032788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5hjiAOLb7/ar3SQw/1xGpaP2LibkPFBN2bzllJmpTms=;
        b=vTHO7uHtp2i/VzNLqJ5eYHs903K70rkP9e7EMZ4X1WV/hKF8/EoEzguM41KtRyUelj
         fmhzT3zQQyLGluEvVncnJtmmRX7pq2xug3bHIUalhWkEUySh1cGSGJ9t5bqdREs3BhYu
         IEKK4hISCSo3F4upGOeaINxB13Mpmlf4hl/Cr0s0HkGbJKVBjW5GTozIrLHXyouztlEV
         s0uppXoEWrsrm+zxTmeWWowUfkAoV7jEY+bDExJTdb4/US/pWoQlhAWyA3SAG3b8SJP9
         rwM+eFwF95BjS1TcHGBTg0MXFh4lxPHzjbxnqDMnxT9LJTpAbu/lQxHZCjCpFnNDEr5L
         H8NQ==
X-Gm-Message-State: AB4q+uFn1pbdhbSbeLVTxup73ixQH+c1TZsgh7iizvWNqDoZt9H62RVb
	O3kkkjpgTTT6tUbSJs5CrUJb3RuN4YmR4bM7gCobLDaXFaCOkgpMHc95azQZaCwc7tM6YEVPs3E
	2e9bZCw==
X-Gm-Gg: AZFdTZcu0dBw/iNwbjiDhPbn9Uq4JWMYAyjM5eCfrjD84jVQ4pTHjCgloMAl7v1dleZ
	dVDhMoaBBZaRYtM283mFRZj8mCyuiaiL40ryTjmwTrxX290j4wJ0HSs6KV/4yM6aNn0HHuum6ML
	BRmJ3CYWVEB1xo+vwef2NEwVkVjP8qwDsRGS0gSPs6Epxq2CBqc4kT+rXh/NWjxh2kmwzIG2nj0
	0JulSB6rAyydbQXlXqZF/zwVLplbnDmC7PgWoFMv4Ka9TvHnrBtuvJTCsn+hdZmUH7/Ss/4UlkM
	Y2jp6gJlsUlVLGOcYkGvpY8CS1xU83QJfZ8gAAKcXNUERbuzLT8QYyUIy51nhqab3VM3gsxHl6f
	HO0UAxWHo2wHt5MiJKBxWY97MXFG9zY11e4nOnSYGV+exz01Yy2j2Hw1bKlAvgBL4oYaX7LXU5T
	bokO7Fy/5ovcxTRaBi3i3gwN+VXqskNajgRDZCHAjjSseMuqAOwkU/hEQgEB2cvhMj3FBWSfCNR
	e3fZI5gtLUGmSTSxUeRcy4Oz2D0HNRNi70QiZ5Xor2qDRI/+5WxUgE5Ft5PBCl8fyibONcxfyZG
	Hvsv9QmQTMlsr6kQ7k7Um6jkKcwfWstn+Xw5R23O29c6lb6PTd3UepzQ4tXwe3DyaE1wPdEef0f
	F/wjDJoX/r1OEV6b0lviV6zjJf55bQv2pKqZPfjHpOxGTiFK8qI9Fk5YJkwjhX288HI/sJIC30f
	dFo2mlrFoBRCDl2CvhL6HW
X-Received: by 2002:a05:620a:4692:b0:94d:81c9:82c5 with SMTP id af79cd13be357-94d81c9831cmr383860585a.48.1797427987700;
        Wed, 16 Dec 2026 05:33:07 -0800 (PST)
Received: from tg.tail33bf8.ts.net ([174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm180980985a.4.2026.12.16.05.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:33:07 -0800 (PST)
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
Subject: [PATCH net-next v3 1/8] net/sched: validate the size table before a qdisc change
Date: Wed, 16 Dec 2026 08:31:49 -0500
Message-ID: <SER-FAOP.v3.r0.20261216075206-1@mojatatu.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
References: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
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

