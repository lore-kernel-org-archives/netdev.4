Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363865;
	b=3VZrn6sGRemDntBXKY4noOSyrvUYKtZwKzCQN1RXqeY8DEquqEOxoootsZiM91+Js28j
	 HWDBOfbjRj0NPrtGjol0Zl4w908JqVru8ERpZVFj4ULpBDZE/ylMDKUbG+I0CSUMt0qKh
	 2TdvszniWaRDqmnWfCGbFrBRjUjvN3km3gQbC2PZd2Ygn2fUai0knQ70ZKJPKD/wwr+dx
	 kDYGWaxz0IO0tfJed9fLx4+zMglHXDR4HY1RgRFCN+BuygMjfKxl6exP4nxpAMpPDpmQy
	 6NiU8DFjX4Eb8xeRm/JHkygCSDGB4Wb3yh/lRLbQvLGeQdVbZyvKH5W+D4ONwRgHrbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=4LYgaLFftgc1AKd0fjF6FsUqg/isjn13IJzQ9k8lipA=;
	b=OL3d5u0Ei+rYfZbNb9kcsHiRZL8+OT8aDWlllNmCUbZxJP+l7bZEVJLG6933ouyFyEnC
	 0C/gUpe6jBaE803QSdZ2S7J1QINSmnvPY9xz9X6KfxVsdvRWAYQc0mT7pjT6Z1dLAPy75
	 ZtofDIo7M+fFyYBR+IOcwODYNSTjK3sLtciRt9Ub7vu0ViNf+Nc2lHBXug0jxjoHJrtT1
	 et0ERbTosQCNCeszLmWOKfBwCs7kJzRP7p+SxjlD+D3f4s5LXE1HH8VatC5A6nn53gObA
	 9WM8OMuCPGg/tL1BQTT56RKenAD41RBQWxeUZz4eAQ0NqH417Ftz2qoa+7lTCBCVPkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qVrb10M7;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC266606A33D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC266606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qVrb10M7
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so11721335e9.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363863; x=1797968663; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4LYgaLFftgc1AKd0fjF6FsUqg/isjn13IJzQ9k8lipA=;
        b=qVrb10M7lGsmdB7ippexB4Rm2wk5ar2asPMMj6XlWT7VBJRTMeOjScT5hjrUERRgwu
         IAmMbf/n4BQ8JyfpKDDaRpnTfWoQlON6OCF37DAMiQbgApit1DnMLX53yGDj7Jl7egaN
         MLgGP7nEyrJIXuTx5LgF9bZ/dLy718PHq+c3Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363863; x=1797968663;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4LYgaLFftgc1AKd0fjF6FsUqg/isjn13IJzQ9k8lipA=;
        b=VL9PZ0Yfi+7ylYL+JsUqR1bHrS65N+EjNu2l7NJ9Uza43pAkH2PIfp9E/7CaVhib69
         w0+dr527zW7GNsCYDxF7B6WgrOTPov3N8u4xdFVz2Oh3Kipb7CRKUP9urzXpPzQwcdKX
         huHUW4WmoFLQDJcX/OwwF8U2Qm4DoPDjGjYVbeqVitqqFs3kIuM546BX8Wjs/EPVo8zN
         JuDNGAjJBSwehz2I1Lmng5mepqmgAGAC2xbRUhXdoFYS/Vwcqu8Of4xSnvWAzSU4Fm/M
         pJbDA4HoNyNPxRCDrJgquZr8lFUg+vqShTVap3+4kA6dRtRx1PUhcfxN3K94WG4L1S6b
         OB/Q==
X-Forwarded-Encrypted: i=1; AL+hErHS8RlWAu66IZ7WSahOn7lly1HKSLEDDvhvj2aHRBQe1n2NgI66VH5ntdps5wwAA9A+gqAi9ss=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjOimElKBehZpHvGzbe8XwvMFNAygTQ8zU9lWl71POwpOz637e
	dkltXQXbY1rjFjsOnWLxH9dINPfO9+Rji9sb14a5p0gVshz6WaEP3lFryV9tmqLlRXU=
