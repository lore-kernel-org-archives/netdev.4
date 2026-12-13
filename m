Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179594;
	b=d+IRT4bNrfuGqgEmzB1k0Z9JUB29FNIXWGXu+dCaJllfP7DoBlMQdqNd5NpWMdjfh4pJ
	 J79QYrKzMU61sbUUEJHrvwB7k3vPJk7A5FA9ojqMGdgDIES7xChqUlqVxebZtZ2PcbYA9
	 e770kDRZVZfBQqnwRbXkaWmX1NVZUqqNzTjqnTm5M6p7tA5NVctQZE/vkZy8K1GRqMIXo
	 GjQH40muQ4ww3TGiQJZyk6+1gxJWNmZv0MOnfgSD2bZne0ARUcDtHaDZQ5HY6xuPYSTms
	 d5mM+s/ekF1k+Fb6Tps93xuQIL1kQdVV0rvBd+XMVncDAtlMukjoxuMxAGrzaeS57XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PIfivTO66YXneySg246Ahes4IFaYsRIjpZLPVUg4BLo=;
	b=TlkkJuz6qr5BFv0bBpX1uWR/QObUV7Gw7c+IhMwB8uVRUPGoRlii2p1+/OpwrwpArOAo
	 HP02K4DL2QYCnL0JRA21DNYvwa6nA6D97T0ausi/ogxgy89J4NO3Tag0y73UBs61EqbWu
	 M7R+RTBSpk7e5gnvS9FmC0lcjUqHcwmLjZX/JxdJgUuYIojje58B0gRQOtg4nVnU9AH2X
	 LbmNQcnYAtAQ8vHw0ShwrqE0n2rKcsw+usGW0sDaSjSMMdK1+K6Z0EWktUNtEiL2jJbT+
	 zFOoBeC1sANi9A+qMn0TOcbDkgjX7THb23mXJsbLxoCiUIdWlx7E1DWesNiy3PZy1Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oce2Jbvs;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C61B606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 16:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C61B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oce2Jbvs
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so4219644eec.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 08:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797179593; x=1797784393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PIfivTO66YXneySg246Ahes4IFaYsRIjpZLPVUg4BLo=;
        b=oce2JbvsB1SFkaLU3RwWg+Z6eEYQCuekO9zC4SsDTTUC2XrC0vDEnEBQIPV0X3PZMs
         slejYl8mT8XDBtPXmgL9q6Gpzb8l1/kcDM5vyRzt9Au/rlz5w2BQOQes2M9fP7Jv8lKi
         mXQSbGlWPqaedRQ7fCuus+V361eK2FzwcF8vJJskLzh8fXTIwJf2UrO4jen0+R/VVXhL
         wQYzrRrM8CIB+rL7nEN3oqMqZiscxS9ULRsESAM/fN+6rWPiLjJCkQIym+d8XIWhp+r9
         sERkIrOZPvyxdjqaImvYVfjDRVHpPDWJ77/yQyTGTpg8tZyO4bHj23hqdDkJF+7VkGhn
         fycw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797179593; x=1797784393;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PIfivTO66YXneySg246Ahes4IFaYsRIjpZLPVUg4BLo=;
        b=kRGcq+1dXS+1OPz+zCsM/R6zchRk68aacEnxAQYWc7Tqadz5fLc6/z/9fBRqHDnb45
         kH2Ot7iwQ40Sc5kmJ8YA82iSnGypxJqUYEUitxqf93rox8U7/fyHqvgNn1HyzsnwHKI8
         7UDHmzOOxC3FveHnQqNgf8GlcKBWSlw5UJ0Z100cW1y34XIbXy+CpSZTqxEAZGHqqeN/
         HXDmaRdlJiLinxkZcnhj7vmoNG4YoHhGyJrwqOtdcDP4meP6paA3IUmshbAxh8KbI1Pi
         Qk3Bo0MHfxzX2aOY+t8525iyILxUWQls3k0yARkpmo3+QDlqMPOjHSQBhlaAvX76cJu6
         Y8+w==
