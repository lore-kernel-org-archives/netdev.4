Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938756;
	b=t5UD4SeU1VFtPiBQPlKwHiYHCfPrBwmEvG5S5QITuD4aiYOrxdpJcfpEVP06a9JZSOJ4
	 gMHpPsVNx/z34se001/o/xJrBVHDw939acSxnTL6P00OWhvZ1IY+wz6sTT/ZU+9snx+Na
	 VtKgQFsy+7mwoqlB4x6YE5DGAXXgdniXnQ6JYWbyUn0ZknJG1zbm1kt6Bma2HXKUlUtIe
	 aLeeo6aNNQ1RroluXuJyN+25sOW957W2Od4snMqfZ0j1piMQZNXWtzEDOC9i9dUNAaJo3
	 omqsg40eR1QHgZInXB7u1+QQKDTXRk0TaGxlX3athrBDtKbT0kE84GosygXS9BN4xMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bce0Qru/Zx+0U/8OF1R+0mMTD4Hu7go9HK+KjHSG5uQ=;
	b=VEIwGyvlR084F258KE2BJkVCiaUq4PXFnZjJVKU3r3fUWXXJEYMNCj7+jhTbC/uSHjYO
	 aJGMA2OQVPWZCnFumTVdBf3D6rGIUM75n3ULiovm00n/yxY2JVmIoGu7cqgR56OQRZbyv
	 me3Tt+Oz13FEVZPh8bWWRSdbEUSM2vXXCos/Cgukxa9OvmcG2ZmqW16qsFLKTByirjjIo
	 8e2DRz5jbHLeEzbWEkvVahHVGCTIYqPhULzM0G77WMxfz8cDg5kkZZnvcOR4U3LcCNBX/
	 7Wk9Pj+xtiF/0BAW9zgEeNMHX82yaVjh6Y7Pc+TZ8543HTevaBflvy5ibmCvxHYrsYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvSLZdcU;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCE8606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCE8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvSLZdcU
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso400013a91.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 03:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938755; x=1798543555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bce0Qru/Zx+0U/8OF1R+0mMTD4Hu7go9HK+KjHSG5uQ=;
        b=FvSLZdcUV30salyUgDwIwNuuAIdRTYhP2rI5NvHgKJDtOz3AUEor7enOzDTdA/63Ot
         4hlI1QHFkn775d1xZbc+NQIqeLVvJL8gW+qJUQOV6+VV8NrpL4Y90eKASuARTDiZ5Wrm
         QOgbIem9MjVYnsyjHgb0jdUbRcsGBZFVi3b4GwXXMicuM/P96X0+XBF+Y6C0eIPh3D3u
         YDuCxHZjhrlZCNZjjxWvxf8JrQdD2E7vD7coXbvt2RNmUX5NAM7npTJvMcgp4kFDO4MI
         kfTv/UY5TMLIOF7+B6JCJIqjNazvcd4W41eSeuY9p20wDGZYO3xVpVhISDF5loM8blf4
         EPag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938755; x=1798543555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bce0Qru/Zx+0U/8OF1R+0mMTD4Hu7go9HK+KjHSG5uQ=;
        b=uwnuy6OkSwpyQrDMhs/eioN/kBnIOYfHj7zXSJigVt0C42lUXhv51qCCKnjyWJ379r
         J6SS/7YTozXGgW1mIYyxJKVv7GrEclumqEd77MT2jQF1ocdbFgolVU5be7hP8QxBlzcW
         3VGgccfCkEiErpAoIbpSE3LxIpUuxBXLpt4Mh8VBaZLv7+DxM+U7APboUBVIi/ByJg7t
         +HpTTWE7qdmkz8FarjCF+e0D0iVGRVOgWbh5qWHZAW4uEAn2qq51MrZnzYizkiIDZ+jo
         PdQ/96y41U3z2puoQ0tfCtv7dcqdgtVU7qy9hz0pCrB/+q+MHrPpu8INZ+oWA1Ub1fmp
         mShQ==
X-Forwarded-Encrypted: i=1; AL+hErHSRXMH8aLdoVBDTBd38m5z54PegqWYa0iRQtS+MA1yVqPyC7izokEfdk4X+PO8zhbSb98cDbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uETBXF2Abv9BJGN6qC3GfYFIEO+wxT8MTM//5456Ik8dGAl5mRp
	RiS9AdB/4BDaaKAq8tQGHCXKXTFL0t+9mTF4M6P9YHk5Yg+9tGkcZVk=
