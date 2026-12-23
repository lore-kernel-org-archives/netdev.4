Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006156;
	b=Dy1y4w4527EjdfJEQ48fklMRBvVvEGXVJsQI325Lg+pO9lXLipZumFQjLDTA5zLk5OgK
	 JYi1LvPcm1ArNyJ68u1ofgZQJpWFEXkjRsfFQuF6/Tg22nKx9+wBBxs8kbtzgK6hO+eNI
	 qVeguPkZgwTokJPDZRP2g+W8UXaNw7oiCcWYDOcCKhKZJM0xZnSfv/n8rHGoY+K8qLO1p
	 LWh5MfiX9BfZVpZdNvHvqpQpuCq4NCa0obSApL9Mm5VLqiEEM69sBqAwzAIHfRBx8tmac
	 r9Z9oAF0FcTSXU8EDeDnj3fFTJMFs4aP6L5+vWuPzxkxSJDXV4buqjn+HNiUno3pHzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=42xARV27fFsP1/4C8mkMCrigh3bxEum18uoJzozFoMM=;
	b=gG3BYXUDP7EtklVPC+nIm5XXQtok9NYoG9ucrjOmSnQX3VuqOuu01yG7Vu57aZQRpmG2
	 KPEXWj1m2hJ5OLwQwtevHohQMF12Oht6RRTOjIcGlHQuX2h8QOcFluP7DFet7yuO9+VY2
	 IuZ62tVgy2I2XNRp4rHxMKgyvC8JImSvQP37uVulPce7VrmMxeSUnNAKc1a071gyiFkrA
	 CM+wv4EYd3CaEgASzlqrZHg+9gCiXuCqqtMGL6msodrMJSiZVXru9BzrDPK5ApGvQPARR
	 V/0vOYSJLZylio1aW6TESgXiBJfKxBSwr9R+HAUrtBtNJdboW0lNb/TVC4znHLf4xNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkMWGn6V;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD901606A336
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 06:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD901606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkMWGn6V
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso386148a91.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006155; x=1798610955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=42xARV27fFsP1/4C8mkMCrigh3bxEum18uoJzozFoMM=;
        b=mkMWGn6V3c4giY3liSHpPpS47nt290eYSpJl9oFwtmBcb+fWbWKR3r8y62ArQu/CDt
         qq6bqnFFM4rdQ+Urzer1ebHKM8toaNu4mPiWfATRRNqQAanfdtKVoSo4hP0g8vJ8pH/p
         Pka4DDfGAAzMezUwI8zlhg53AQm6Qfqcs0tP6HIAqBf/28pcZTwE8aSk8uPcZMbsDqMF
         jQI7vtH4P0j/xazqsVFgD9IiO9vArocepYVbyqMIVO9IyEx+hJqx1btcT22SE3j8EsPN
         HvK1sONMwxpVGsMy8bM4zkHfJI06k/8NEfc1PQta2XxMtgtBD8kQFDf4TNs/pr8Epjcr
         fuYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006155; x=1798610955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42xARV27fFsP1/4C8mkMCrigh3bxEum18uoJzozFoMM=;
        b=mQ/E5vMdBIg8Wp0r4oKfAb7zelTgRCsMawODzsDrKCHcHfjJRCAfQjevBOu1pfHeHm
         F2vidsBG8PEJJWQHkjfNjkxlpz+ADxu3zaXOcreAXj3jtZgLiFhp1ll6hZYMaDPRpohU
         czi89H3GczQ4tcBV2bJJi5wtCMWlEQH7GYHJp1WSadIZxn9K8iRXzCWOoH0XVnxSEwhQ
         VajXY8o4AChQ41kHjyZ21C9O8E6nAwta6aXzhjcZyGy1GKg2bpkn2HZ6ZTXhhJY8mdoe
         cc8ik2jr42kjZfKdv0cjJjttHjZrJiYmBAC+c+d6rZ2WWpDclCE+i5h5pgD3OXrw05Wy
         i7WQ==
X-Gm-Message-State: AB4q+uGCW+kTEB2My4KX9+SuciEDmUT6sEGOorm2DMV/mqIa0TSGR8hu
	JOs+1Bo7SsbVqpfWYqg/5AKZwPvXHQ8PKthZIPbq2r9Mf46uuaZ/KSyx
