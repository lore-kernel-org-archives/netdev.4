Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097363;
	b=GD4TDHuBmjJRvU8gN7I/qAdlRP2n82FRPWdgHX8robPDJKVI+PUSX7ycnCLVS8ltReCZ
	 GgP2/NHaDzOvTonLob3MBbZf2U0bsCD4yQPNpXs5JboI2hDmAO44y0NMsLAAYg+zmIKlk
	 IQ+f3ltAMXxmXm8VFyCtmzWV85gah4/Sj03MviU+Coz0fjyjAcR6cIwnYHeMHcKCdprkp
	 KtWqaLRJ3XnlTzLrXmya3e7lfJl/l/smU9QQ/sSih2KhFACzz+0KPEGjM7F145E98Bzkj
	 TW4It2mS2sT6tpra2WeIY1X2MI58E4uRh35kUAkLsvGbRl3uFQ0P8cMuM1S9NyWN+Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:To:Cc:Date:Subject:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RaYTlpnxttvTJUzdKakFbkE+7DcjzqsbrALVe37nSs8=;
	b=FfAa2aS2jdyLtq4ghgLdfDU3WN8kdO81katmvQz90lxC2+/BecFtNJ4mJPGt3g7aL8Zr
	 Da11Vy7X5yLciDHeNHI/6qzhpMPhgXxFrJndAgGNYvePiEHkGayW06IP+AhbUYA2ysc3b
	 GbpzFaFOiM3hr+2wA785Btgqq9hs5JpKmMthxSOI/TPgEDy/+0cXxyzie5TBmj8cNkQh3
	 iS1IBG3eGR3EqPaxYF2naMvE6lbKVi5HWQyem2+FjaI8P1IbYGZ9kmwknXz4NsA85R2Sk
	 yqCp7JT8F3X2QMbCUMX0ZQFhBt8voUOHv8jmDAepM0aQ17UzCLLFklhBaru3iocqQmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xh7mFAtd;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9100B606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9100B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xh7mFAtd
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1555801a12.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 23:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097363; x=1798702163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:subject:date:cc:to:from
         :references:in-reply-to:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaYTlpnxttvTJUzdKakFbkE+7DcjzqsbrALVe37nSs8=;
        b=Xh7mFAtdo1xR4xK8I7cdSEngoKjEll7yv8i2TXh5whDWeijloL2AOHVX0lUyfb7pI9
         hEeF71p0Li70Gv24mC000R0rfEYCqXeVgbvux6mMKiU6GdyGi5/fnBr8iICr21UnlCU9
         /KTQlt2jCWzJrU2hWRcc9yfb0iQ1sCRU/9Sc5R7oVUDpPexhrmv0QIs0737o6xqBXfxV
         8sdYpvFIF4gsQJ6iqeN0Sc3u6GTIFt1+k3Sg2hk6Z942jiBeSe0E9qMxsHpoFQRK5xD2
         mHQ6FXw7CpVDZch2TPsES4vpA/GbV/V1zXwnJyn0g39w9GWuJ0KicfS+QCBY+0xJskZv
         IW1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097363; x=1798702163;
        h=content-transfer-encoding:mime-version:subject:date:cc:to:from
         :references:in-reply-to:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RaYTlpnxttvTJUzdKakFbkE+7DcjzqsbrALVe37nSs8=;
        b=MalObS9niTUjQE9kUeIl6aANm22XCFl5EQlD/OyIvDvy4JHFWS1VWcEb7bucAImNfD
         Alt/xF8nKvHvsEik6HjEh9p+uLR/3qi/SrU/QRPYgeUm+9SXmwNq5F/KXEZ165pnj2ZH
         QMECv0/vAgQpUHTIa6bMSp2gPGzdLN7oNu05+TMMuo8GkJ5w305TC6yTnF/FWa1kDgc1
         y3hNAD6fLBsB8jECCmHEulBzVswCzaFTziWlf8ue73yccEKsEzF6vrGcaEk/uKrhREc2
         +lW816iD07e0XPBsymsaxMlNBmfvE9dXH4J/i4ajcYepODRIhA+6Dwkj5yFjlhObq2iE
         uy/Q==
