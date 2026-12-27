Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394265;
	b=S9te4Mxv1sipIcUS/y1xuJWiKDpdaE7z1MuZRsr64rMHETUH6mhBGEqS5Al5I4s5DONE
	 ZuhqxQaucd4O6+aA/kPUYv3djD8ROBMpYTFgZdYisrxhh1fwASiJw8e1sWJ1vjEqgir4i
	 aAPyATrNr8NDXcY6QKuJEZbEuwX4B7zVm7o3C8+rYRuu7265gJ7czmR6uWwaLX2K7KSo2
	 ohJU74do+USbb5yoomRzRWG5Vrdi6cFzuUUZuyP56wL/RAgAxi9z3uYanrZzkwjuwoY/u
	 +3TS9jSEwyN5uSrtt3tiVBtzKNozARVEvlRzHQrQQW/ef3xr+Y1rWjtXSQKAEUwZv+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zADBJFGTFXf4LEwb6YlVt0dBeyZxvlQxDBzmmJ8xqKQ=;
	b=nQRxtx5wkjH3bHWwa2WIV6R/bAVGPjtL1XOVIvTyRl6FVPOO6bnoRCN+3k5MBBW8fghy
	 r/l85fu9t5i5knyDojKOTGqhU0MroKc352WYy+GaKaHG4adEtKDPgUfKmK4ZJeNncX+zc
	 VNpLT0t/FbavIZ3KHAo6BC+rHAOzAfPstfr1VxCloXcS3pjq78PT5cwIvsbWR2VUBZR0r
	 woep7fD3RPJKu4oJ+yuV9xV31lqODsj3Q1aJsjqN3p3Xb3OIc2LS7SyB7YqsmkrB12Dfi
	 z5MLrY+PRShht+F4iCEhfTShUHfPX4DfUvjnC1osffYrw6mGfkpWwsQm+wC+YII8OMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WS6z2dVf;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD65606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 17:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WS6z2dVf
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d03109f4cso692713eec.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 09:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394264; x=1798999064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zADBJFGTFXf4LEwb6YlVt0dBeyZxvlQxDBzmmJ8xqKQ=;
        b=WS6z2dVfMHtHe3z0sQAAyAjMiX2cUW39Xxn1woRkpDLOqpZgqjKvAmriZ3MBPoTWte
         ByktuaxMuchbjUrUjTU2g0XKWD9zTg96YKJb+5KFzfTUQrdyKeAsSqYCDzenDDYqnqxf
         2zo2VZfQv+gu2eXli0McgVfUvqY0do+5Xk06PfD2LljY0Fy4egnAsORuYnojr3+TAohl
         PUD4LAuclJFmxkybWp6hLMapei72c/8JBfHwRmyBKcu8nyRdZV8d0XZF6TWKhMlDbDOX
         U0RG3QWNVcdL+j79ULtqM1cQZfv7y4+Y035OYYbLovY3dxb5QOyvPA0QOXnr5NeOGlNw
         UP3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394264; x=1798999064;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zADBJFGTFXf4LEwb6YlVt0dBeyZxvlQxDBzmmJ8xqKQ=;
        b=bkhOY3pds/x3mGd0y9+TKm4QjtzZbkSMVuNogLHH5Kpaay96Plv6SyH6PuTw/AQNkK
         MsY4TM3V8VC+rRvzfGK3B9syFpVIxROTBMufV9kNDmH0bwKVbrURkl5H4qpdXWAmAU5K
         ejoE8Qq7Zh5cyThlrYP5gcPrpTgI6kjYBxJay7Eh6mPBrDeudo35m/Md9vG+ZjTLxUWg
         prr6y8Ep+pxtLbCNwYtNTb+D3KvPlGd5+7vkegrKhPRpSctkCIHxzc8oKxyb2RPoPwLt
         fm6Q6ww+t7+M93iTcxS/Q9uybU5TLVLftp0s3nHzsMG4dprXKOw5CM0YePnnWVgTmOzh
         1n2g==
X-Forwarded-Encrypted: i=1; AL+hErF0dzqHAuCab6tuFXLwTSh+fhWweHue6TYcUz9RLBimFrujj3QzomAs7yOKESAlgV4E0LaMLmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJbrlHjI9K2xyyRfjM0cVxKdrvqawYcPxVLRpnx32obBdqbDqV
	fiTxhSLkAkF2LZFTZ1eMb+ctqwbxq2hSLgD4WzAzQAC/HqW3CapTElKV
