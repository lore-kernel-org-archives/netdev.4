Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538477;
	b=zfri5Pk8XLYTeVe5QluFAnHNcTXsBl2MjLHXl9fK3w6D37qmJvtwIxKuQz9edBy4PwMa
	 GTSfuDESMzNCQrQKYGWt0E0MnMTMd22e9sHe7INqIzvpiC5DD1VXtubqJK4jEt2aGh6Kq
	 47XfzxMUWGcpNzFINgtT3vA9Io+tMEV+0FE8gwHODwi0EtObm4Q/UrewnQVg0Fq/AFoge
	 E2qTsU4/hSaj101OrmWy657WxJNzJUC3rdBAXuHWMKZLUHiXiatgNSIzWoTpBbHmjOZnx
	 r2pEeaBRrDpbOZR3CYuDDk/gHOPMEio/vRcEuzLqsXhD3ulkCkzPd8W3R8rXiHczR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=iGYnLrU74IqXcFFuzCQo6NN46ahC1uYKJ8mQuKL9f4M=;
	b=Q4mOcf4Nq95ibJfzU2aQuS1ooN4vBf/KCXKL3HBeUh71JwlZMxu3aTu1voPztKxkF+pt
	 KNb02wGjGG9VCH+DlOr/xsR6EH6QnvOuL/HI7G03zPol7shhphzQEB2/1hSblI/7X9LI8
	 8GpTQN4L6Xo8vPjmlDWH+datS+9qpQKoRkOHnVzE3JPzqQKNADMjMb36onzymFyQ0u9q3
	 YbHeUPJ1b4hLyJ/ytVg2cYeOmYCykFD5tu/t+9yWbjp5X15w6ClmjV5q57FGuBGq+0lXX
	 YRrkQQeG1L9ymchZUroQDZH2uRxomwlalOZxYEruc68WYdWnmSdGhdXLNFH3V65iI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TcQ1Rcb2;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9472F606A333
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9472F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TcQ1Rcb2
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc28257948so9404555e9.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797538475; x=1798143275; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iGYnLrU74IqXcFFuzCQo6NN46ahC1uYKJ8mQuKL9f4M=;
        b=TcQ1Rcb2WvNyODmeUPyHgKEv/Y5GXGpAj/qdOa656ByTG2cQOzHlwk+TzvOIRGpn+O
         VkE7HKkcQ1HxJISOFdnBcf/12x2qgrIbSZ/6GOIJ+pPmSGs/oPyi7lzJ4ybc18+28RHA
         MrTMmQum3mSMvS1VnuurrdWjSwsT14pJUk2xQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538475; x=1798143275;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iGYnLrU74IqXcFFuzCQo6NN46ahC1uYKJ8mQuKL9f4M=;
        b=s4RE35WMmcc/eZqjKbC2cLEwCyVrltrdkw+2n3Db9WMzOwpZAwJNBGVecd5p3CYmiK
         Xt5uK8gq/CZro1Ibw3KuGQjveOdrEXvt+YV9LqGbbVsNAiTSe9xznoPEt9OOOeArHrNl
         yGU8Bn0BskMicz1GvgL5mrxpYutMY7aAyYumQBWCCtevkIZ4ssuwxP5tfuWUqRrg1MMD
         38wO+efO5x+zkjM/tRxyxRKyvwX9MXzP6ZBwPwkw4Ac5ro6+WLmikdKE0GuJWSmqZXq6
         pg4VHzhf9uPaLX7GFKK2k5i/wTJucaY+LA7RL472cusA7v7rHzsRgggr5YVj545R7vaQ
         1XIw==
X-Forwarded-Encrypted: i=1; AL+hErHiFFuEDGdla6za3QZ73cKbpMKLvEzEpYYVe4rT2w+R6mHG4i0oVWM5x5/tsVENpp0liUclx2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNd+k1O2LdeXdzkj+I03sO7fDrZBXy2BiOvLRAD1pGkNRGwV5o
	5JiLC4t5GY9ebHwZ5S84qY7SV2nXoGzhYnJvpYJi35O6qXDUm1oD2DjvLkw5pE8S+6k=
