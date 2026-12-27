Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346494;
	b=QTSaGEPGhHLdtE+71u8+uLUqaj+29Tz5nLln1/rpd5knBkSeyn4mehGSgIpXLc/FksHs
	 ENH2V9dRqEa7t6ksPbqYib5E7VDl5tbBquUuwx8abwvSQg12tD2+J1By4jSe568yVwCEy
	 4eV37oAcT7R8M9MsEoUHeStYZDgfeTJR6dHARj5VS57EDyki9rPuPiYYu7nTlJydyJx8Q
	 jz8e82JcQ9iV/1h/fln7GhmWwA/Zi2DGW9K31rLoiX985vvBUuMbj2tjF8gmw/p7su2kE
	 55P96kVHMdDpHO0QIGKBTzN1k7RPYww7O5kqT6bO9D0oWYsbkyY/9dqH+LNQydLBwyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wmiqx0fTKFPGKXne5rN/Mw2yfOne0ZUWJuvjWueV3JY=;
	b=yi7U+gBt/c+oSICvGl54Yq2jmA0okbM310TkQenOsXpxuRmXPDIdSljLKtQeURu3i6kO
	 Y81Nr2FZ6b0ZV3cjYCges+8EER8bDrlu9nWOtl/x8lglouv2biUfsaXejw2+dJyNqkrPi
	 KPKJnF9U8KDIf0XcKpy/nA3Ep0uXJXHi54owptILBvfemupcqBSqb5+Eogbazj73vHqs6
	 vzznu4hRNcEdKM/L/hYoyFLDUG1fYfkvj5TBvCDSVJU0ZM6/lMmCH0MGqXaPAukJZRstp
	 51jW5iLwQF8mCQxqMc/EHmXBgiPKXFviHQycYffzIYw4l7X+qhTq9Waaggc/m6XncQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTOkcB4U;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506EF606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 04:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 506EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTOkcB4U
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2a394335so5803158eec.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 20:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346493; x=1798951293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wmiqx0fTKFPGKXne5rN/Mw2yfOne0ZUWJuvjWueV3JY=;
        b=oTOkcB4Uw97wOVtgtzurlP7r9Bf4TPtsVbL8bVAfXGqPCC4w17xE4uBFFfjMxZoBPM
         MFJEnYlj7eWqLWquqAKqbBtzkM1HjHM+sIQg8OChpYVVPGpPBUdE6TeFPfg9q749dtVM
         G0BfYHSLlmckSSsL74FqP8NgOs2AaOL/xFKO0Vrao5UAQ5wvJAoUt52WAssCExvdqPGM
         JzTVvn6ROVqRMdP53wJneX2UP4X6A86DyN0D6PBPHJakYkX1gmWn9bdAQaHBFtPm9kTm
         3SPdou/mMc31tTDqHMAXuR3GeE/NbkaE3mjXdWbAAHu39hHAWgx/tz6y25g0LohhuLt8
         VvkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346493; x=1798951293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wmiqx0fTKFPGKXne5rN/Mw2yfOne0ZUWJuvjWueV3JY=;
        b=NR5drs520/HDpOzei1EgZcIhY61WCbXBXor2kq3JkUHHDnlRsN2qgOCyUJTkiMfkAO
         LZsUpXDLF3i5722+zhoQxOyRz0OC50MAon/YXhBHSPKOfYQW+4uyOqXjQWVxQqI/kXcz
         SKbbK0Sho1CEPHHCoCZ84c286fYCEadgf7VCCxiA0B3lpLC4Wn5ymOa401A1hqCQhXzj
         ui03ocDd5pnq9I41soixmAgPyMiDAgVfvESmKB1/dM5dr0E0ISztriuQEdZKWobEJ/lT
         zrlLDlhwrBb9RqKHnho49/pTQsQrogWSrbHFzlUrmMsqYH2C7gdqp6P4FBnWS9RsP/XC
         DSDg==
X-Forwarded-Encrypted: i=1; AL+hErFXZA87UzMoumEhcTZDt25ZvHfmBHYPPr59JVMa3PtE7lUqNz3RFYAcLGEMjiLonyiCQ0XXb/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8g9/xe8Gax7ipzDv5dINDl7osw5uoCnQVkHGN0jd4sMM/PRHB
	OGxd4a7c9yw+UWvjmDkFhHzcyVirXihSKpLRLjXI0AU7JeaBUNMvLQjJ
