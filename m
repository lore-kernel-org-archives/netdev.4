Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610177;
	b=3eFH3svYeA+PnK3l4i6cFEbjOPHXIN1ApVZSYV+sdQvp8T76Mn682J+lcqcS2s+sSDql
	 9lX0cPkcej2AQwAGGBu6UN3VyUrLPceQ9soT5i060NPpdIsKT4rFlkssY8kJAbpQdYT3j
	 horQ4wM1rEyv1Z+Hfka9OG3IHGRHtbRE2gETsCC2hzFAh8EWUrJvovW4vg+0F9EeR3YkG
	 NR+Hmt0L36Wni82a9GkaUtN0Ax2DT8mu/QFasHd4j3RO2/IABrzw1cJLex/BqbsgL/P5+
	 70a0nBVXzoKA88kAtdJdaiRflAwnnHXHEghJTkSlGfPueIX8Q6cdtlk5nnFH06+g7Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610177;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WthWZCCmzldn3PCmwhaajKH6CR1McjVHaPNuGNAika4=;
	b=Qd4LCuK/PegrbFYsrDba0eJk7L0ZC7lQdFY5BXxjthzSokTARAYhpbQPIHdcAvWXRpNy
	 Iht7rmepPL7Yaqi/dkdLTjNwOqXWBSAzD8JtYLdUOtTHD1ETzogHvXL2pTzK5ypdaUnPr
	 9Jy/cgwNpdxUivdX5i1RC3bNNGMF5TXB5WQ9NheHk8GgjdxpKlAp8xkolfqddqSWC6KF8
	 86q9PGKYhTsb8dcLLiwMaZYQ1OZeur7LEEX6BClIuak+JGUnNKt3g/Sxenu1nNgJH/LfN
	 /zAxejX4uo1S7O3O/vF7wcbgCmMyocrs0izsdKJYaUt60/5w9yHH86BF1buik5zVmog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=CDDy7avd;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3548606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3548606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=CDDy7avd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=CDDy7avduuFNAuFNLV624YRexFxooUjVvCeniKR+RDSU5yz7RGajRp4AptT4DgM5c3VWjVFKM+YPB
	 yltVzKIBx9SeXUsNQwJSg/zVcJVCBrbSk/0p/fnQM4NYGAaCJ8qSsgEc2I+8w0nWRww8nU8qwvTnf7
	 m54oQpRg0gE5kufE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b16187c99c-55bac;
	Mon, 07 Dec 2026 10:22:52 +0800 (CST)
X-RM-TRANSID:2ee86b16187c99c-55bac
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from debian.localdomain (unknown[39.144.156.219])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b16187a796-e938c;
	Mon, 07 Dec 2026 10:22:52 +0800 (CST)
X-RM-TRANSID:2ee56b16187a796-e938c
From: caoping@cmss.chinamobile.com
To: netdev@vger.kernel.org
Cc: kuba@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	idosch@nvidia.com,
	rahul.priolkar@asu.edu,
	yotam.gi@gmail.com
Subject: [PATCH net] netdevsim: serialize psample enable and disable
Date: Sun,  6 Dec 2026 18:22:50 -0800
Message-ID: <20261207022250.1198354-1-caoping@cmss.chinamobile.com>
X-Mailer: git-send-email 2.47.3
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

From: Caoping <caoping@cmss.chinamobile.com>

nsim_dev_psample_enable() and nsim_dev_psample_disable() run from debugfs
writes. Neither takes a lock, and both act on is_active and the
psample->group reference:

	if (psample->is_active)
		return -EBUSY;
	psample->group = psample_group_get(devlink_net(devlink),
					   psample->group_num);
	schedule_delayed_work(&psample->psample_dw, delay);
	psample->is_active = true;

disable() clears the flag, cancels the work and drops the reference, with
no lock either.

Two enable() calls that both read is_active == false each take a
reference, but only one pointer is kept, so a later disable() drops one
of them and the other is leaked. Two disable() calls that both read
is_active == true each call psample_group_put() for the same reference,
so the refcount is dropped twice for a single enable.

psample_group_get() and psample_group_put() update the refcount under
psample_groups_lock, so the refcount itself is safe. What is not atomic
is the netdevsim state transition and the reference taken or dropped
along with it. I add a per-device mutex to both handlers, so the state
check and the reference it guards cannot be split by another writer.
Holding the lock across cancel_delayed_work_sync() keeps enable() from
arming the work while disable() is cancelling it.

nsim_dev_psample_exit() still drops the reference without taking the
lock. The knob is created with debugfs_create_file(), which wraps the
write in debugfs_file_get()/put(), so debugfs_remove_recursive() returns
only after any in-flight writer has finished. When it returns, no writer
can be running. The delayed work is cancelled before the put, inside the
existing is_active check, and the work never takes the mutex, so the
put cannot race it either.

