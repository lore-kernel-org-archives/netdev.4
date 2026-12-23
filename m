Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001397;
	b=VyRPhAxeFh/KNzHXWCQv2u2F8WBhROYCriNTdYp9f7qZbuiKTTI7Aj7XzSEp/orkwmpJ
	 6CCUqV5/FfEwSz46Z5SgyoS36Hvq27UcQvhpwwcSnNui4AefxjH/e5gmtqcjH+QeDCcrY
	 EkX8sIT94AoDxcyrCuqIwliZHiUnOpEEKZmc9s3X4RtphcIMYtDHr7k1DG0bXQyvNZOwX
	 OInDliyeIJGWa6oNeMSYiKeoG0m44tCmpDf5aQqNP4P0/msOE1MxmPrc5mxkSZSYkw14J
	 BTx0KoaGANg+fY/mxyXGDjmt66lThtBM18bLbuuoecZiHBZrEFYYdFanAtRkMH7f0eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H4qH3Pm1xXbbfd7ETSRiOlMJoNeyFbASwLRdYRNKvt4=;
	b=dHEub9r2cykmhWP8OSm3T/s/M/7mqiFdanarKvbHxN1tCtw9cAEhlsBu/Nep83VL9ugq
	 5rfTlyaI7o/QM0lEj/Fig4C/+EUeb0sS4OqgFSuKF3YIYKmk0ChfT+DSvlfFjxS9w33f+
	 q+gZgNT9hxU2sDdJYkfuU0pA65caFrnLXdXVmSCpmS8IQx3E1uGlI4e3ajPfB8LBHC1Dw
	 gUPoOVJZKmF5ik2Em1oCrAVM36xM7Z00+Hm4qgUClYcQA1CAG9sIprDk3J93N7MAVNOAV
	 iCb0eMvR237c85IAJ2IoCca89sUHkn8wmrN6NS2R12T8xm96m4YKsgd62MK/tPupqFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mb4O/z7s";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA9B606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 04:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mb4O/z7s
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f76bb5e893so10645375ad.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 20:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798001396; x=1798606196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4qH3Pm1xXbbfd7ETSRiOlMJoNeyFbASwLRdYRNKvt4=;
        b=Mb4O/z7sGAIartQJ4PAZywpQGYFIW23utyaevcBolJ9dz0OJGpx60RG6evnthtvowL
         Zd8fwm158G/pckeGeIRuXEf935vY614W4Z8WW0/OcwUfXMgf1HCZszeQYk5dacJQshE+
         jWh2SuoHvFGprDDh90CEr/LrB5MOzJerCkKTrTQXVhIKZ48EvcoK0cJTBS4PoBurq1XF
         dD8WeVBNdkZfd50pCwGTdjSGKD9Djy6yAGLKAIEYOi+OqbP128nHDNVIetl8MCCjhfEU
         T/9OGAt61A43YjgGzNPOecKE54DQuIwnYIVkX4ISS1AqRThMhiFwBMn2cKYPtZORVdfx
         Z8SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798001396; x=1798606196;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4qH3Pm1xXbbfd7ETSRiOlMJoNeyFbASwLRdYRNKvt4=;
        b=xV3msyc5HphAzvTxXjNOl5BKlOlM3uFwS7Id+LgXAI0a62Bl6LAmZKkJq5kf8iFK+a
         snIVHFNbnvWvrK/fw+SSG/opiuy7YZVcHWB2fbPGTgrbxksL3JOydR1s+/uZQRoRAAtZ
         3Ch77nsZslLDRUHb8XKoVwm4oYNNQA2xCY9yep/90kI+X3tN15KPicVfQ9RWu9wXOW+s
         q0Z2Wyc6QjiCAjnV2qTtJHY5svWgV4OsSZNgjfXEYULCdrQCmWTmePCCWTqXkA2XNAF7
         7+UeHh03UN1sWd1nGVvBsmxIdJbm3lNJDt7qF03a9w1ZyyDrKEFZ4dy7OgnahSnQ7U6i
         zZ4w==
X-Forwarded-Encrypted: i=1; AL+hErGypZVl00zK1pj4QHrvuBwtt1Ckph0HrvpT1yXhEfQma+HyL0DiEG5adTsTWBe6SYlT2FzDeJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtRGsE+ElBodbuKYf5Zf7Jdkh+LPxbnJ3T62TLc5sczJ30Tu0Z
	9F+q7QaA831EdMTJAgNiMtWYQU1ROfUpYb2FEXCTjGKXLg1FLSukTcJ0
X-Gm-Gg: AZFdTZeiEYmLo4AuUnJZSQq3qyVgvADTh1LClpZJzCTncIr2dFAmfxzPsAKS13ObXnJ
	GwfsoAJeoIvE7giVeu+bdENpf3fLKkC3CmhHw0YqfII4lykn3xRsMALQr0/JrJqnWsw4TfuppQc
	CDmEWorVoU3sN6k95B44IKedOsiXnXHOlDhSpFriXmMwBu3Tx3djd3QODlJtF0CZ2ysOJzgVR4t
	8v/9Tdhy11g8l++SomLXwxRvd0bp97lbBJQ7gUyb5yXFPdTUELvON0imqGSlKicvOFCzFZGzyN8
	o+03EEXhkZMFCH/2b1zD/29hyZyZ4BAZnKuyaohKygHuKmpJa0cncxSZ5hmBLobFsYgXxt9YRjc
	7g6hUuipuSjOlJOdfgPVkmkzGMG43kaiqevFosQ21bLk8vpcAZw5NxuHfbevXC2WRhiW6MqWQzc
	HSccFY+pfbUA4XiFK1zpyKJFnbILZI4izByPNbA+CJZsd1Ymd0NK/2YJBE1iqFUuwMm0myGM7kS
	pB0ZT6gvXqhdPvj6F121gCIG6JXtmI+sNnuHdDCFGWt1zRgwZxqCjNcNdWBO7S/bk9hrFkr1E9W
	jXeYjeKJdnOVPc4z7rCim0RhU9Bnx99Mqk8JR9dJiHgvRdR/7VOX1dXgg6gr8nUkbCO3tze0BC9
	Y83i1fk74pEUQZAvdpDJd1W4iqUodtSwq5wEC28au