X-Gm-Gg: AZFdTZeOyKMg6Gb7AQP44wtYBJcc6L91+xYCbBkQMH/Ql5MXFHfjbOCrwmnc2w3sfWc
	HHWhlCIdnffCObcYQRmDdkJ46RiAe6l//dIYjbYQ3Rl7aufl76ezGqRMJUBLXh7tYZfcQaC6xKU
	eDRL/p2xfCHKba66g2IjDgGWbDQJ/FXQDbkgbGHmcjuayZ+zWCcEKYMu4yPnvnspNZ5k/Z/4Xfc
	8/3iy3EytH7BnFTaiDL6R0pfAcf2yUCwLDSlAvttiQ5163xA3o07Iuq0U9FRWNwnTu3e4/BhdiY
	YeTAr181q91uy2kmaP2XJkhjkUr6NI28RhHt3WOJmMGSPVMttDfZRrq++4LIiZGjoHXPfLJcK/8
	nNE5siDgJQHdLJXMi1K/NbiqxU+7wX3OykiAIxJHYulxKXpk0o7acaTBSBYFD4e5K5vQYSOvR5K
	/WYkz8yn68rI7B6cQ48XQM15I/U9q8DYj4Px1dDe++96mSG1y51ElrJJdWGDaubb7ENnylv+R6s
	CJeZmiYO+d6sztrQArfpQ9ivQg4He9W5AlKHC4wm+R1i3+Nu+z0BqB6xsTTTxULAYLHM2HVJ2Ze
	fgZtA9KEpTYRcXl3YGx0WGvrtIUyERj6mJjls207IDuYpIDZ/yIsTYr+C6btxyiaQQPM3jqfu1s
	qJlxhxa5GQrLO+su4MAfA
X-Received: by 2002:a05:7300:3241:b0:386:c960:278 with SMTP id 5a478bee46e88-38b182ab6e1mr24786757eec.17.1798346493327;
        Sat, 26 Dec 2026 20:41:33 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:63a0:78::c:3b1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm23078384eec.9.2026.12.26.20.41.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 20:41:33 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org
Cc: xuanqiang.luo@linux.dev,
	victor@mojatatu.com,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net v3 1/2] net/sched: cbs: update all instances on link changes
Date: Sun, 27 Dec 2026 12:41:15 +0800
Message-ID: <6219231d41ff15ff671e18e9304d75584ed981d6.1798346362.git.zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1798346362.git.zhiqizhangg@gmail.com>
References: <cover.1798346362.git.zhiqizhangg@gmail.com>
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

Found by manual source inspection. Reproduce with two software CBS
children under a prio root on a TAP device: cache a 10 Mbit/s link speed,
change the advertised speed to 100 Mbit/s, then bring the device up or
toggle its carrier. With a 50 Mbit/s idleslope, the older instance shapes
at about 8.6 Mbit/s until identical CBS parameters are reapplied.

The CBS instance list is updated by cbs_init() and cbs_destroy(), and
traversed by cbs_dev_notifier(), while RTNL is held. Drop cbs_list_lock,
mirroring the taprio list handling, and walk the list once under RTNL.
Query the port rate lazily when the first matching instance is found,
then store that same rate in every CBS instance attached to the notified
device.

Match the device through the CBS qdisc in q->watchdog.qdisc. The child
qdisc can be noop_qdisc if cbs_graft() fails to allocate its default
replacement; using the child's device would skip that CBS instance.
Sashiko's automated review identified this allocation-failure case by
source inspection.

Keep cbs_set_port_rate() as the helper that stores the rate for an
individual instance, and add cbs_get_port_rate() for the notifier path
that needs to reuse one link-speed query across several instances.

The regression selftest in the next patch fails both NETDEV_UP and
NETDEV_CHANGE cases on the unpatched net base and passes both with this
fix in arm64 QEMU. Both instances then shape at about 50 Mbit/s, while
the unrelated-device control stays near 5 Mbit/s. The original regression
was reproduced without kernel instrumentation or error injection.

A separate failslab run forces the default-child allocation in cbs_graft()
to fail and verifies the noop child through rtnetlink. With that child in
place during the notification, restoring only a FIFO child afterwards
leaves both tests passing. Reverting only the notifier device lookup to
the child makes both tests fail.

