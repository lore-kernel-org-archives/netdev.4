Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595461;
	b=5k8c1OCpZQQsN6fB7KqWtC+9KaLZ3zAZTLtqCL4NymJT6PJ5ceEePT2RmUDPXf9y//ty
	 elOdlzUIs9So4gyDON772iN/dWneGkO6kxs+1FcpUVWO/Y2YIBXRQPOVR/6+OfDzzSUsB
	 fplVg7ezaijNwRbPmSO32wDHxbkiZRarKu00Y4BfCazj3G41QKHER9JQK02E6l9glf3Gb
	 iaMUVhriPbLVocOLeOOdGZJ6JkDE4AeaRBDZT6OCIyYjwG1J0nETtK6CUHiKpXAQaC6KQ
	 0LpVLA2xY2eIPSQROQ4l85k5AHEPAzea2CseY4CTYOzg5biDhGad9fuvPdSAz0vsMnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=wCNHEmFQbW5b7Vlo8gaspFpoLHm4XO/dVygdwHuqhFQ=;
	b=udFKHZt6BZ8kyQJEym0WmYfDAgUSpird3KtN0EYhtXTjR/itJyBHdUr0mo8nFYOAoR4q
	 EmCLBITnxnGGZnibTlvGC/g472xMotkzUfCIyv8SwLybdvK/iWRcOAxn7Ts/SGr5bdCo+
	 DB6Xm52nr1+RFdyRCzbV3aIZEXvKJn+uw4zeGZGQ6l7ufoj78zAfHYkUORXX6xVVY718U
	 fVNi7hMo6gTICl5mxO4m7ydFYdMjNOkRSeIWPuIq7kF1uIwQrlIOmQJESJF6yCwtzWdw+
	 C7d/VHxkQu2Q5B2czKuMjrT27LKGeJbQRhlo5caNrKNYc4l5267QIF5NRRrd0xk0qIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=coSjFv1O;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEE8606A33E
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEE8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=coSjFv1O
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-67dadb25d08so1156213d50.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 14:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595460; x=1797200260; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wCNHEmFQbW5b7Vlo8gaspFpoLHm4XO/dVygdwHuqhFQ=;
        b=coSjFv1OXVRRlYKZ+Owx0ijYew5R6WDB9k4u4xArLQQFP5v8lZ888o5kjlORObnQ5P
         U6gUaOqJ/ucbnnYDJ2BtVDtEWQh+sMh//zMC80D5FOyiguahMYTjXzUpfB5dWq7ILIeY
         4u+i8sGmfKLE/h6dJ7eEd2ciyp2Khey2pM9WM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595460; x=1797200260;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wCNHEmFQbW5b7Vlo8gaspFpoLHm4XO/dVygdwHuqhFQ=;
        b=E0uxcsw5JPQIFGitvHBxfulkXWjSzMyyF7j0cLhdjgCi1waT727/4tIWMhmQiV8MBr
         tBa/BCg+DE66hpM0sPUoJ1Z9DMZ2atgrLXbTUyhwlfHNYcqlVNyT0eUeRfshhqzjAcu5
         pkOwmIVlD2MwibgjoglUCiLV1jo4KLxrngN1bfiDoR7FZnkSze0M2ODCz3ioU/CSHg56
         dq4X+qnypnadNsWW72KhXm8PMZvRs6u5GMZKOlvmnJMCRRPPNiuTbSEGr4SgOY5aFTlv
         b3KP498jcL722mVmqrL58LXYPxTVwvKItrXge8FvC5vQE1CUgWSw6ylMGeypP9BYcwhq
         rG5w==
X-Forwarded-Encrypted: i=1; AL+hErHR4aZ6qeM1r2FxaVIAOxXyOYCdJkRMLQ0znCZ02zazNPVarq961bDdUrCA1qwZ0iTBIchcK7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcyvSUisT4CG+j92UO8CQZJxNSMF/ZqsmeWdxtHIm9ARZQveJ5
	qQhzwxd023mKP4SScIkf5pxPlCZa057Ml+QGDUhjtWjHhuetBgLPOJwWhrS04PlmXhs=