X-Gm-Gg: AZFdTZeHPC4CNS8MCjVz/ijDrq3mLiwpC5Qw2P9S9SICX+Ygqskn9aIc3eJYXigdORs
	OILoCc3ckCYgmfLhLiD3hJaMsdKe8EUKxAxsGf9bkF8SHMVKI9CYzbfZTw5nR233kwNv95nZkh0
	M/hpkxgjWYuzW64khEB/ITp8PVAwdmqaIeotxDaIqph0k7bNqNC983FFzrme1sXPRIZoWFMx+Ju
	w5N+uszEJO3H6YwIQ0/x5K9S+ts7pQeU0SkfYogIuMLG9Rio/av4Bwl2ddlNosn6vloPuaSD006
	T9CWyAJq/eSMTiuSSEAQUA2gURjysJQUitHS4R/euoIkp0h4DqicS18HRmCbAtQWTkF/QvhTd87
	x8BfkLYnoEFhV5ZMZGGNy7z41ewCRq42HtStxRTT6z1tvXaOgnoL1RzEh9+PCThqlLlj3Ql4BXE
	25YiE/zpM4AKeGtvbrMaWNHlBSnlr9sjFX+ca2G7vmbR+G6Bpxr26ckKNa1PfM0StyfjdpLEwVx
	1oYx3RoFJjGvcb6jIAbj+ar8ZcH7vwqRZKBtl8fUbg9IqpTBwcnElRT0o4JHFK4K563nz6+Al0A
	IPFV/KyZC1tulUHEZnPwyUhRd98dfSp8fxvsWi+hC0x1Kq4vR9iIzxTa6Fqt+jNKE2IUOK/2exL
	QTQXD1hwotkwWKq47tZaCFDJZmHTL+qQr61Czxs7fSoQofDFG2i9b3hjeCnFUbXPiVU9PwDPNVR
	oUl4gfM/Wqow/M5F8OPXVVkHOXln12Fuhbcus2mXmGxBkeVE/Y/H07MkLSVAbTx3UJoILfiMTFU
	luPBmxAoCj+WkLqaeVLyc9x3hOEiU49hKDePotoliKZsrKPdoO0yXjQoVtzXYGk1dVTr2g=
X-Received: by 2002:a05:600c:350f:b0:4bd:971e:bdff with SMTP id 5b1f17b1804b1-4bd9e0dbe8amr55438345e9.20.1797538474743;
        Thu, 17 Dec 2026 12:14:34 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm225230385e9.0.2026.12.17.12.14.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:14:34 -0800 (PST)
Date: Thu, 17 Dec 2026 20:14:32 +0000
Message-ID: <80a1d42412778066627ab80928e6d89fe3f51321.1797538398.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next] netconsole: enable context analysis
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Gustavo Luiz Duarte <gustavold@gmail.com>,
    netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    kernel-team@meta.com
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

Andy asked in review whether __must_hold() would let the compiler catch
locking mistakes in netconsole [0]. It only does that in files built
with Clang's context analysis, so let's enable it for netconsole.

With Clang 23 netconsole.o builds without warnings at W=1, with and
without CONFIG_NETCONSOLE_DYNAMIC.

Link: https://lore.kernel.org/r/axMmKtBfzEW00KSR@ashevche-desk.local [0]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/Makefile     |  2 ++
 drivers/net/netconsole.c | 43 +++++++++++++++++++++++-----------------
 2 files changed, 27 insertions(+), 18 deletions(-)

diff --git a/drivers/net/Makefile b/drivers/net/Makefile
index 18db7d4c9aab..69e48dd37c16 100644
--- a/drivers/net/Makefile
+++ b/drivers/net/Makefile
@@ -3,6 +3,8 @@
 # Makefile for the Linux network device drivers.
 #
 
+CONTEXT_ANALYSIS_netconsole.o := y
+
 #
 # Networking Core Drivers
 #
diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 4b546194f717..1bbcd19e0e38 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -109,18 +109,19 @@ static bool netconsole_kernel_dying(void)
 	return oops_in_progress || test_taint(TAINT_DIE);
 }
 