X-Gm-Gg: AZFdTZcnWHjJFvClfgMe7cZW9sNrm5cSNtjYl05NpIX9gCgzGt4Nfqa+jehrrYEZ3Y4
	JiLnSAuM4rI7kJCPsyGKroA23tIzvUV0QIX3c3ppRJbyka6hO5NjZfETyzxqVOIX2iLGL8mLOjk
	WF1T+ttbdFN0dcLFerjpU/uDM4pXME1zvyt5PLCN0RH92awrHsBUyJA55HJuh6Dq7GDSR2kh8fs
	QdgNU6C2oNVOpVjDVk0azSLnT0HX6QDnRqXz1dm5eUFReB6ciO/o7y3kbUFj40Yy/Pnb0u7ii8u
	AUGCDgpcD1ON+eOee88jFAIrFUJWuQOBINy8dRoYfjEKNWRYQxQZAbFkknXwSRiFLbkRe9lLwgu
	/eazETfybh2+IFMQIwpBz9uE8HgARpgJKAWV0aDpBDuVYK9qJkXP5ICX3mUkbaVpOLzhfO5EDTt
	frGtUM1E4MkKKuuc0ITMk83fBKs9shCc+QrbK57HmPSEgxyBOPVs6nTmwk0U2eMok4m9eEhr7cG
	aXkJhrzdhFaD8CTlpuYDwEZLGyWs0T87Bii8y+33BYSdYvJiyABzlK16xWJ21mjKsniRtkocHDQ
	ddMwLo47mj8AYca8bDRJ7yfmgX9RHYuwpBcp3Ys0hhBEgmCvFxudFys5VByLyrECXvNe+Z0m1Qu
	HgmdVdRUFQXThLwfDy9fQHDRPGXLqHNsIjV98h2DPCl4GWhR+i9RXWBm/HvHu+1avGr7vgB1/3f
	onwKT0TN3TlHGmEluJHDLzK9NjmPlXQtX2ZotrIkyZaljCAZQZkgs+qETvVuOU2N/RYAa/eCdpK
	wO4V5PmRuNf4KGz/jgMMU/nYvcoh0E4yq8QB5FIcjcRoVg44i1GmqczPh9pq6X2WA==
X-Received: by 2002:a05:600c:3e8d:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd936aa2e3mr458665e9.9.1797363862679;
        Tue, 15 Dec 2026 11:44:22 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm514640f8f.21.2026.12.15.11.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:22 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:19 +0000