X-Gm-Gg: AZFdTZd9qnvYdyQeb9pI2FXpJSBZPx/C3ezgwte4j6oYuNr0Q4r26iFa0P/4UArAfkc
	tYz963c3cSiutOSywercfI29beFBpKFKpijp9zMWACzzEGV+HPV0OK4GN26wbuuH8CGvXiayh6r
	tywQb4p+2BPvyGfSHF15/6f36L7GvJhBGmteJhZeN8VxozvBJXFhsCj4AzPG2UT/Pb8AQ1zuUht
	ZfhJPxZpcLid52UTqF5EOU3nCm6xHr7ZTHZMue/iMnXlWbjy/1JFEadhzI0tyvxXvwu3K8V+HDd
	6/skfntO+OuideQBPVEXDxvOhv9mWylVnqmQE35SBz5zZikijqCbO1JlmAHCZHrix+KAgwe9b5L
	KqhwunxUnOt/OGTYxYTK3bPHKzMcy4CqfqFqDgxjwtJ6JCDWeocXgzTaq6nB6vH+g5MILbiVeHi
	4v85Sx1RnZkTw3e9YLpmSwjL3IE4nVady+jH2nEV5NIXLbZg+J/XuRpC7Xal1JJ+/LkVYHXBqt6
	Hpm5ktjS+0jZvSqBYbw50hDri9V6xKoVQl/iDASwvU6vmI+f4FpBWX4crwux2xQW2jxOMuRUaQq
	K//pjnPjkVVw1KMVcGmnRwxBP7IrpEulMZI0fZdfaIB1R6gvHzMq/Er3UsPucW3mqfVc0fNDenN
	25AZaZ7SOUWV8wGXnLYRKQl/DzW9dg1f0HzcP0jXBIcXXLMqWFwcmnyc=
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr25632849eec.21.1798394263373;
        Sun, 27 Dec 2026 09:57:43 -0800 (PST)
Received: from codespaces-3819c9.mimvmn1ww3huhhjmzljqefhnig.rx.internal.cloudapp.net ([4.240.39.199])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm28187259eec.13.2026.12.27.09.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:57:43 -0800 (PST)
From: V Sowbaranic Raj <industriessnic@gmail.com>
To: kuba@kernel.org,
	jiri@resnulli.us,
	netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	syzbot+8fb4b0e16d738d3e9dd8@syzkaller.appspotmail.com,
	V Sowbaranic Raj <industriessnic@gmail.com>
Subject: [PATCH net] netdevsim: fix deadlock in nsim_dev_health_break_write()
Date: Sun, 27 Dec 2026 17:57:36 +0000
Message-ID: <20261227175736.14720-1-industriessnic@gmail.com>
X-Mailer: git-send-email 2.56.0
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

nsim_dev_health_break_write() runs with an active debugfs file reference
held by full_proxy_write() and calls devlink_health_report(), which
acquires devlink->lock for auto_dump and auto_recover. Concurrently,
nsim_dev_health_exit() is called with devlink->lock already held (e.g.
from devlink_reload() or nsim_drv_remove()) and blocks in
debugfs_remove_recursive() waiting for active debugfs users to drain,
causing an AB-BA deadlock.

Add devl_health_report() for callers that already hold devlink->lock,
and use devl_trylock() in nsim_dev_health_break_write() so writers back
off with -EBUSY instead of blocking when devlink->lock is held.

Fixes: c90005b5f75c ("devlink: Hold the instance lock in health callbacks")
Reported-by: syzbot+8fb4b0e16d738d3e9dd8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8fb4b0e16d738d3e9dd8
Signed-off-by: V Sowbaranic Raj <industriessnic@gmail.com>
---
Notes:
- Compile-tested with: make W=1 net/devlink/health.o drivers/net/netdevsim/health.o
  (not allyesconfig/allmodconfig).