Fixes: e0a7683d30e9 ("net/sched: cbs: fix port_rate miscalculation")
Link: https://lore.kernel.org/netdev/179809838966.179043.3670436986782052813@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
---
 net/sched/sch_cbs.c | 44 +++++++++++++++++++++++++-------------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 9ef31ecdaa..fac7e8bb8c 100644
--- a/net/sched/sch_cbs.c
+++ b/net/sched/sch_cbs.c
@@ -65,7 +65,6 @@
 #include <net/pkt_sched.h>
 
 static LIST_HEAD(cbs_list);
-static DEFINE_SPINLOCK(cbs_list_lock);
 
 struct cbs_sched_data {
 	bool offload;
@@ -320,27 +319,34 @@ static int cbs_enable_offload(struct net_device *dev, struct cbs_sched_data *q,
 	return 0;
 }
 
-static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
+static s64 cbs_get_port_rate(struct net_device *dev, int *speed)
 {
 	struct ethtool_link_ksettings ecmd;
-	int speed = SPEED_10;
-	s64 port_rate;
 	int err;
 
+	*speed = SPEED_10;
+
 	err = netif_get_link_ksettings(dev, &ecmd);
 	if (err < 0)
 		goto skip;
 
 	if (ecmd.base.speed && ecmd.base.speed != SPEED_UNKNOWN)
-		speed = ecmd.base.speed;
+		*speed = ecmd.base.speed;
 
 skip:
-	port_rate = (s64)speed * 1000 * BYTES_PER_KBIT;
+	return (s64)*speed * 1000 * BYTES_PER_KBIT;
+}
+
+static void cbs_set_port_rate(struct net_device *dev, struct cbs_sched_data *q)
+{
+	s64 port_rate;
+	int speed;
+
+	port_rate = cbs_get_port_rate(dev, &speed);
 
 	atomic64_set(&q->port_rate, port_rate);
 	netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
-		   dev->name, (long long)atomic64_read(&q->port_rate),
-		   speed);
+		   dev->name, atomic64_read(&q->port_rate), speed);
 }
 
 static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
@@ -348,26 +354,30 @@ static int cbs_dev_notifier(struct notifier_block *nb, unsigned long event,
 {
 	struct net_device *dev = netdev_notifier_info_to_dev(ptr);
 	struct cbs_sched_data *q;
-	struct net_device *qdev;
 	bool found = false;
+	s64 port_rate = 0;
+	int speed;
 
 	ASSERT_RTNL();
 
 	if (event != NETDEV_UP && event != NETDEV_CHANGE)
 		return NOTIFY_DONE;
 
-	spin_lock(&cbs_list_lock);
 	list_for_each_entry(q, &cbs_list, cbs_list) {
-		qdev = qdisc_dev(q->qdisc);
-		if (qdev == dev) {
+		if (qdisc_dev(q->watchdog.qdisc) != dev)
+			continue;
+
+		if (!found) {
+			port_rate = cbs_get_port_rate(dev, &speed);
 			found = true;
-			break;
 		}
+
+		atomic64_set(&q->port_rate, port_rate);
 	}
-	spin_unlock(&cbs_list_lock);
 
 	if (found)
-		cbs_set_port_rate(dev, q);
+		netdev_dbg(dev, "cbs: set %s's port_rate to: %lld, linkspeed: %d\n",
+			   dev->name, port_rate, speed);
 
 	return NOTIFY_DONE;
 }
@@ -428,9 +438,7 @@ static int cbs_init(struct Qdisc *sch, struct nlattr *opt,
 	if (!q->qdisc)
 		return -ENOMEM;
 
-	spin_lock(&cbs_list_lock);
 	list_add(&q->cbs_list, &cbs_list);
-	spin_unlock(&cbs_list_lock);
 
 	qdisc_hash_add(q->qdisc, false);
 
@@ -456,9 +464,7 @@ static void cbs_destroy(struct Qdisc *sch)
 	qdisc_watchdog_cancel(&q->watchdog);
 	cbs_disable_offload(dev, q);
 
-	spin_lock(&cbs_list_lock);
 	list_del(&q->cbs_list);
-	spin_unlock(&cbs_list_lock);
 
 	qdisc_put(q->qdisc);
 }
-- 
2.54.0 (Apple Git-157)