X-Gm-Gg: AZFdTZcjN8rd6AsJnmU1fgbSp94fmMKf8g53Ld+ksyItoz529hROtRBlU8bKSD2MvKn
	Zdf/6Tu8SGXwkslZmSft9mwEUXu3L5lNMyfUtdpdYIkM5rqgK7bsaLa+GsJCNNfd2PE6YTrFa46
	MMsljiQzdXHOFMu+S4CDfDNglhGBoE041A25XHCdW2bvUOHThHNrhq5lqghKUmr0xIi+k4AlIBs
	TGan3QRrAZQEzZOW6Hxvb2stOkCS33xoztTRewm4+I9+UmKhJibwzcZlM7l2eAm7CxQwiNmCENn
	vpmjEQbhfvQy7CATJ8dBvtbhilcF+HYZoVOI3p8QBih6/p8tSbNOy+XL72as910a0cFK2pErpsU
	euBK3yc9RbZlx2BnWo6EKudkNzGHmjmXPzB3BfYlDoh+FbLDLhDcRdvmAXSQz/elUPiDdKWRHRL
	ei/GJwwgL2Rkx/MG0xrgl3X/YNykM5RW5/8Gz8DTHS7/xXu/mCo5QjijgDJ+kdD+lMvbWdxiQ3z
	2d7AmfYvqZv/eHQLTSt2BsiENlCsp2Te5DGf9IemIqBZbihGwHHRv2vXFbuySnjAQFNWYgLwctW
	P4Hasy34H3m+KMF0KPwjf378WzrC07GtU00Lm8SmLjxyEDubcXZBc7/9HciwqaLXCmNzRcJwLB9
	AL+Haq9SNbjVqgABbbmaXDdqGjXSh8ceteuV0fWSa09jn1YgT8kxTrVHchxCp1jGJ3AovihlpsZ
	OVTax2E5axIrLnR/5mx5few4gbqSDPdolWeqoStS74QOBUiQWHOAFiUNMH0hob1+hCJuwkJ/xSS
	GknlXl41qTKxqznVbTjXcM=
X-Received: by 2002:a05:690c:b91:b0:8b4:fc2d:2fbc with SMTP id 00721157ae682-8b6606521b1mr27180107b3.17.1796595459785;
        Sun, 06 Dec 2026 14:17:39 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm37824647b3.25.2026.12.06.14.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:38 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:36 -0800
Message-ID: <01b287b3d295e2589cd47fb59c814fa3dd870866.1796594604.git.chris@chrisdown.name>
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
References: <cover.1796594604.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] netconsole: give the console of each target a unique
 name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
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

The targets which netcons_torture.sh creates all register as
netcons_netcons0 in the same way. A target called cmdline5 which was
not set up by netconsole= is cut to netcons_cmdline0 as well, and that
is already the console of the first target from the command line.

That commit said that names could collide, and on its own all this
means is that /proc/consoles can't tell these consoles apart. It
becomes a real problem once something is keyed by the name. The
per-console loglevel series [0] adds /sys/class/console/<name><index>
for each console, which is also where the replay trigger for
netconsole is expected to go [1]. With that series applied on top,
enabling target_beta above prints a stack trace with

    sysfs: cannot create duplicate filename '/devices/virtual/console/netcons_target_0'

and the target is left without a directory in /sys/class/console, so
there is no way to set its loglevel.

To fix this, let's give a new target the lowest index which no other
target with the same console name has. The targets above become
netcons_target_0 and netcons_target_1. A console name shorter than 15
characters, like netcons_foo, can only belong to one target, so target
foo keeps index 0 and is still netcons_foo0.

The index is chosen when the target is created, and not when its
console is registered, so that the console keeps its name while the
target is disabled and enabled again. Choosing it means looking at
every other target. A target is on target_list or
target_cleanup_list, except while process_resume_target() has taken it
off both, which it does with dynamic_netconsole_mutex held.
make_netconsole_target() thus takes that mutex and
target_cleanup_list_lock as well as target_list_lock.

Numbering all the consoles from one counter would be simpler, but then
target foo is no longer always netcons_foo0, and target a with index
10 would show up under the same name as target a1 with index 0.

