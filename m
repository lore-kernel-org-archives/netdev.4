Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755915;
	b=xfopy6oky/XoyilJWq6irhKJbGftbMy4dkEk7RD6XCL2APN0HD2y/aRCnk1E4YZygoVz
	 uMI1RxNaSdbSP7pB4185Ud//AFJgSOHL6/DdZMRr5DqpYJMuF1zzQ7us0JclbAcrOVJRZ
	 +lF/D5FXQuxaIZWHBwA4juW1KuI5wz3lvNJTlCc+Mykt+xjLRj4Gb8VgASYK9hdiHBzM4
	 wMcMOmwMSgp7TzTbpeWUQDwA8TkwLVJnQiyP04nOJR/DUZiU1n9XQO5HpSJ3GzSsnaoXi
	 vA/P9ioHTVCADh5AnQ051GQ06Q61Ee1xWdxRBPedjkciaPmpZOyc7qnBv4nzcb/kqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lc3wtrRUEwzjfHzVs6IcZyTQwjyloKSnEX1Q6nOo/CM=;
	b=lHvGereSse4ozthXfnKuf/n2zcPWMgb9sD7XitP48eo25af8yF9A4HH9wPYW/YrB+Dm1
	 F9ZtPIKKyZI8nU8Sv4OAZ08hOTrGtG6n0LBhk5eMg9lkUYSgdIGxTSOsididSDBwX/pri
	 j4t4n7vO8HSaOgZYMH9s2VrGpXIvoGJj90/XCUQTzn2Rbi6w/TcT3lc5OU0KHloow+/k8
	 AAhldCIOOFLSMF8gH+9MJJz2OwONZSYRn6XdYdndKiUGV1ZhBq+qf0zZdaGE/zP/vxkwC
	 CbUJgsWAwANM46i3D3Z9ddqWBCtE9qMyqL/dheDaysj6St0svihfz4WU3jQMoPFl5mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ECVJTjBP;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6068606A686
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6068606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ECVJTjBP
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04bea9a93so26446585ad.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755914; x=1798360714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lc3wtrRUEwzjfHzVs6IcZyTQwjyloKSnEX1Q6nOo/CM=;
        b=ECVJTjBPR/bamyQKD0qJDwrCmRxXuP/psmXul2roPOuAbuFHwyEmIGfaAIZ3mp61jE
         3x2ySpPsAzQISyJOEzqPuqx7fClOUa6k4aRToLFJ+0IzTp6MmGmeBtnLKL3GzK9OHBWi
         pg8TnM96FbtduRqrO89N79dmB/9w0BbUFGWyBnUltq0mTEUgJMBvk+xFOCgdmfLipIyD
         hwSyKwAPP0wcbMSZXO2h/Mn3lpGqjR6pIoXQWHJeOkpQNuf1WCItdjYOlTYuILHNt/Oy
         kXeoSBgkIhaTGNOEt4CicrdgMXqWy8DsNhctTl48nulYEZ1TgYLyVOqDCXqIQ5AJNGgu
         AOCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755914; x=1798360714;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lc3wtrRUEwzjfHzVs6IcZyTQwjyloKSnEX1Q6nOo/CM=;
        b=VqV1/+ckE4jzlhh/Zl8lYaPMjRpm8E8zzKaHiZylJg5Lfe/2sRXaobzrQIqcqTCqaZ
         FJVMQ7wDH63joZz7TM5BEKRo8VR9zVCHw6HRd9IhR5T9lmHL1IzJEyUh3J0oSPeWgu+v
         zjN0KUl2veQj6gA6pUgVbckGvLTfQq2WT5jcB46pDbB3d5FuktsjCgNReLDgcjNISugC
         /G+d8m5/b34mWgbIIH3+4AvHf64YuMOOmeGLnI55dT4X84Ozhy7GdoEGjhmJQm3REU+g
         EbGWN8B15W7tFhkIqdhAERAayZayckMjaEqzIn11vCQwnlucVaGf21cyP8epTNVIc8dP
         Q9OQ==
X-Forwarded-Encrypted: i=1; AL+hErGLXtOaiki/pisPOxe4qCtaRtBwxVS02EDm20jzpno2XuaSoy0YvTwSy1PQEI5EKUsxBCxgvo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZIKQfe3wXAUaHi3Pgct2/W7yUy8mFdEoiU29qaM7V0wPBTg5e
	YYjZWF7tl01fSIb+RYtKzuUdDIneGAsVqfXawqxrOvzU9Q2iLqF5T8dvUUU8RZmlcfo=