- Not runtime-tested with the syzbot reproducer because email #syz test is
  temporarily disabled (https://github.com/google/syzkaller/issues/8122).
- devl_health_report() is added to avoid self-deadlock when calling
  devl_trylock() in nsim_dev_health_break_write(); feedback is welcome if
  you prefer a different approach rather than adding devl_health_report()
  for netdevsim.
- AI assistance (Gemini) was used to help diagnose the deadlock and draft
  the patch and commit message; I reviewed the changes and ran the build test.

 drivers/net/netdevsim/health.c | 15 ++++++++++++---
 include/net/devlink.h          |  2 ++
 net/devlink/health.c           | 32 ++++++++++++++++++++++++++------
 3 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/drivers/net/netdevsim/health.c b/drivers/net/netdevsim/health.c
index 3bd0e7a48..a9e1b30fd 100644
--- a/drivers/net/netdevsim/health.c
+++ b/drivers/net/netdevsim/health.c
@@ -146,9 +146,14 @@ static ssize_t nsim_dev_health_break_write(struct file *file,
 {
 	struct nsim_dev_health *health = file->private_data;
 	struct nsim_dev_dummy_reporter_ctx ctx;
+	struct nsim_dev *nsim_dev;
+	struct devlink *devlink;
 	char *break_msg;
 	int err;
 
+	nsim_dev = container_of(health, struct nsim_dev, health);
+	devlink = priv_to_devlink(nsim_dev);
+
 	if (count == 0 || count > PAGE_SIZE)
 		return -EINVAL;
 	break_msg = memdup_user_nul(data, count);
@@ -158,10 +163,14 @@ static ssize_t nsim_dev_health_break_write(struct file *file,
 	if (break_msg[count - 1] == '\n')
 		break_msg[count - 1] = '\0';
 
-	ctx.break_msg = break_msg;
-	err = devlink_health_report(health->dummy_reporter, break_msg, &ctx);
-	if (err)
+	if (!devl_trylock(devlink)) {
+		err = -EBUSY;
 		goto out;
+	}
+
+	ctx.break_msg = break_msg;
+	err = devl_health_report(health->dummy_reporter, break_msg, &ctx);
+	devl_unlock(devlink);
 
 out:
 	kfree(break_msg);
diff --git a/include/net/devlink.h b/include/net/devlink.h
index 98bdde4f7..59f2ade22 100644
--- a/include/net/devlink.h
+++ b/include/net/devlink.h
@@ -2083,6 +2083,8 @@ devlink_health_reporter_destroy(struct devlink_health_reporter *reporter);
 
 void *
 devlink_health_reporter_priv(struct devlink_health_reporter *reporter);
+int devl_health_report(struct devlink_health_reporter *reporter,
+		       const char *msg, void *priv_ctx);
 int devlink_health_report(struct devlink_health_reporter *reporter,
 			  const char *msg, void *priv_ctx);
 void
diff --git a/net/devlink/health.c b/net/devlink/health.c
index 8ce6cd399..cf0fa5ef0 100644
--- a/net/devlink/health.c
+++ b/net/devlink/health.c
@@ -652,8 +652,9 @@ devlink_health_recover_abort(struct devlink_health_reporter *reporter,
 	return false;
 }
 
-int devlink_health_report(struct devlink_health_reporter *reporter,
-			  const char *msg, void *priv_ctx)
+static int __devlink_health_report(struct devlink_health_reporter *reporter,
+				   const char *msg, void *priv_ctx,
+				   bool lock)
 {
 	enum devlink_health_reporter_state prev_health_state;
 	struct devlink *devlink = reporter->devlink;
@@ -677,21 +678,40 @@ int devlink_health_report(struct devlink_health_reporter *reporter,
 	}
 
 	if (reporter->auto_dump) {
-		devl_lock(devlink);
+		if (lock)
+			devl_lock(devlink);
 		/* store current dump of current error, for later analysis */
 		devlink_health_do_dump(reporter, priv_ctx, NULL);
-		devl_unlock(devlink);
+		if (lock)
+			devl_unlock(devlink);
 	}
 
 	if (!reporter->auto_recover)
 		return 0;
 
-	devl_lock(devlink);
+	if (lock)
+		devl_lock(devlink);
 	ret = devlink_health_reporter_recover(reporter, priv_ctx, NULL);
-	devl_unlock(devlink);
+	if (lock)
+		devl_unlock(devlink);
 
 	return ret;
 }
+
+int devl_health_report(struct devlink_health_reporter *reporter,
+		       const char *msg, void *priv_ctx)
+{
+	devl_assert_locked(reporter->devlink);
+
+	return __devlink_health_report(reporter, msg, priv_ctx, false);
+}
+EXPORT_SYMBOL_GPL(devl_health_report);
+
+int devlink_health_report(struct devlink_health_reporter *reporter,
+			  const char *msg, void *priv_ctx)
+{
+	return __devlink_health_report(reporter, msg, priv_ctx, true);
+}
 EXPORT_SYMBOL_GPL(devlink_health_report);
 
 void
-- 
2.56.0