+static DEFINE_SPINLOCK(target_list_lock);
+static DEFINE_MUTEX(target_cleanup_list_lock);
+
 /* Linked list of all configured targets */
-static LIST_HEAD(target_list);
+static struct list_head target_list __guarded_by(&target_list_lock) =
+	LIST_HEAD_INIT(target_list);
 /* target_cleanup_list is used to track targets that need to be cleaned outside
  * of target_list_lock. It should be cleaned in the same function it is
  * populated.
  */
-static LIST_HEAD(target_cleanup_list);
-
-/* This needs to be a spinlock because write_msg() cannot sleep */
-static DEFINE_SPINLOCK(target_list_lock);
-/* This needs to be a mutex because netpoll_cleanup might sleep */
-static DEFINE_MUTEX(target_cleanup_list_lock);
+static struct list_head target_cleanup_list
+	__guarded_by(&target_cleanup_list_lock) =
+	LIST_HEAD_INIT(target_cleanup_list);
 
 static struct workqueue_struct *netconsole_wq;
 
@@ -291,11 +292,13 @@ static void netconsole_target_put(struct netconsole_target *nt)
 }
 
 static void dynamic_netconsole_mutex_lock(void)
+	__acquires(&dynamic_netconsole_mutex)
 {
 	mutex_lock(&dynamic_netconsole_mutex);
 }
 
 static void dynamic_netconsole_mutex_unlock(void)
+	__releases(&dynamic_netconsole_mutex)
 {
 	mutex_unlock(&dynamic_netconsole_mutex);
 }
@@ -1474,6 +1477,7 @@ static int calc_userdata_len(struct netconsole_target *nt)
 }
 
 static int update_userdata(struct netconsole_target *nt)
+	__must_hold(&dynamic_netconsole_mutex)
 {
 	struct netcons_userdata *new = NULL;
 	struct netcons_userdata *old;
@@ -2798,6 +2802,17 @@ static void free_param_target(struct netconsole_target *nt)
 	kfree(nt);
 }
 
+static void free_param_targets(void)
+	__context_unsafe(/* callers ensure nothing else can reach target_list */)
+{
+	struct netconsole_target *nt, *tmp;
+
+	list_for_each_entry_safe(nt, tmp, &target_list, list) {
+		list_del(&nt->list);
+		free_param_target(nt);
+	}
+}
+
 /* Register the console of an enabled @nt, @flags can request CON_PRINTBUFFER.
  * If that fails, disable @nt, as it would not print anything.
  */
@@ -2849,7 +2864,7 @@ static void netconsole_unregister_console(struct netconsole_target *nt)
 static int __init init_netconsole(void)
 {
 	int err;
-	struct netconsole_target *nt, *tmp;
+	struct netconsole_target *nt;
 	unsigned int count = 0;
 	unsigned long flags;
 	char *target_config;
@@ -2905,10 +2920,7 @@ fail:
 	 * from the boot/module option exist here). Skipping the list
 	 * lock is safe here, and netpoll_cleanup() will sleep.
 	 */
-	list_for_each_entry_safe(nt, tmp, &target_list, list) {
-		list_del(&nt->list);
-		free_param_target(nt);
-	}
+	free_param_targets();
 
 	if (netconsole_wq)
 		destroy_workqueue(netconsole_wq);
@@ -2918,8 +2930,6 @@ fail:
 
 static void __exit cleanup_netconsole(void)
 {
-	struct netconsole_target *nt, *tmp;
-
 	dynamic_netconsole_exit();
 	unregister_netdevice_notifier(&netconsole_netdev_notifier);
 	flush_workqueue(netconsole_wq);
@@ -2932,10 +2942,7 @@ static void __exit cleanup_netconsole(void)
 	 * destroy them. Skipping the list lock is safe here, and
 	 * netpoll_cleanup() will sleep.
 	 */
-	list_for_each_entry_safe(nt, tmp, &target_list, list) {
-		list_del(&nt->list);
-		free_param_target(nt);
-	}
+	free_param_targets();
 
 	destroy_workqueue(netconsole_wq);
 }

base-commit: e88a6476165f448f65b13e6a849fe1ff71779c40
-- 
2.56.1