X-Gm-Gg: AZFdTZfp7tbj8UWEjia6YX5gXuNa0EXp4Nug3t0Xja6/jpxEW5Mmos2ZbEpUX142WyN
	1peZiHKrsjNU52lWZNrvAwQ5pd7QaOFkgRgG6GBnnLNYZYGkwVm47UZfSDTK3KloNiZzv7IHFf3
	e/vXbE7YGm+U2RsAKKPAKeg2n/kfvKDKsTf88QAhWwdgNhOkzNkSjmX0nBCX9LZjUbQhy1JTOS3
	VJL02zWVxv5q0r5UWnOQUS/7bqEQjGH2OzsAh+JDYGiPWSLHQMQor3jNLkdW1pzz/ChtRG6qPH3
	0z7evW5bzcA6nXzCWFulxN8Zmdm2Kpl/onWICWbX6QWcP/+Km0M5uGTJGQmzyBTAdYY/ae7g3OB
	4pSufKzEX4+RP01/xnxbh0jYY77l6gAAVhtzcffvXsEnkfQD97ZYNEjeJOq4FzS7BbovsO0BvVl
	P+B45XcpS8zMQ6TSI6cEGrVtVUbqFEVJq0ccDFhZm3RZ4GujQHaNDpC82G18blW0RNQvpqjsr5Y
	7cS3syFR1vWfbwR7zE+KCtENOua+sSkwcMkGW9JbVsv88vENeRA81aLjOlIStpS4VKll7K6AgLX
	KfqRrhMZMWwTodhZUG1MEfYLlFHCgaNk0fhd/ua820EUi90PIgARmPB+N/DhU+aXAic8bbTOq0k
	55URpYmxD9Tim0/EGVqjJBhG2VagCvIAIUz8=
X-Received: by 2002:a17:90b:48c1:b0:3bb:7f37:afe4 with SMTP id 98e67ed59e1d1-3bbbb9d8712mr1449920a91.57.1797938755161;
        Tue, 22 Dec 2026 03:25:55 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm770384a91.11.2026.12.22.03.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:25:54 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Liu Haijun <haijun.liu@mediatek.com>,
	Ricardo Martinez <ricardo.martinez@linux.intel.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: wwan: t7xx: reject a link id that is already in use
Date: Tue, 22 Dec 2026 19:25:48 +0800
Message-ID: <rc-900-20261212-vc-506-5d9325cacaae@gmail.com>
X-Mailer: git-send-email 2.50.1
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

t7xx_ccmni_wwan_newlink() stores the new link in ctlb->ccmni_inst[if_id]
without checking whether another link already owns that slot, and
neither the WWAN core nor rtnetlink rejects a duplicate
IFLA_WWAN_LINK_ID. After a user with CAP_NET_ADMIN adds a link with the
id of an existing one, t7xx_ccmni_wwan_dellink() for the older link hits
its WARN_ON() and returns without unregister_netdevice(), on "ip link
del" and in wwan_unregister_ops() at removal alike. That netdev is never
unregistered, and after PCI remove or unbind its open, stop and xmit
callbacks dereference ctlb, which devres has freed.

Return -EBUSY when the slot is in use and fill the slot only after
register_netdevice() has succeeded, as iosm does. Today a failed
registration leaves the slot pointing into the netdev that rtnetlink
frees right away, where the RX path (and, for ids 0 and 1, the modem
state callbacks) can still reach it, and the new check would then
report that id as busy for good. t7xx_ccmni_wwan_dellink() already
clears the slot, so a deleted id can be reused.

Fixes: 05d19bf500f8 ("net: wwan: t7xx: Add WWAN network interface")
Cc: stable@vger.kernel.org # needs commit 905fe0845bb2 ("net: wwan: t7xx: Fix napi rx poll issue")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_WWAN=m, CONFIG_MTK_T7XX=m (object only, no new warnings).
Not runtime-tested.
The path needs CAP_NET_ADMIN to add a wwan link whose id is already in use (e.g. linkid 0 while the default link exists); the use-after-free then needs root PCI remove/unbind, rmmod or physical removal of the modem.
Found by our LLM-integrated static analysis tool under development.

 drivers/net/wwan/t7xx/t7xx_netdev.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_netdev.c b/drivers/net/wwan/t7xx/t7xx_netdev.c
index ddafc11..3da0171 100644
--- a/drivers/net/wwan/t7xx/t7xx_netdev.c
+++ b/drivers/net/wwan/t7xx/t7xx_netdev.c
@@ -297,17 +297,20 @@ static int t7xx_ccmni_wwan_newlink(void *ctxt, struct net_device *dev, u32 if_id
 	if (if_id >= ARRAY_SIZE(ctlb->ccmni_inst))
 		return -EINVAL;
 
+	if (ctlb->ccmni_inst[if_id])
+		return -EBUSY;
+
 	ccmni = wwan_netdev_drvpriv(dev);
 	ccmni->index = if_id;
 	ccmni->ctlb = ctlb;
 	ccmni->dev = dev;
 	atomic_set(&ccmni->usage, 0);
-	WRITE_ONCE(ctlb->ccmni_inst[if_id], ccmni);
 
 	ret = register_netdevice(dev);
 	if (ret)
 		return ret;
 
+	WRITE_ONCE(ctlb->ccmni_inst[if_id], ccmni);
 	netif_device_attach(dev);
 	return 0;
 }

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
