Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383566;
	b=mh0Ak+GF+nru2f8n6A1VHn/jeCwBEwuMmqIxqsSnVIZTSW7gCjR1GCKmJ3pkvvlv87N/
	 vu9hfa8hqI34SY8oabPIW3LzMfZILORnPsA+4RdZeuT7kEDxrEsmygARsBWEATdG6/VrQ
	 H14Ai8LAEOrwYwf3YDV1MDuVuntvQy2i65QXmBTjloxD0rLsnxUwYl0oOl6SFC2eX4HEU
	 5/uxiavHgp5+RSE4Ux+zl0NSgCKqHqWyet02M30UbbhF7ATFzxjkXDVNWyKAgQpCpc3NM
	 6/Ey+7WnOaamCypnVZG5toumWjTwFPsgavIJ/m+Otg8QtlEXYPAa7M8c5e2doYzVJIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iRUjRWwZ2g2vj+r4DfFfYmlgYj5Mb0AQir3nKTevObk=;
	b=U5H/EzGVDq8DiEjAgSm8T0Du8zBB/LbiLzELXjCAWGMxr1Vo8P4bGXTvvxOszNuoPA75
	 lEcf/lvI9JWJ38XVKv5DS5qQ/WPw1SazA313Z1JeLWCazGxMFcLVLrKKvs7mb4j9SgFDc
	 fkGt/lLBanieLzZ8ujxEJgEzDmV7n3d9BjqwT7m4v+blWNWozzX45oS7zJ7EtZ8Gl0DtK
	 PsYV2LuZvOLdYmwr4q3QBuqdYMLYWM2PVDT+80Yp59Ifo2SsJvhI8YeN/MObIElRNjLqU
	 t7qK/K991SJFHgQUXWXheFNIFjwmdO2Ze2SXuLaIUmdx36t2IW8FHIfVStJn+0c2jiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd24bka7;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF033606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 14:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF033606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd24bka7
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso3108976a12.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 06:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383565; x=1798988365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iRUjRWwZ2g2vj+r4DfFfYmlgYj5Mb0AQir3nKTevObk=;
        b=dd24bka7q1ctkT2dZL8lgcr7L4T8e4SL1A1bXJcvktTJr1EQNeFliApnnn+/EcEJlw
         1LFgO1IkjqBEwnnewc+GpesQVzqPtVMHn3W3IqpZinJiYHVJeCe6HD9QkxvqWuh1kZC1
         HmzzzDanW1LEWwQ0DliiD8ssEbSIz71RCWaCqgPIkbqG2JHf9GKT3H3hUDnlcKmgDjH4
         r+K2T/qgFXWjeXORcoJDoKiQFFjwqaz3BRBa2aKA4JmJU7oRGnwyduwCqxY0v3HAejWG
         /+hUzu46285EQLwEThLYzpaxbYKzJWGpF2l4x0oAwQJmIlS0TriX05Pfd0RoLmwm5vOp
         um/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383565; x=1798988365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iRUjRWwZ2g2vj+r4DfFfYmlgYj5Mb0AQir3nKTevObk=;
        b=D9mRHizdQh1jRsFM4w7/jZSmkl8CogPf1/y3fDVcSyPb/OTyGLUD5KzfI+d6z81+9V
         EYmC8HvYUz7pvl7zBhHIzG5vJt3Edwm5jtDyPIH48/kiMFlVeDcK+OPlnFneyS+K21K8
         1Z0eBfzuDYtthPJ2sH+p1/iBhY1B48iqWWGaaK9H/nmV2ilVd6n+rGTmonYw2RzSJZhw
         logfZuUD+I7PbWizfPnDMq4IFMJL8lz8myyh+N7hw2r1gJWQxCY/aBOnrm0L6neaAaiI
         r2GJFjQSLVvKaksMe22hBvaJtXsHrsxRdSiSyMWrbF7RPcWcwfNh8byQXBdOImDXs2+g
         8hdQ==
X-Gm-Message-State: AB4q+uFNXyfa7CBcYJ8MxN5mLlO4tRfIdWRD8tC0Y0lEp8Qd5vuv5dOB
	Q5QUH2EgNWzpnF1kGr6Buda7MmYrrnO2lzNkA5wzna8tJ0GOmptyYWXldEJKxX6liHQ=
