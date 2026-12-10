Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876884;
	b=NlfPKxQxbo6t8A/wNZnxyMws8+XODS3mi3zPCItfgFHjdzyMn0xDVs6BXRf6BX+nnH17
	 zNGq/JfViH+gHU9yeaMGnkFWP9diQjwvtFfTxASEw2EJmEYA9xLgORYX+uwqKbD1i7HEJ
	 CY2Hi4uxQkbtszlCUTb1n0+CEVHOVzWijNYAC1zAT1kDVvEOliBk8NDhWNUNAxiG1QrMa
	 dtU/K9eXJPFee5bJZelEuFOyHRZh92RK6uCA9p5FUh/bja79OKYPHL5YgCfWk22CKKS3K
	 tbl9sMNwm6VL01/fdGkPb3gGxf0v0Vwl7lwdQE9BWnJibfVJef3csCwR4kYoxSIEnwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UyP9R6q7y7xu1nP/REftuhJPQjRYY4f62+5hE2FVUlU=;
	b=lB8FnE60Jbt1fxDJ8A01cP+cGY7tqkgasNJfBEvHqDDES/ER8zE+Wsym+AbUycueIi5C
	 gKO1RYOSlJ/yaQKIz6BVBfO0rD4UOXdSSlMVJoDV0wBLNgaAtw5s59QNbhygoSxP9AQBW
	 JjK9jJ64Q0u8Y15Hf/0i7/s4iU40XzKArl8hZqAYcGTi4RPNOh3fEbBFf8s8yPeWbWbah
	 FlzD3WkGbbCdy6N9gkDHj+7eAh0nl+BaVvq80FprtIZ/OFxFL+4GO64e9dO1vxkADswnl
	 7yph9F4bvVZuk5ocUSiwT6MjE18gti07EmffRTIoRAkdlmwTqMZ20tSNDb0pxVcJjAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWDGHERI;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD883606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD883606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWDGHERI
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso973642b3a.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 20:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796876883; x=1797481683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UyP9R6q7y7xu1nP/REftuhJPQjRYY4f62+5hE2FVUlU=;
        b=kWDGHERIezbh6K2gS/9qDpq5Git1c8PbXFoDjqKkPkVnl+Edj87/uQO36ZfAK0Kli9
         jtvAs7zML0IjvbGS2JVczrrxxLMucRdSvwgE6dXFAeBWhBpXAU/m52nCF7Kvo6E91dH2
         Cv81aLrL2VhlS8vTfo84/YDz3DfWyBZZNdbtJ2UH8lTHCypJVm+QNMu29glsZCr1SuQ2
         aQ5BYCkyY6CHhSZEFGytyXC5HN3NaKUVv/WMy37fc4O75rGYcEx7V+IZzMP660BPEc3d
         exbSbxrY6+SOCZUpRLiZhcnRijXcwzCRG6MZA9ykDOXPfcoPYylEXtKovmLmikt2qZ3m
         UgbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876883; x=1797481683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UyP9R6q7y7xu1nP/REftuhJPQjRYY4f62+5hE2FVUlU=;
        b=BTkYDnOQOp+mOKd5pBwFOBy0NqNetJdvvbc/4YmfSGtJjRwoWcUA04NWyAxyFRi1fs
         QmOsao0TJPCZ0egUNqpVb0OCR21QFUvWsvaRKr3MdzSx4unXznwqythMA5FwH1/uoPLV
         SwiXpYZSnwSRTmm0gmhzUG7e+6IsNTXRFzfNvPCb+lfbo34/Pa22RO19EPa7T7FF0Vqp
         oorKa8vQeNsBf/cBwYlFtDZAcBj0UdVN8Qy09ULYk4SA3Xap+bTYRuVuQpBMcVWoe2xc
         +9YULIs1NBOAM+pdeg9v81Pf5VVbTtju611TZ2gveDR5hyLodYBLFM+dGOSJQ29BX0A8
         wcuQ==
X-Gm-Message-State: AB4q+uGC2KpCAOhCqvRTS4iph3p+0MdSmWEsAS1zNA8HK2y4sz4eu/dE
	n8Ne1M6g2Xo04AQHFo2pgWUelpSMz8YPyOuY1bCw/doFqDOpL65j6OZby6R8i4HI0dA=