X-Forwarded-Encrypted: i=1; AL+hErFPfJjRnNTqMkOcsfqeh8tfBE/bljBxYTlZaxxhUyhT5KFuF5EziW2IA0sYYU8QSGsH23arqKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN596VEdt9ExWQSsrOr6zmZ34aPFAVdrmaOaeAUm9iy5V+rGag
	HzlnVXr4paG3skj2SmAhgsXU6rbpuswBoOdpXa64BeVg6YqNYvFLSeg9
X-Gm-Gg: AZFdTZeYDYuUudRb0fg+nq4dZ123tpA//UNRiurmEOOIz0ovNv9W0DIJpbnP5gywZLA
	IALrUvndwt2MG/KVV898s6Mmi657cOealnStvj456ctY4HN5BJsNQEXGUnloxV5viZkXX+x0zmA
	dKL7zzoJjRMcBLIRsGz75GBajxMuPT3D3Dk//m59hVR4rialPZ/0OD4b3DNWSTPDOmvbUE8TERy
	fL23mDUo9bW4H0jvXEhxsP71yYkqB4fCczDnjDWXTE/55BQX+kXsa/p3Ah2YqcjXQFRj5rqb2R7
	OSaxYJQOInnBYyzpXYG0Je/2uDAERMiAkQQuliImvLh9JJCoXvQB2pTauAquih6SLrIzSCi+uht
	jfO/UFKaqa4CAwPNRVZ6jdg8wlW6fHfIZXu+kt0qO61YO4WaeZzAM01hJfk4goGWzEF0DzY8Ivc
	Fiv/rgAM0o5ldgS7SRtOkr9R0CYYnU3uuBj032rjEL+dtMD0Yw9e0HVmnawS+h6xJ9NGf7WiYJG
	QABoN/t8TG1vI4ONGCGGnGdg4Os3NuOXfRc9o1f047F5MuLvCXwPo6w+mmFAihd8fB1qBrkRYzP
	fN753uSyS9kFxsjIaMlqF3eTC8gmWAc=
X-Received: by 2002:a05:7300:6c9e:b0:387:51d9:4b39 with SMTP id 5a478bee46e88-389f61e2473mr6594668eec.3.1797179593033;
        Sun, 13 Dec 2026 08:33:13 -0800 (PST)
Received: from fedora ([2401:4900:659b:e44b:cc02:cedf:95fe:c64])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d763csm25195392eec.16.2026.12.13.08.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:33:12 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	richardcochran@gmail.com,
	yangbo.lu@nxp.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	Prabhakar Reddy K <K.Prabhakarr84@gmail.com>,
	syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com