X-Gm-Gg: AZFdTZdJEw3N7rSpiz6ZFkOcrBoyICL9GLVAN3NAPVcQ+GvxkR1CB8XdKsUWS6SQUeK
	6OQwz4ejKT1Q48GUXQsTOIhTK4uhzkqKNQvx9Fp9iFXTIamnN0S44u2CGVexklosLTqFc3+Iv8c
	p9DLBuxxc04N8HHV1h9G3IXpvIcZ/aAFu+O43en4AcIwwTz8679E4pFU2uuKQbAf6o7pGSL84Ic
	aS7RmGN63x4ck+B19eUwFhWkWp3vovDLnPj/R0fUZ/OUV0tWJoAWvh0ielBH3dS56tTYClXDJJc
	96Q3VYpWclSCpq4YF4vdYjrFUb/lfcqu3atDtnmgSUulA9oCYQr0YZdfs0IU+/LyO+oT6DMWlF5
	7fmjdhfpG3Vw6kdR9wPK6KnRmO1i3gHlSgp/4lILoSp6Lc0EgDX/BhZDlMdQZ+Sat8hmK8M37Fc
	gTSFBuNvkBiwKnlJiRYmSHykcQ1lVAPzl1Hq0lvWAnSJkG+8OZjX+TTcqVue2Qz+g+G0udCwr7o
	9NfI3ODQdXuAn/821BFTc3tBPzJw3LXRttBCYnB++UBXFnVFagAJ9w8+RG/8bcPSKfJYSxuWr0O
	UXKT/5tFhd2wttHa5v9p1/jEaTpj0XbgUOaN7rS3/gInmScP7abeOCkJs0jZQT27F446DW+VXEB
	5Q8/dcAbzytCh3J18sQYXPP1ShnScc+Cniis=
X-Received: by 2002:a17:902:c94b:b0:2f5:3a4b:e03e with SMTP id d9443c01a7336-2f58d119995mr34550455ad.51.1797755914254;
        Sun, 20 Dec 2026 00:38:34 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:34 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH net-next 2/7] net: ftgmac100: Close netdev before unregistering NC-SI device on remove
Date: Sun, 20 Dec 2026 08:38:27 +0000
Message-ID: <20261220083900.1-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083900.1-1-william@wkennington.com>
References: <20261220083900.1-1-william@wkennington.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_remove() calls ncsi_unregister_dev(priv->ndev) before
unregister_netdev(netdev) so ndp->ptype is removed from
netdev->ptype_specific before netdev_run_todo() runs. However, when
unbinding a driver whose NC-SI interface is still UP,
unregister_netdev() invokes ftgmac100_stop(), which calls
ncsi_stop_dev(priv->ndev) on the already-freed NC-SI device and triggers
a use-after-free crash.

Close the netdev and detach priv->ndev under rtnl_lock() first (and
reject concurrent ftgmac100_open() once priv->ndev is cleared), then
release rtnl_lock() before calling ncsi_unregister_dev() so
disable_work_sync(&ndp->work) cannot deadlock with ncsi_dev_work()
taking rtnl_lock() while netdev is still registered, and finally call
unregister_netdev() with netdev->ptype_specific empty. Also clear
carrier on the err_ncsi unwind path in ftgmac100_open().

Fixes: 3d5179458d22 ("net: ftgmac100: Fix crash when removing driver")

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 570f746e98c3c..8a7b6b2ea631f 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -22,6 +22,7 @@
 #include <linux/phy.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
+#include <linux/rtnetlink.h>
 #include <linux/crc32.h>
 #include <linux/if_vlan.h>
 #include <linux/of_net.h>
@@ -1599,6 +1600,9 @@ static int ftgmac100_open(struct net_device *netdev)
 	struct ftgmac100 *priv = netdev_priv(netdev);
 	int err;
 
+	if (priv->use_ncsi && !priv->ndev)
+		return -ENODEV;
+
 	/* Allocate ring buffers  */
 	err = ftgmac100_alloc_rings(priv);
 	if (err) {
@@ -1660,6 +1664,7 @@ static int ftgmac100_open(struct net_device *netdev)
 
 err_ncsi:
 	phy_stop(netdev->phydev);
+	netif_carrier_off(netdev);
 	napi_disable(&priv->napi);
 	netif_stop_queue(netdev);
 err_alloc:
@@ -1693,7 +1698,7 @@ static int ftgmac100_stop(struct net_device *netdev)
 	netif_napi_del(&priv->napi);
 	if (netdev->phydev)
 		phy_stop(netdev->phydev);
-	if (priv->use_ncsi)
+	if (priv->ndev)
 		ncsi_stop_dev(priv->ndev);
 
 	ftgmac100_stop_hw(priv);
@@ -2124,8 +2129,19 @@ static void ftgmac100_remove(struct platform_device *pdev)
 	netdev = platform_get_drvdata(pdev);
 	priv = netdev_priv(netdev);
 
-	if (priv->ndev)
-		ncsi_unregister_dev(priv->ndev);
+	if (priv->use_ncsi) {
+		struct ncsi_dev *ndev;
+
+		rtnl_lock();
+		if (netif_running(netdev))
+			dev_close(netdev);
+		ndev = priv->ndev;
+		priv->ndev = NULL;
+		rtnl_unlock();
+
+		if (ndev)
+			ncsi_unregister_dev(ndev);
+	}
 	unregister_netdev(netdev);
 
 	/* There's a small chance the reset task will have been re-queued,
-- 
2.98.0.rc2.307.g244b56dba8-goog