X-Received: by 2002:a17:903:9cc:b0:2f5:4aae:126e with SMTP id d9443c01a7336-2f772325e0cmr40638795ad.32.1798001395448;
        Tue, 22 Dec 2026 20:49:55 -0800 (PST)
Received: from LDYT9Q2G2M.pvgl.sap.corp ([2a09:bac1:76a0:450::57b:76])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212c5fsm83051155ad.14.2026.12.22.20.49.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:49:55 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net] net/sched: cbs: update all instances on link changes
Date: Wed, 23 Dec 2026 12:49:48 +0800
Message-ID: <20261223044948.5912-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

cbs_dev_notifier() stops at the first CBS instance attached to the
notified device. Since new instances are added at the head of cbs_list,
only the most recently created instance refreshes its port_rate on
NETDEV_UP or NETDEV_CHANGE. Older instances continue to calculate
credits and packet transmission times using the previous link speed.

I reproduced this with two software CBS qdiscs below PRIO on a TAP
device. Both were configured for 50 Mbit/s on a 100 Mbit/s link while
the device reported 10 Mbit/s. After setting the link speed to
100 Mbit/s and bringing the device up, the older instance delivered
about 8.6 Mbit/s while the newer one delivered 50 Mbit/s. Reapplying
the same CBS parameters restored both to 50 Mbit/s.

Read the port rate once outside cbs_list_lock, then update every
matching instance while holding the lock. Keep the initial presence
check so devices without CBS do not invoke the link-settings callback.
Use the same rate helper when configuring an individual instance.

With the fix, both instances deliver about 50 Mbit/s after link-up
without reapplying their configuration. The same standalone TAP test
also passes for NETDEV_CHANGE with IFF_UP kept set, and an unrelated
device retains its own shaping rate. I ran these checks on arm64 QEMU
with the net tree, without kernel instrumentation. I did not run kernel
selftests. I found this issue by inspecting the source code. I used
Codex to implement the fix and run the reproduction and build checks.

Fixes: e0a7683d30e91 ("net/sched: cbs: fix port_rate miscalculation")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
I also built the CBS object without warnings using the original arm64
allyesconfig and allmodconfig W=1 settings. The strict full builds stop
on existing override-init diagnostics in arch/arm64/kernel/sys.c;
suppressing only that error then stops on format-truncation in the
unchanged kernel/locking/lockdep_proc.c. Full diagnostic builds of both
configs completed with W=1 KCFLAGS=-Wno-error, keeping warnings visible.
These full-config images were built but not boot-tested; the runtime
checks above used a smaller arm64 configuration.

 net/sched/sch_cbs.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 9ef31ecdaa..3dc4c1b4b6 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -320,7 +320,7 @@ static int cbs_enable_offload(struct net_device *dev, struct cbs_sched_data *q,
 	return 0;
 }
 
-static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
+static s64 cbs_get_port_rate(struct net_device *dev)
 {
 	struct ethtool_link_ksettings ecmd;
 	int speed = SPEED_10;
@@ -337,10 +337,10 @@ static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
 skip:
 	port_rate = (s64)speed * 1000 * BYTES_PER_KBIT;
 
-	atomic64_set(&q->port_rate, port_rate);
 	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
-		   dev->name, (long long)atomic64_read(&q->port_rate),
-		   speed);
+		   dev->name, (long long)port_rate, speed);
+
+	return port_rate;
 }
 
 static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
@@ -350,6 +350,7 @@ static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
 	struct cbs_sched_data *q;
 	struct net_device *qdev;
 	bool found = false;
+	s64 port_rate;
 
 	ASSERT_RTNL();
 
@@ -366,8 +367,17 @@ static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
 	}
 	spin_unlock(&cbs_list_lock);
 
-	if (found)
-		cbs_set_port_rate(dev, q);
+	if (!found)
+		return NOTIFY_DONE;
+
+	port_rate = cbs_get_port_rate(dev);
+
+	spin_lock(&cbs_list_lock);
+	list_for_each_entry(q, &cbs_list, cbs_list) {
+		if (qdisc_dev(q->qdisc) == dev)
+			atomic64_set(&q->port_rate, port_rate);
+	}
+	spin_unlock(&cbs_list_lock);
 
 	return NOTIFY_DONE;
 }
@@ -394,7 +404,7 @@ static int cbs_change(struct Qdisc *sch, struct nlattr *opt,
 	qopt = nla_data(tb[TCA_CBS_PARMS]);
 
 	if (!qopt->offload) {
-		cbs_set_port_rate(dev, q);
+		atomic64_set(&q->port_rate, cbs_get_port_rate(dev));
 		cbs_disable_offload(dev, q);
 	} else {
 		err = cbs_enable_offload(dev, q, qopt, extack);

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.54.0 (Apple Git-157)