X-Gm-Gg: AZFdTZcswER/j1D2st5PuToULIpwKglxCxAONqRamy0tAeQTDdK52X9/I97sc8qrINt
	AE1FxtwwI57Jde7WiwPY9XuSpBFW1nU9f5gro3nYsYUA1AkDC7Wvj8PhdnP6xRjigtMV1CU8OB5
	NW7TvipOy0Z0pAgWYA6vWicyZ1gdmXLD3GkfrvpoJdCDLnetCSYWS4Ayd0U1ZH2LJjY+UIBXqzU
	XAGGLd6d5hIjVpoEdCNeBULJoCe1Qy3l30QpkOHaL2K1sZG9pSPAjgWHic99xIeV8eoqVKotCR0
	CmkjqsvzT7iGR7n87dLxY3x5oULTvN9UgRkEPOXZUXDAWSB5GWgalpwYtcr6RL47DoRIYf9AUmm
	x6inVAr1ENkOTJQobtTG9VHzrgY+eeshOyYhoi2uS+Oj9AQJcO54D7JYwF+DGV2LSYU7INrc9y9
	hTJS1IRzl4c2BnlcL8cJ3FRF/vcGm06Y0iMeNUSD/S/TRqOrxVwl4OK8j06rt2Gl0rd2yQ7qspC
	Nv18OD46lQQ3CRo8VzI8llILBWSuziKdqm6A9d1kG4qdO8/bs8yIdBE2ieM+F+jAyEloJGEuJOU
	aPstQi+jImZGz66in5AG/gIzaZjdwl00CuTWN8S8scSh4JwkF74NlTg+a7iqS6ylCBOFJeBC13k
	mutXPOszNIzPvMmETGi9EWK5TVX0=
X-Received: by 2002:a05:6a00:22ca:b0:8e2:384f:3144 with SMTP id d2e1a72fcca58-8e4f94a92d5mr4508465b3a.15.1796876882945;
        Wed, 09 Dec 2026 20:28:02 -0800 (PST)
Received: from wr5220g5.labs.lenovo.com (n11212048147.netvigator.com. [112.120.48.147])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcf01sm2917785b3a.2.2026.12.09.20.27.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:28:02 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>,
	Paul Fertser <fercerpav@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	xuyq21@lenovo.com,
	lvsr1@lenovo.com,
	stable@vger.kernel.org
Subject: [PATCH net 0/1] net/ncsi: hold the command skb across the response timer
Date: Thu, 10 Dec 2026 12:27:55 +0800
Message-ID: <20261210042756.3044177-1-xuyuqiabc@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi Linux kernel maintainers,

We found an issue in net/ncsi/ncsi-cmd.c. It is a NULL pointer
dereference in the NCSI command TX path.

ncsi_xmit_cmd() arms the one-second response timer before handing the
command skb to dev_queue_xmit(). The timeout handler can run in between
and ncsi_free_request() then clears nr->cmd, so the second read of
nr->cmd can be NULL and __dev_queue_xmit() dereferences it while
reading skb->dev.

We observed this on an NCSI shared port. The window was widened to
about 2.4 seconds by downstream audit logging and an i3c log storm
blocking the serial console. Upstream does not have those prints, so
the window there is smaller.

Patch 1/1 takes the skb reference into a local variable before arming
the timer and passes that reference down. The request's own reference
is still released by ncsi_free_request(), so the reference counting
stays balanced.

The change only touches ncsi_xmit_cmd() and is independent of the
in-flight net/ncsi response validation series, which changes
ncsi-rsp.c. The patch carries a Fixes tag for 6389eaa7fa9c and is
marked for stable.

We tested the fix on ARCH=um with a small self-test that forces the
timeout in the window. With the fix the self-test passes; with the
original double read the same test panics in __dev_queue_xmit(). The
self-test is included below.

---- details below ----

Bug details:

ncsi_xmit_cmd() does:

	nr->enabled = true;
	mod_timer(&nr->timer, jiffies + 1 * HZ);

	skb_get(nr->cmd);
	ret = dev_queue_xmit(nr->cmd);

ncsi_request_timeout() calls ncsi_free_request(), which sets nr->cmd to
NULL and drops the reference it holds. skb_get() keeps the skb object
alive but does not protect the nr->cmd field, so the second read can
return NULL. __dev_queue_xmit() then reads skb->dev from that pointer.

The fix reads nr->cmd once into a local variable and takes the
reference before arming the timer:

	skb = nr->cmd;
	skb_get(skb);

	nr->enabled = true;
	mod_timer(&nr->timer, jiffies + 1 * HZ);

	ret = dev_queue_xmit(skb);

The same code is present in mainline. The log below is from the kernel
where we observed it:

----BEGIN crash log----
<1>[ 1949.664440] Unable to handle kernel NULL pointer dereference at virtual address 0000000000000010
<1>[ 1949.680319]   ESR = 0x0000000096000005
<1>[ 1949.695158]   EC = 0x25: DABT (current EL), IL = 32 bits
<1>[ 1949.709952]   FSC = 0x05: level 1 translation fault
<0>[ 1949.761428] Internal error: Oops: 0000000096000005 [#1] PREEMPT SMP
<4>[ 1949.774830] CPU: 0 PID: 19088 Comm: kworker/0:2 Not tainted 6.6.106-dirty-931b0f371-g931b0f3712bd-dirty #1
<4>[ 1949.774840] Hardware name: AST2700-EVB (DT)
<4>[ 1949.774845] Workqueue: events ncsi_dev_work
<4>[ 1949.812575] pc : __dev_queue_xmit+0x40/0xd00
<4>[ 1949.817353] lr : ncsi_xmit_cmd+0x230/0x350
<4>[ 1949.825631] x29: ffffffc084af3bf0 x28: 0000000000000000 x27: 0000000000000000
<4>[ 1949.833610] x26: 0000000000000000 x25: 000000000000000e x24: 0000000000000007
<4>[ 1949.841591] x23: 0000000000000000 x22: ffffff8004e83cc2 x21: 0000000000000000
<4>[ 1949.849569] x20: ffffff8004d8afe0 x19: 0000000000000000 x18: ffffffc082023990
<4>[ 1949.857548] x17: 00000000000005dc x16: 0000000000000000 x15: 0069469262fa6c00
<4>[ 1949.865526] x14: 000000000000009e x13: ffffffc080dd9ac0 x12: 0000000000005152
<4>[ 1949.873505] x11: 00000000000000c0 x10: 0000000000000ac0 x9 : ffffffc080d7ca68
<4>[ 1949.881484] x8 : ffffff800f0e28a0 x7 : ffffffbffc735000 x6 : 0000000000000001
<4>[ 1949.889460] x5 : 0000000000000000 x4 : 0000000000000000 x3 : 0000000000000000
<4>[ 1949.897437] x2 : 0000000000000000 x1 : 00000000fffffff4 x0 : 0000000000000000
<4>[ 1949.905415] Call trace:
<4>[ 1949.908144]  __dev_queue_xmit+0x40/0xd00
<4>[ 1949.912524]  ncsi_xmit_cmd+0x230/0x350
<4>[ 1949.916711]  ncsi_suspend_channel+0x1b0/0x2c8
<4>[ 1949.921579]  ncsi_dev_work+0x158/0x628
<4>[ 1949.925765]  process_one_work+0x194/0x410
<4>[ 1949.930244]  worker_thread+0x2b0/0x3e8
<4>[ 1949.934432]  kthread+0x114/0x120
<4>[ 1949.938026]  ret_from_fork+0x10/0x20
<0>[ 1949.942023] Code: f9002fe2 d2800002 12800161 b90027e1 (f9400815)
<4>[ 1949.948823] ---[ end trace 0000000000000000 ]---
----END crash log-----

The window is only a few instructions upstream, so a user-space
reproducer cannot widen it reliably. The PoC below adds a test hook
right before dev_queue_xmit() that calls ncsi_free_request(). Apply the
small diff and add ncsi_selftest.c to net/ncsi/:

----BEGIN poc.diff----
diff --git a/net/ncsi/Kconfig b/net/ncsi/Kconfig
index ea1dd32b6..28b92422c 100644
--- a/net/ncsi/Kconfig
+++ b/net/ncsi/Kconfig
@@ -11,6 +11,11 @@ config NET_NCSI
 	  support. Enable this only if your system connects to a network
 	  device via NCSI and the ethernet driver you're using supports
 	  the protocol explicitly.
+config NET_NCSI_SELFTEST
+	bool "NCSI self-test"
+	depends on NET_NCSI
+	help
+	  Run a boot-time self-test of the NCSI command path.
 config NCSI_OEM_CMD_GET_MAC
 	bool "Get NCSI OEM MAC Address"
 	depends on NET_NCSI
diff --git a/net/ncsi/Makefile b/net/ncsi/Makefile
index e205f3bf1..4ab17a39b 100644
--- a/net/ncsi/Makefile
+++ b/net/ncsi/Makefile
@@ -3,3 +3,4 @@
 # Makefile for NCSI API
 #
 obj-$(CONFIG_NET_NCSI) += ncsi-cmd.o ncsi-rsp.o ncsi-aen.o ncsi-manage.o ncsi-netlink.o
+obj-$(CONFIG_NET_NCSI_SELFTEST) += ncsi_selftest.o
diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
index 09a957987..6ef03e910 100644
--- a/net/ncsi/ncsi-cmd.c
+++ b/net/ncsi/ncsi-cmd.c
@@ -18,6 +18,10 @@
 #include "internal.h"
 #include "ncsi-pkt.h"
 
+#ifdef CONFIG_NET_NCSI_SELFTEST
+extern void (*ncsi_xmit_selftest_hook)(struct ncsi_request *nr);
+#endif
+
 static const int padding_bytes = 26;
 
 u32 ncsi_calculate_checksum(unsigned char *data, int len)
@@ -404,6 +408,10 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	mod_timer(&nr->timer, jiffies + 1 * HZ);
 
 	/* Send NCSI packet */
+#ifdef CONFIG_NET_NCSI_SELFTEST
+	if (ncsi_xmit_selftest_hook)
+		ncsi_xmit_selftest_hook(nr);
+#endif
 	ret = dev_queue_xmit(skb);
 	if (ret < 0) {
 		ncsi_free_request(nr);
----END poc.diff----

----BEGIN poc.c----
// SPDX-License-Identifier: GPL-2.0-only
/*
 * Temporary NCSI command path self-test.
 */

#include <linux/init.h>
#include <linux/kernel.h>
#include <linux/etherdevice.h>
#include <linux/netdevice.h>
#include <linux/skbuff.h>
#include <linux/timer.h>

#include <net/ncsi.h>

#include "internal.h"
#include "ncsi-pkt.h"

static int ncsi_selftest_xmit_count;
static int ncsi_selftest_hook_count;
static struct ncsi_request *ncsi_selftest_nr;
void (*ncsi_xmit_selftest_hook)(struct ncsi_request *nr);

static netdev_tx_t ncsi_selftest_xmit(struct sk_buff *skb,
				      struct net_device *dev)
{
	ncsi_selftest_xmit_count++;
	dev_kfree_skb(skb);
	return NETDEV_TX_OK;
}

static const struct net_device_ops ncsi_selftest_netdev_ops = {
	.ndo_start_xmit = ncsi_selftest_xmit,
};

static void ncsi_selftest_timer(struct timer_list *t)
{
}

static void ncsi_selftest_hook(struct ncsi_request *nr)
{
	ncsi_selftest_hook_count++;
	ncsi_selftest_nr = nr;
	ncsi_free_request(nr);
}

static int __init ncsi_selftest_init(void)
{
	struct ncsi_dev_priv *ndp;
	struct ncsi_cmd_arg nca = {};
	struct net_device *dev;
	int ret, i;

	dev = alloc_etherdev(0);
	if (!dev)
		return -ENOMEM;
	dev->netdev_ops = &ncsi_selftest_netdev_ops;
	ret = register_netdev(dev);
	if (ret) {
		free_netdev(dev);
		return ret;
	}
	ret = dev_open(dev, NULL);
	if (ret)
		goto out_unregister;
	netif_carrier_on(dev);

	ndp = kzalloc(sizeof(*ndp), GFP_KERNEL);
	if (!ndp) {
		ret = -ENOMEM;
		goto out_close;
	}
	spin_lock_init(&ndp->lock);
	ndp->ndev.dev = dev;
	ndp->request_id = NCSI_REQ_START_IDX;
	for (i = 0; i < ARRAY_SIZE(ndp->requests); i++) {
		ndp->requests[i].id = i;
		ndp->requests[i].ndp = ndp;
		timer_setup(&ndp->requests[i].timer, ncsi_selftest_timer, 0);
	}

	nca.ndp = ndp;
	nca.type = NCSI_PKT_CMD_SP;
	ncsi_xmit_selftest_hook = ncsi_selftest_hook;

	ret = ncsi_xmit_cmd(&nca);
	if (ret)
		pr_err("ncsi-selftest: FAIL ret=%d\n", ret);
	else if (ncsi_selftest_hook_count != 1 ||
		 ncsi_selftest_xmit_count != 1 ||
		 !ncsi_selftest_nr || ncsi_selftest_nr->cmd ||
		 ncsi_selftest_nr->used)
		pr_err("ncsi-selftest: FAIL hook=%d xmit=%d cmd=%px used=%d\n",
		       ncsi_selftest_hook_count, ncsi_selftest_xmit_count,
		       ncsi_selftest_nr ? ncsi_selftest_nr->cmd : NULL,
		       ncsi_selftest_nr ? ncsi_selftest_nr->used : -1);
	else
		pr_info("ncsi-selftest: PASS hook=%d xmit=%d\n",
			ncsi_selftest_hook_count, ncsi_selftest_xmit_count);

	ncsi_xmit_selftest_hook = NULL;
	for (i = 0; i < ARRAY_SIZE(ndp->requests); i++)
		if (ndp->requests[i].used)
			ncsi_free_request(&ndp->requests[i]);
	kfree(ndp);
out_close:
	dev_close(dev);
out_unregister:
	unregister_netdev(dev);
	free_netdev(dev);
	return 0;
}
late_initcall(ncsi_selftest_init);
----END poc.c----

With the fix:
  ncsi-selftest: PASS hook=1 xmit=1

With the fix reverted (negative control, UML):
  RIP: __dev_queue_xmit+0x1b/0x5f8
  RDI: 0000000000000000
  Kernel panic - not syncing: Segfault with no mm

Best regards,
Yuqi Xu

Yuqi Xu (1):
  net/ncsi: hold the command skb across the response timer

 net/ncsi/ncsi-cmd.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

base-commit: f19082084d60cac532a1be84a9a1d95fadc5416f
-- 
2.43.0