Subject: [PATCH] posix-clock, ptp: Split posix_clock_init() to set vclock subclass early
Date: Sun, 13 Dec 2026 22:02:26 +0530
Message-ID: <20261213163226.460433-1-K.Prabhakarr84@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Commit 8db547d3ecd3 ("posix-clock: Initialize cdev state before
publishing") added a down_write(&clk->rwsem) error path to
posix_clock_register() when cdev_device_add() fails.

For PTP virtual clocks, n_vclocks_store() holds &ptp->n_vclocks_mux while
calling ptp_vclock_register() -> ptp_clock_register() ->
posix_clock_register().
Because ptp_vclock_register() only calls lockdep_set_subclass() to assign
PTP_LOCK_VIRTUAL after ptp_clock_register() returns, the virtual clock's
&clk->rwsem still has the default (physical) lockdep class during
cdev_device_add() and its failure path. This triggers a lockdep circular
locking dependency splat against clock_settime()/clock_adjtime() on the
physical clock, which takes &clk->rwsem before &ptp->n_vclocks_mux.

Split initialization into posix_clock_init() so ptp_clock_register() can
assign PTP_LOCK_VIRTUAL to &ptp->clock.rwsem before posix_clock_register()
publishes the character device via cdev_device_add(). This fixes both the
cdev_device_add() error path and the window where userspace could open the
virtual clock before its subclass was set.

Fixes: 8db547d3ecd3 ("posix-clock: Initialize cdev state before publishing")
Reported-by: syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8814eb62f4237492f201
Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
---
 drivers/ptp/ptp_clock.c     |  4 ++++
 drivers/ptp/ptp_vclock.c    |  5 -----
 include/linux/posix-clock.h | 10 ++++++++++
 kernel/time/posix-clock.c   | 11 ++++++++---
 4 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/drivers/ptp/ptp_clock.c b/drivers/ptp/ptp_clock.c
index 67f53ab4d..e75796662 100644
--- a/drivers/ptp/ptp_clock.c
+++ b/drivers/ptp/ptp_clock.c
@@ -19,6 +19,7 @@
 #include <linux/debugfs.h>
 #include <linux/xarray.h>
 #include <uapi/linux/sched/types.h>
+#include <linux/lockdep.h>
 
 #include "ptp_private.h"
 
@@ -449,6 +450,9 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock_info *info,
 	dev_set_name(&ptp->dev, "ptp%d", ptp->index);
 
 	/* Create a posix clock and link it to the device. */
+	posix_clock_init(&ptp->clock);
+	if (ptp->is_virtual_clock)
+		lockdep_set_subclass(&ptp->clock.rwsem, PTP_LOCK_VIRTUAL);
 	err = posix_clock_register(&ptp->clock, &ptp->dev);
 	if (err) {
 		if (ptp->pps_source)
diff --git a/drivers/ptp/ptp_vclock.c b/drivers/ptp/ptp_vclock.c
index e9cf4da3e..5cb7ccea6 100644
--- a/drivers/ptp/ptp_vclock.c
+++ b/drivers/ptp/ptp_vclock.c
@@ -192,10 +192,6 @@ static long ptp_vclock_refresh(struct ptp_clock_info *ptp)
 	return PTP_VCLOCK_REFRESH_INTERVAL;
 }
 
-static void ptp_vclock_set_subclass(struct ptp_clock *ptp)
-{
-	lockdep_set_subclass(&ptp->clock.rwsem, PTP_LOCK_VIRTUAL);
-}
 
 static const struct ptp_clock_info ptp_vclock_info = {
 	.owner		= THIS_MODULE,
@@ -259,7 +255,6 @@ struct ptp_vclock *ptp_vclock_register(struct ptp_clock *pclock)
 		goto free_vclock;
 	}
 
-	ptp_vclock_set_subclass(vclock->clock);
 
 	/* The initial sample predates registration; refresh without more delay. */
 	ptp_schedule_worker(vclock->clock, 0);
diff --git a/include/linux/posix-clock.h b/include/linux/posix-clock.h
index a500d3160..d5cae81cd 100644
--- a/include/linux/posix-clock.h
+++ b/include/linux/posix-clock.h
@@ -113,6 +113,16 @@ struct posix_clock_context {
 	void *private_clkdata;
 };
 
+/**
+ * posix_clock_init() - initialize a posix_clock structure
+ * @clk:   Pointer to the clock to initialize
+ *
+ * Initializes the internal state of @clk prior to registration. Callers may
+ * adjust lockdep annotations on @clk->rwsem after this call and before
+ * calling posix_clock_register().
+ */
+void posix_clock_init(struct posix_clock *clk);
+
 /**
  * posix_clock_register() - register a new clock
  * @clk:   Pointer to the clock. Caller must provide 'ops' field
diff --git a/kernel/time/posix-clock.c b/kernel/time/posix-clock.c
index 0874a668d..8ef233de7 100644
--- a/kernel/time/posix-clock.c
+++ b/kernel/time/posix-clock.c
@@ -157,13 +157,18 @@ static const struct file_operations posix_clock_file_operations = {
 	.release	= posix_clock_release,
 };
 
+void posix_clock_init(struct posix_clock *clk)
+{
+	init_rwsem(&clk->rwsem);
+	cdev_init(&clk->cdev, &posix_clock_file_operations);
+	clk->zombie = false;
+}
+EXPORT_SYMBOL_GPL(posix_clock_init);
+
 int posix_clock_register(struct posix_clock *clk, struct device *dev)
 {
 	int err;
 
-	init_rwsem(&clk->rwsem);
-
-	cdev_init(&clk->cdev, &posix_clock_file_operations);
 	/* cdev_device_add() can expose the cdev before it returns. */
 	clk->cdev.owner = clk->ops.owner;
 	clk->dev = dev;
-- 
2.56.1