Message-ID: <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 1/4] netconsole: give the console of each target a
 unique name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Since commit 0d97bae9abbe ("netconsole: register one console per
target") the console of a target is called netcons_<target name>. Only
15 characters of that fit in the name of a console and a target made
through configfs always has index 0, so targets whose names start with
the same seven characters get consoles with the same name and index.
For example, with targets called target_alpha and target_beta:

    # grep netcons /proc/consoles
    netcons_target_0     -W- (E  N   )
    netcons_target_0     -W- (E  N   )

This becomes a real problem once something is keyed by the name. The
per-console loglevel series [0] adds /sys/class/console/<name><index>
for each console, which is also where the replay trigger for
netconsole is expected to go [1]. With that series applied, enabling
target_beta prints a stack trace with

    sysfs: cannot create duplicate filename '/devices/virtual/console/netcons_target_0'

and the target gets no directory there, so its loglevel can't be set.

The name of a console can only ever hold part of the target name, so
let's leave the target name out of it. Every console is now called
netcons_, and its index comes from an IDA which all targets share. The
targets above become netcons_0 and netcons_1 and, with that series
applied, get a directory each in /sys/class/console. The targets from
netconsole= are created first, so cmdline<N> still has index N.

The index is allocated when the target is created, so the console keeps
its name if the target is disabled and enabled again.

A target's console can no longer be guessed from the target's name, so
the next patch shows it in configfs.

The netconsole selftests still pass.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
Fixes: 0d97bae9abbe ("netconsole: register one console per target")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 4b546194f717..54b70ff256c6 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -44,6 +44,7 @@
 #include <linux/configfs.h>
 #include <linux/etherdevice.h>
 #include <linux/hex.h>
+#include <linux/idr.h>
 #include <linux/u64_stats_sync.h>
 #include <linux/utsname.h>
 #include <linux/rtnetlink.h>
@@ -124,6 +125,8 @@ static DEFINE_MUTEX(target_cleanup_list_lock);
 
 static struct workqueue_struct *netconsole_wq;
 
+static DEFINE_IDA(console_index_ida);
+
 struct netconsole_target_stats  {
 	u64_stats_t xmit_drop_count;
 	u64_stats_t enomem_count;
@@ -731,10 +734,19 @@ out_unlock:
 static struct netconsole_target *alloc_and_init(void)
 {
 	struct netconsole_target *nt;
+	int index;
 
 	nt = kzalloc_obj(*nt);
 	if (!nt)
-		return nt;
+		return ERR_PTR(-ENOMEM);
+
+	index = ida_alloc_max(&console_index_ida, SHRT_MAX, GFP_KERNEL);
+	if (index < 0) {
+		kfree(nt);
+		return ERR_PTR(index);
+	}
+	strscpy(nt->console.name, "netcons_");
+	nt->console.index = index;
 
 	if (IS_ENABLED(CONFIG_NETCONSOLE_EXTENDED_LOG))
 		nt->extended = true;
@@ -1811,6 +1823,7 @@ static void netconsole_target_release(struct config_item *item)
 	struct netconsole_target *nt = to_target(item);
 
 	kfree(rcu_access_pointer(nt->userdata));
+	ida_free(&console_index_ida, nt->console.index);
 	kfree(nt);
 }
 
@@ -1874,14 +1887,11 @@ static struct config_group *make_netconsole_target(struct config_group *group,
 	}
 
 	nt = alloc_and_init();
-	if (!nt)
-		return ERR_PTR(-ENOMEM);
+	if (IS_ERR(nt))
+		return ERR_CAST(nt);
 
 	/* Initialize the config_group member */
 	init_target_config_group(nt, name);
-	/* The index stays 0, printk shows the console as netcons_<name>0 */
-	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
-		 name);
 
 	/* Adding, but it is disabled */
 	spin_lock_irqsave(&target_list_lock, flags);
@@ -2729,10 +2739,8 @@ static struct netconsole_target *alloc_param_target(char *target_config,
 	int err;
 
 	nt = alloc_and_init();
-	if (!nt) {
-		err = -ENOMEM;
-		goto fail;
-	}
+	if (IS_ERR(nt))
+		return nt;
 
 	if (*target_config == '+') {
 		nt->extended = true;
@@ -2772,14 +2780,12 @@ static struct netconsole_target *alloc_param_target(char *target_config,
 			 */
 			goto fail;
 	}
-	/* netcons_cmdline<N> does not fit, printk shows the index after it */
-	strscpy(nt->console.name, "netcons_" NETCONSOLE_PARAM_TARGET_PREFIX);
-	nt->console.index = cmdline_count;
 	populate_configfs_item(nt, cmdline_count);
 
 	return nt;
 
 fail:
+	ida_free(&console_index_ida, nt->console.index);
 	kfree(nt);
 	return ERR_PTR(err);
 }
@@ -2795,6 +2801,7 @@ static void free_param_target(struct netconsole_target *nt)
 #ifdef	CONFIG_NETCONSOLE_DYNAMIC
 	kfree(rcu_access_pointer(nt->userdata));
 #endif
+	ida_free(&console_index_ida, nt->console.index);
 	kfree(nt);
 }
 
-- 
2.56.1