X-Forwarded-Encrypted: i=1; AL+hErEMbpmwYQYu6LBKktWBScY6XdZd8B/1NddYuTJ5mHUmOI0TbIhecrAxVX42x0wUbjiiYQB/sfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuPjI2PsGxznjdAtKnlpiiMfC1Tr6VAlBgm896iTy0X/aIlTuY
	NxiFT4ApRJp2xnydnGgQfMQGEI1exsGEduEmF3mzIIUVkyVtXQccULSO
X-Gm-Gg: AZFdTZe09i+bm+I6D6+h+XNMHYC4KjWRt/SKgmPRWi1gt9m+5YHcaBHN5JsjKxy1M/f
	s5mJ5z13gnr8WaLvh1vg/4HVuGRR1vriE8HPoSOABTShT4L720cU/1bNHpNwT81vdEobgcw6JqX
	zVpgKprYuS09axXUGP/Y1VulYySp4XW4IOmv5LyceadqDl0kVLhXnUGl+t7uPz9o7GYTirJlI7N
	LgppvKeXCnV63SJLg4gDSbTW+8tb4WCiQPc7/RFH2yR3IxoR6dnFGTxigBaDE/0/P4Dyxdb9T/k
	RJnXFz4/AEkk+AoVWmmetM849b9Rqugzs8NQk0LuRRi3oSv+OJeeEGjyH8rsevqKKC++QIWRjY9
	sEuxC+vEr6vbqsUSf3KRCJpWA6z4iIo+Vd2evG+IicBO2W6I4DnkMDNxTcFgrfhe/DfvPU9z5V2
	gafdJJ4Sq6fiMQhBxzsizLQmxqOL4JcOnjnRxXixqWf/9SeX5n/DzUfSkBwevpfNOTHhHsGdoXU
	cDWOQir9V04gnXNqgRpBVFPmYLCoTPlfNI8UIBjy+sBZJW6KZyNx5goD9ZFrUxj9vpPYMfPIYHY
	0gnjyHdGWxnWuA7z4M774Rd+sS60GC6+izMwwJqwAkIZTbj7sXekTPB2hl9DycuDX3t+5hVvh9m
	gtXsL7Y/mlYz0Pnko+hyg
X-Received: by 2002:a05:6a21:e081:b0:41e:886a:e8a6 with SMTP id adf61e73a8af0-430dd5183c2mr6754913637.50.1798097362852;
        Wed, 23 Dec 2026 23:29:22 -0800 (PST)
Received: from localhost ([2a09:bac1:76a0:450::57b:76])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce42ba555c7sm10820000a12.3.2026.12.23.23.29.19
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 23 Dec 2026 23:29:22 -0800 (PST)
Message-ID: <e09c9b0e17ef2d8fd63e9739cddc80c84b0ca073.1798096720.git.zhiqizhangg@gmail.com>
In-Reply-To: <cover.1798096720.git.zhiqizhangg@gmail.com>
References: <20261223044948.5912-1-zhiqizhangg@gmail.com>
	<cover.1798096720.git.zhiqizhangg@gmail.com>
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
	horms@kernel.org
Date: Thu, 24 Dec 2026 15:29:11 +0800
Subject: [PATCH net v2 1/2] net/sched: cbs: update all instances on link
 changes
X-Mailer: git-send-email 2.54.0 (Apple Git-157)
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

The CBS instance list is updated by cbs_init() and cbs_destroy(), and
traversed by cbs_dev_notifier(), while RTNL is held. Drop cbs_list_lock,
mirroring the taprio list handling, and walk the list once under RTNL.
Query the port rate lazily when the first matching instance is found,
then store that same rate in every CBS instance attached to the notified
device.

Keep cbs_set_port_rate() as the helper that stores the rate for an
individual instance, and add cbs_get_port_rate() for the notifier path
that needs to reuse one link-speed query across several instances.

Fixes: e0a7683d30e9 ("net/sched: cbs: fix port_rate miscalculation")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 net/sched/sch_cbs.c | 44 +++++++++++++++++++++++++-------------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/net/sched/sch_cbs.c b/net/sched/sch_cbs.c
index 9ef31ecdaa..1b489da72a 100644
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
+		if (qdisc_dev(q->qdisc) != dev)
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