I ran into this while testing the per-console loglevel series on top
of net-next, with the two targets above. With this patch they get
different names in /proc/consoles and, with that series applied, a
directory each in /sys/class/console. With 32768 targets sharing a
console name, mkdir of one more fails with ENOSPC until one of them is
removed. The netconsole selftests still pass.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
Fixes: 0d97bae9abbe ("netconsole: register one console per target")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 65 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 63 insertions(+), 2 deletions(-)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 4b546194f717..348ae1b7decf 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -25,6 +25,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/mm.h>
+#include <linux/bitmap.h>
 #include <linux/init.h>
 #include <linux/module.h>
 #include <linux/slab.h>
@@ -1850,6 +1851,45 @@ static struct netconsole_target *find_cmdline_target(const char *name)
 	return ret;
 }
 
+/* The index of a console is a short, and printk chooses one itself when it is
+ * given a negative index, so this is how many targets can share a console
+ * name.
+ */
+#define MAX_CONSOLE_INDEXES		(SHRT_MAX + 1)
+
+static void console_indexes_in_use(struct list_head *targets, const char *name,
+				   unsigned long *in_use)
+{
+	struct netconsole_target *nt;
+
+	list_for_each_entry(nt, targets, list) {
+		if (!strcmp(nt->console.name, name))
+			__set_bit(nt->console.index, in_use);
+	}
+}
+
+/* A target is on target_list or on target_cleanup_list, unless
+ * process_resume_target() is resuming it under dynamic_netconsole_mutex, so
+ * the caller holds that mutex and the locks of both lists.
+ */
+static int netconsole_free_console_index(const char *name,
+					 unsigned long *in_use)
+{
+	unsigned long index;
+
+	lockdep_assert_held(&dynamic_netconsole_mutex);
+	lockdep_assert_held(&target_cleanup_list_lock);
+	lockdep_assert_held(&target_list_lock);
+
+	console_indexes_in_use(&target_list, name, in_use);
+	console_indexes_in_use(&target_cleanup_list, name, in_use);
+	index = find_first_zero_bit(in_use, MAX_CONSOLE_INDEXES);
+	if (index == MAX_CONSOLE_INDEXES)
+		return -ENOSPC;
+
+	return index;
+}
+
 /*
  * Group operations and type for netconsole_subsys.
  */
@@ -1858,7 +1898,9 @@ static struct config_group *make_netconsole_target(struct config_group *group,
 						   const char *name)
 {
 	struct netconsole_target *nt;
+	unsigned long *in_use;
 	unsigned long flags;
+	int index;
 
 	/* Checking if a target by this name was created at boot time.  If so,
 	 * attach a configfs entry to that target.  This enables dynamic
@@ -1877,16 +1919,35 @@ static struct config_group *make_netconsole_target(struct config_group *group,
 	if (!nt)
 		return ERR_PTR(-ENOMEM);
 
+	in_use = bitmap_zalloc(MAX_CONSOLE_INDEXES, GFP_KERNEL);
+	if (!in_use) {
+		kfree(nt);
+		return ERR_PTR(-ENOMEM);
+	}
+
 	/* Initialize the config_group member */
 	init_target_config_group(nt, name);
-	/* The index stays 0, printk shows the console as netcons_<name>0 */
 	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
 		 name);
 
 	/* Adding, but it is disabled */
+	dynamic_netconsole_mutex_lock();
+	mutex_lock(&target_cleanup_list_lock);
 	spin_lock_irqsave(&target_list_lock, flags);
-	list_add(&nt->list, &target_list);
+	index = netconsole_free_console_index(nt->console.name, in_use);
+	if (index >= 0) {
+		nt->console.index = index;
+		list_add(&nt->list, &target_list);
+	}
 	spin_unlock_irqrestore(&target_list_lock, flags);
+	mutex_unlock(&target_cleanup_list_lock);
+	dynamic_netconsole_mutex_unlock();
+	bitmap_free(in_use);
+
+	if (index < 0) {
+		config_group_put(&nt->group);
+		return ERR_PTR(index);
+	}
 
 	return &nt->group;
 }
-- 
2.56.1