Rahul Priolkar reported the reference imbalance and the resulting
use-after-free on netdev. I reproduced the leak on
v7.4-rc4 with two kernels that differ only in this file. Two threads,
pinned to different CPUs, write "1" to
/sys/kernel/debug/netdevsim/netdevsim1/psample/enable at the same time;
then the knob is written "0" once. The refcount is read back through the
psample generic-netlink GET_GROUP dump, and nothing else uses the group:

  unfixed kernel: 20 references after 500 rounds, 72 after 2000, and the
  count never comes back to 0
  patched kernel: 0 after 2000 rounds

A second enable() that is serialized behind the first still returns
-EBUSY, and a second disable() returns -EINVAL, on both kernels. I did
not reproduce the KASAN use-after-free, because those kernels were built
without KASAN.

Fixes: a8700c3dd0a48 ("netdevsim: Add dummy psample implementation")
Reported-by: Rahul Priolkar <rahul.priolkar@asu.edu>
Link: https://lore.kernel.org/all/6b119c46.be2e0958.18ba9b.19f8@mx.google.com/
Cc: <stable+noautosel@kernel.org> # netdevsim is a test harness, it's never loaded on production systems
Signed-off-by: Caoping <caoping@cmss.chinamobile.com>
---
 drivers/net/netdevsim/psample.c | 42 ++++++++++++++++++++++++++-------
 1 file changed, 34 insertions(+), 8 deletions(-)

diff --git a/drivers/net/netdevsim/psample.c b/drivers/net/netdevsim/psample.c
index 1e71c3da4def..9403e721e5cc 100644
--- a/drivers/net/netdevsim/psample.c
+++ b/drivers/net/netdevsim/psample.c
@@ -6,6 +6,7 @@
 #include <linux/etherdevice.h>
 #include <linux/inet.h>
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/random.h>
 #include <linux/slab.h>
 #include <net/devlink.h>
@@ -21,6 +22,11 @@
 #define NSIM_PSAMPLE_L4_DATA_LEN	100
 
 struct nsim_dev_psample {
+	/* Serializes enable/disable so that psample_group_get() and
+	 * psample_group_put() stay paired, and protects group/is_active
+	 * against concurrent debugfs writers.
+	 */
+	struct mutex lock;
 	struct delayed_work psample_dw;
 	struct dentry *ddir;
 	struct psample_group *group;
@@ -135,37 +141,51 @@ static int nsim_dev_psample_enable(struct nsim_dev *nsim_dev)
 	struct nsim_dev_psample *psample = nsim_dev->psample;
 	struct devlink *devlink;
 	unsigned long delay;
+	int err = 0;
 
-	if (psample->is_active)
-		return -EBUSY;
+	mutex_lock(&psample->lock);
+	if (psample->is_active) {
+		err = -EBUSY;
+		goto out_unlock;
+	}
 
 	devlink = priv_to_devlink(nsim_dev);
 	psample->group = psample_group_get(devlink_net(devlink),
 					   psample->group_num);
-	if (!psample->group)
-		return -EINVAL;
+	if (!psample->group) {
+		err = -EINVAL;
+		goto out_unlock;
+	}
 
 	delay = msecs_to_jiffies(NSIM_PSAMPLE_REPORT_INTERVAL_MS);
 	schedule_delayed_work(&psample->psample_dw, delay);
 
 	psample->is_active = true;
 
-	return 0;
+out_unlock:
+	mutex_unlock(&psample->lock);
+	return err;
 }
 
 static int nsim_dev_psample_disable(struct nsim_dev *nsim_dev)
 {
 	struct nsim_dev_psample *psample = nsim_dev->psample;
+	int err = 0;
 
-	if (!psample->is_active)
-		return -EINVAL;
+	mutex_lock(&psample->lock);
+	if (!psample->is_active) {
+		err = -EINVAL;
+		goto out_unlock;
+	}
 
 	psample->is_active = false;
 
 	cancel_delayed_work_sync(&psample->psample_dw);
 	psample_group_put(psample->group);
 
-	return 0;
+out_unlock:
+	mutex_unlock(&psample->lock);
+	return err;
 }
 
 static ssize_t nsim_dev_psample_enable_write(struct file *file,
@@ -205,6 +225,7 @@ int nsim_dev_psample_init(struct nsim_dev *nsim_dev)
 		return -ENOMEM;
 	nsim_dev->psample = psample;
 
+	mutex_init(&psample->lock);
 	INIT_DELAYED_WORK(&psample->psample_dw, nsim_dev_psample_report_work);
 
 	psample->ddir = debugfs_create_dir("psample", nsim_dev->ddir);
@@ -257,6 +278,11 @@ int nsim_dev_psample_init(struct nsim_dev *nsim_dev)
 void nsim_dev_psample_exit(struct nsim_dev *nsim_dev)
 {
 	debugfs_remove_recursive(nsim_dev->psample->ddir);
+	/* The knob is gone and debugfs_remove_recursive() has waited for
+	 * in-flight writers, so drop the reference without taking the lock.
+	 * Do not take it before the removal above: that would deadlock with
+	 * a writer that is already inside the handler.
+	 */
 	if (nsim_dev->psample->is_active) {
 		cancel_delayed_work_sync(&nsim_dev->psample->psample_dw);
 		psample_group_put(nsim_dev->psample->group);

base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.47.3