X-Gm-Gg: AZFdTZcrJY8Pe+lDHGqOt7ym/iNNQsoz4/KfkOm2O/eCLB0BfyfKyXv9mPnhRFOTP9/
	BkW2RWEOffcuW/6rofwlywU6rAe4uEvHtUCPUArnoaR4eyb8ucRnrRUQtUWID2iyx8Qj99mHfkF
	cZOc8jTITSXEocJnb9hmpg6yc/ZfdJAw2b+tiXhJaGCjM7w7Pm3Chw9dKEmV4iUjlHVNtNvSYBt
	2ibPtIDAvgMCFMmLNqJQyVBKGauPiQhvkejBywRyeB3cPkERoBER0QTmBURc7Wnp7hSovNCDWvd
	RwVdm4F1jgajp0DY56ieaFlQz5eSvhpdstX4hFKjApPt3nV146iVjAJdgLRl1aVNrbplQ72fD7W
	62A47kUmmzzu0UjXnURs5rcU4PZqqgz29KVUqWOayTh6uoTLAVAnn0P47AcRdsjssFl9XEr8bZ4
	hUlrrUqk/W0O3JcAhDO6DzmOFOSXt4/UpAjyVXPNkmsP4d27g2yPU971KSPP448TPU3aDRpr0FO
	vgcVjUPqBUBNsZig6YxmeBXjqvuxFI6aK0DKtGKzgtCvBHBwwdEp3NZY3K14Jj3mnG5C4yYKA1R
	TqfIFC0HrjEfV/TCxJKYBiaJjvKvmGr48RROyvafZY1Tx1B7FJhy/ny786gVBQ==
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr3781304a91.10.1798006154866;
        Tue, 22 Dec 2026 22:09:14 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([188.241.6.34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm20349261a91.16.2026.12.22.22.09.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:09:14 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: ethoc: unregister netdev before tearing down NAPI and PHY
Date: Wed, 23 Dec 2026 14:09:06 +0800
Message-ID: <20261223060906.2131075-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ethoc_remove() deletes the NAPI instance, disconnects the PHY,
unregisters and frees the MDIO bus, and disables the clock before
calling unregister_netdev().

When removing an active interface, unregister_netdev() closes the
device only after those resources have already been torn down. In
particular, deleting an enabled NAPI triggers WARN_ON() on
!test_bit(NAPI_STATE_SCHED, &napi->state) in
__netif_napi_del_locked(), and concurrent SIOCGMIIREG ioctl calls in
ethoc_ioctl() can still access the freed MDIO bus until
unregister_netdev() completes.

Move unregister_netdev() ahead of tearing down NAPI, the PHY, the MDIO
bus, and the clock, matching the probe order.

Found by static analysis and manual code inspection. Reproduced in an
x86_64 KASAN QEMU guest using an out-of-tree test module that registers
an ethoc platform device with mocked MMIO and MDIO reads, opens the
netdev, and unregisters the device (hitting the
__netif_napi_del_locked() warning before this patch and passing 10/10
iterations cleanly with it applied). Not tested on physical OpenCores
Ethernet hardware.

Fixes: a1702857724f ("net: Add support for the OpenCores 10/100 Mbps Ethernet MAC.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
diff --git a/drivers/net/ethernet/ethoc.c b/drivers/net/ethernet/ethoc.c
--- a/drivers/net/ethernet/ethoc.c
+++ b/drivers/net/ethernet/ethoc.c
@@ -1261,6 +1261,7 @@ static void ethoc_remove(struct platform
 	struct ethoc *priv = netdev_priv(netdev);
 
 	if (netdev) {
+		unregister_netdev(netdev);
 		netif_napi_del(&priv->napi);
 		phy_disconnect(netdev->phydev);
 
@@ -1269,7 +1270,6 @@ static void ethoc_remove(struct platform
 			mdiobus_free(priv->mdio);
 		}
 		clk_disable_unprepare(priv->clk);
-		unregister_netdev(netdev);
 		free_netdev(netdev);
 	}
 }