X-Gm-Gg: AZFdTZfMnmbdGnvY+IK/mdGS9GzNLo6GvzxVwpFTA3HJ8jBlmSf5qYLRW2rf2hsF2sf
	0Ccwf2fIdOpbkNox700QbpD/jGKlFXrwZ4bQi4mm6mwVCnBJRleP0elgOvXjhdiWCdXcfN+W0Uo
	CZAWJZT9qcCN2FTsaIUVg04UvqZQy2Ai2YyW1bU7YA458f5yLj0TfffW2DBVyVOaK3v06FaJM0c
	2uwE7nuEu9ztrkg3QEnMgCReg0f22i8wlCg7xBa3kDEDmlfuBz+0ZBwgQLCn7BPY/UGHNbrsqoD
	NFg/vi+XBPk8KRcXQstQkmqhZNzHRr08pHs6QlGJY99NwCpddRiwtFiBPUnvnht50TWl7Wtaxru
	/mfHRWGFFMlU6Bf9KIvP9RzB/GhZhifMsFP5tAPYh4vcyIQDUzSffJ4SsQUAnYL0l9t9ihqWPET
	V2A8rkizSElc8zaEB5ng2WL+ZAQZvTPjIi4s4d/NW1p137haAo4mOHa+/nYOtlzQlMiF7PdF2jN
	GdPO7o2z/9pPN4AaXxlxlPdzilZ/Z0jCCoVTMTpcVLyzYGTA4ToswNgvR+f4dmGU8+sb0bJhjDp
	jM1x0XpxrShdZ914c9hDs77+02nIX1E/kEqPqSXN2C7uh4G9oYM/jU8tLT0ghOqEi4LVtdY4C1c
	Gvczc5w53xugPI50xliEptQbNQKyyR/uI60ibS6DHizQ0/Dan6WbMIiwcQJI8Ul1xhY5Jk7hvpu
	QreP8dhQOBvNcutv47jBy5s+fyJw3U
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr10632777a91.54.1798383564978;
        Sun, 27 Dec 2026 06:59:24 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm20700924a91.6.2026.12.27.06.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:59:24 -0800 (PST)
From: Eren Chou <manbing3@gmail.com>
To: netdev@vger.kernel.org
Cc: Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	Eren Chou <manbing3@gmail.com>
Subject: [PATCH net v4 2/2] bonding: annotate data-races around dev->flags
Date: Sun, 27 Dec 2026 22:58:11 +0800
Message-ID: <20261227145811.1464203-3-manbing3@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227145811.1464203-1-manbing3@gmail.com>
References: <20261227145811.1464203-1-manbing3@gmail.com>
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

netif_is_bond_master() and netif_is_bond_slave() can be called without
RTNL. For example, the RoCE GID code calls them from a workqueue under
rcu_read_lock() only. The bonding driver updates dev->flags under RTNL
with plain read-modify-writes, which can race with these readers.

bond_master_upper_dev_link() is a likely case:
netdev_master_upper_dev_link() emits NETDEV_CHANGEUPPER, which queues
the RoCE work, and IFF_SLAVE is set right after that.

Use WRITE_ONCE() for these updates. In bond_setup_by_slave(), merge the
two updates into a single store.

bond_setup() is left alone, because it runs before the device is
registered.

This does not change bond_ether_setup() calling ether_setup(), which
resets dev->flags before IFF_MASTER is restored. A lockless reader can
still see that intermediate value.

Found by code review, not by a KCSAN report.

Fixes: 238fdf48f2b5 ("IB/core: Add RoCE table bonding support")
Signed-off-by: Eren Chou <manbing3@gmail.com>
---

Notes:
    Compile-tested only.
    
      v4:
       - new patch

 drivers/net/bonding/bond_main.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 649741a9d8b3..0004df1965e3 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1576,8 +1576,9 @@ static void bond_setup_by_slave(struct net_device *bond_dev,
 		slave_dev->addr_len);
 
 	if (slave_dev->flags & IFF_POINTOPOINT) {
-		bond_dev->flags &= ~(IFF_BROADCAST | IFF_MULTICAST);
-		bond_dev->flags |= (IFF_POINTOPOINT | IFF_NOARP);
+		WRITE_ONCE(bond_dev->flags,
+			   (bond_dev->flags & ~(IFF_BROADCAST | IFF_MULTICAST)) |
+			   IFF_POINTOPOINT | IFF_NOARP);
 	}
 	if (was_up)
 		dev_open(bond_dev, NULL);
@@ -1719,14 +1720,14 @@ static int bond_master_upper_dev_link(struct bonding *bond, struct slave *slave,
 	if (err)
 		return err;
 
-	slave->dev->flags |= IFF_SLAVE;
+	WRITE_ONCE(slave->dev->flags, slave->dev->flags | IFF_SLAVE);
 	return 0;
 }
 
 static void bond_upper_dev_unlink(struct bonding *bond, struct slave *slave)
 {
 	netdev_upper_dev_unlink(slave->dev, bond->dev);
-	slave->dev->flags &= ~IFF_SLAVE;
+	WRITE_ONCE(slave->dev->flags, slave->dev->flags & ~IFF_SLAVE);
 }
 
 static void slave_kobj_release(struct kobject *kobj)
@@ -1862,7 +1863,7 @@ static void bond_ether_setup(struct net_device *bond_dev)
 	unsigned int flags = bond_dev->flags & (IFF_SLAVE | IFF_UP);
 
 	ether_setup(bond_dev);
-	bond_dev->flags |= IFF_MASTER | flags;
+	WRITE_ONCE(bond_dev->flags, bond_dev->flags | IFF_MASTER | flags);
 	bond_dev->priv_flags &= ~IFF_TX_SKB_SHARING;
 }
 
-- 
2.43.0

