Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463737;
	b=ZVvxkRYM9vlsG8GQKSuGMfpxaQNklJu6VzLEZOQbusQpMuLI48XEyf0O1kNMAxsPr9aI
	 SEBw/Q7tn3FpyLZTxPPiCytuHx6NU6VgBw2E0kef/ZfeNkQIAcTNyOfNvxUWtqv/FxJ/o
	 cW5j6uLZA5SuiGSIwC8wSpdfL9BM+2QHyICzZGduxBml7xMm3gUcJD/y+HFwHyLnvSsmU
	 bOnWGM7xanlmdjiNIXq95OCwiO1puGL3KSGRAgtrOuwsQohdxghUGI3BurVaYu/OUnBoh
	 jhW2OBJzcfsMeW9J/A5W4vVqUKXMh713geAb3+Lg3YJJkOHpdinrIZ8jltFoS8Y4NMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zMs4qOonCoV1CosvU8Nt2gjAtRP1KyT8o0Zoo/N+VOA=;
	b=nQWvAzi8ya1DdV60VhA8Zq5R8kU80edw1B2P0AG7kkfJ+XVG9LsmMTxAnRr2peSNEx04
	 gVd+n0D1QtsxPn2nmiTdACIDMVj9celKy1V9RtTDAopqtMpX5nyUlMkTuiGKdGB6kbI6O
	 roumhvViAkm82/RHDJynwqEZicjRAtzXdAVmg3/m/MIqhIYzHDNssZjHTUFeMmhbkYHem
	 NVCBIa1XZwx2cDyKronAE7vY02Cf3WrSsIBg/d9/YXv2re5mXxqgBInXl3CWqPHxZOupH
	 Sxq6FF4xKZJ8YpsNOmtsNBKVlGcIt8FmJu0h8JW2gMc0Zk7io/MpuuQS7OQIR9GLEig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBjARgho;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9C7606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9C7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBjARgho
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f045b921caso859935ad.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797463736; x=1798068536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zMs4qOonCoV1CosvU8Nt2gjAtRP1KyT8o0Zoo/N+VOA=;
        b=RBjARghoPbmXRsT4dLe5P1xQTEU6m7qogynH0baJnFC7lCKX2b31ST6IfKodT/M5Xj
         YFgcp29E+W9zCZDkDmISNusUlvE/FzFzgJZADebhVmrQio0EvKIAjrWlvVAQ49ttmbE7
         coAEl3JY4EjBB95d/2ceJdjHKC9VZr3tAr1P6LlEtgdopm6cxyEhKic3s/s49EAJ4ygc
         w1CLDMNk1+EbEoJEQfTmHcJj6q1JGSuWVwHzXdIFgbePWnsTyCwIIODS/dXXGJs5Pmvu
         eqd7eYze6Az3hyhC8xco6Xi3GpGlOcvNvDLGQOF84G8bmBXQhI1OByg/bxp+YzJ+t0uC
         +pEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463736; x=1798068536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zMs4qOonCoV1CosvU8Nt2gjAtRP1KyT8o0Zoo/N+VOA=;
        b=aaVbOUhMaX3n028g9+H2e4ZeiJBlK+ORX/EkNDPaDwpsNGYX8HP082vYt3geeryxLt
         jjXZ9rFpCUDmx0AMzeePWkfrBSTtw46rWE83cybMe2hXDV1w9OEMp8l0k8NE4OKbQp6B
         LDLwQGNj6GlJxEi5LtZzUaVoxuL2PmAccUhQBB4v/rPQsvaoDZFMj8xsVtIguBGMngEE
         qEOmtNRIzB9gx6a6QsSv31I3+lyShm6IhQf5KG4rC43LwB9+XCwtoFwJU55p/JfKzrr1
         aVBt5dm40MZ25+XN61wbNgBCQHdL82zSFMBp8LCOI7O4OLrme77KS4jcGZJeNeagcawB
         LsaA==
X-Gm-Message-State: AB4q+uFDYtKuKCEqqvxsuVd5kVnvMciI+4WxQ79ECzr0FRmUs3Ri+NU7
	qd7JaRDpcDD97T9ll3mbDy7bZwv1lvAyHrVYi6AT/pOkpJCeLIYTbmCkGfBejkT1
X-Gm-Gg: AZFdTZc0z7Jg6NfTRgVqrMMJwtD+CQOjsxeyVzO1K1kxn9aM1hcFd3WoIlfTrPoU+3s
	0dkv/sFVIdL7bIrV2vaZuUTQkSWcd0vn4OZsGIQow7j/6/rA1YTNN9+cSNTNwBeI0AZf7FebPof
	cd+JZraE1l/NGNlq2GoAMk+h/fzqgjS/nOC1jli8EY90bUJNYcp9j2EUGEiwIVfhS9zZX1rJOfO
	FSlirKt55PkMGLc+8tvA727yRocE6Z5QzWFfdEX9AHPMOKNzR74akWACJqm8TRBcLwFrXaMRhx6
	h5Sh8AaMrMoSK5bWvcit8eEAGmj4NFMtRl9L4kvMTPht0iH7Vur6XDEJ06uHZ8tpFOxO2tODK3y
	useRi3QLh0yxs3gpbX+ks5fFl6L1Le2FgMK4H2AS+qNjBUOb91S10fozlBOA0WR8/G2fwKb27Jr
	zGx4lzJqrcaMk6ct8SiJJPDm6tgjs5D9NSs+CxIF2dgneAmmQ7e4pYKlIispIaVbqRuGHbUWLV8
	JdtSaL+LhEqVrjAcYw3z3hMVIi5RJQOueJkV5YKaTQ79IR+IyloAsGm/2OruS1ZQEEnpLQIXYdh
	IxRv3et7n2KFgqMe6C/9/vDADxYz55vf6/aSeXOD6b1jO6qGoaYD2FclF2oqAb3rpj8/nDlvxna
	+6BTovxkgqffLj5/MoRqRS2+JXCSOVTDFrBu4yzSIQeRPGktsjklWAd3M4Z7GU3vTMLF8f0M8Ir
	xWwG60+XDUiSH3qf0Xu50j/Qh+6dRu
X-Received: by 2002:a17:902:e80b:b0:2f4:984d:5757 with SMTP id d9443c01a7336-2f5488e23a7mr904065ad.2.1797463736165;
        Wed, 16 Dec 2026 15:28:56 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f509cfc4c0sm57604665ad.72.2026.12.16.15.28.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:28:54 -0800 (PST)
From: Eren <manbing3@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	linux-rdma@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Eren <manbing3@gmail.com>,
	syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Subject: [PATCH net v2] net: annotate data-races around dev->flags
Date: Thu, 17 Dec 2026 07:27:40 +0800
Message-Id: <20261216232740.1787637-1-manbing3@gmail.com>
X-Mailer: git-send-email 2.25.1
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

syzbot/KCSAN reported a data-race between __dev_open() and
is_eth_port_of_netdev_filter():

  BUG: KCSAN: data-race in __dev_open / is_eth_port_of_netdev_filter

  read-write to 0xffff8881178020b0 of 4 bytes by task 3644 on cpu 0:
   __dev_open+0x354/0x550
   __dev_change_flags+0x1c8/0x490
   rtnl_configure_link+0x171/0x2a0
   rtnl_newlink_create+0x219/0x4a0
   rtnl_newlink+0x1255/0x1510
   ...

  read to 0xffff8881178020b0 of 4 bytes by task 12 on cpu 1:
   is_eth_port_of_netdev_filter+0x8c/0x1b0
   ib_enum_roce_netdev+0x117/0x1d0
   ib_enum_all_roce_netdevs+0x89/0x100
   netdevice_event_work_handler+0x253/0x3d0
   ...

  value changed: 0x00001002 -> 0x00001103

Writers of dev->flags in net/core hold the device instance lock taken
by netdev_lock_ops_compat(): RTNL for most devices, dev->lock for
ops-locked devices. __dev_change_flags() asserts this with
netdev_assert_locked_ops_compat(). Some readers hold neither lock. For
example, the RoCE GID code reads dev->flags through
netif_is_bond_master() and netif_is_bond_slave() from a workqueue
under rcu_read_lock() only.

In net/core, __dev_set_promiscuity() and netif_set_allmulti() already
update dev->flags with WRITE_ONCE(). Do the same for the remaining
plain stores in net/core, in netif_set_up() and __dev_change_flags(),
and use READ_ONCE() in netif_is_bond_master() and
netif_is_bond_slave().

This patch only converts writers in net/core. Drivers that update
dev->flags directly are not covered. In particular, the bonding driver
still uses plain read-modify-writes in bond_master_upper_dev_link(),
bond_upper_dev_unlink(), bond_setup_by_slave() and bond_ether_setup().
Those will be handled in a separate patch.

Fixes: 238fdf48f2b5 ("IB/core: Add RoCE table bonding support")
Reported-by: syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d74535df2e7569594384
Signed-off-by: Eren <manbing3@gmail.com>
---

Notes:
    Compile-tested only; not yet verified against the syzbot reproducer.
    
    v2:
     - also use READ_ONCE() in netif_is_bond_slave()
     - describe writer locking in terms of netdev_lock_ops_compat()
       instead of RTNL
     - s/__dev_set_allmulti()/netif_set_allmulti()/
     - state that only net/core writers are converted; bonding will
       follow separately
     - rebase on net/main
    
    v1: https://lore.kernel.org/all/20261215152734.1478335-1-manbing3@gmail.com/

 include/linux/netdevice.h |  6 ++++--
 net/core/dev.c            | 11 ++++++-----
 net/core/dev.h            |  4 ++--
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 6c0c38d8884a..f4c059eaab8b 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5626,12 +5626,14 @@ static inline bool netif_is_macvlan_port(const struct net_device *dev)
 
 static inline bool netif_is_bond_master(const struct net_device *dev)
 {
-	return dev->flags & IFF_MASTER && dev->priv_flags & IFF_BONDING;
+	return READ_ONCE(dev->flags) & IFF_MASTER &&
+	       dev->priv_flags & IFF_BONDING;
 }
 
 static inline bool netif_is_bond_slave(const struct net_device *dev)
 {
-	return dev->flags & IFF_SLAVE && dev->priv_flags & IFF_BONDING;
+	return READ_ONCE(dev->flags) & IFF_SLAVE &&
+	       dev->priv_flags & IFF_BONDING;
 }
 
 static inline bool netif_supports_nofcs(struct net_device *dev)
diff --git a/net/core/dev.c b/net/core/dev.c
index 4697b8197b40..11aa207787ba 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10017,11 +10017,12 @@ int __dev_change_flags(struct net_device *dev, unsigned int flags,
 	 *	Set the flags on our device.
 	 */
 
-	dev->flags = (flags & (IFF_DEBUG | IFF_NOTRAILERS | IFF_NOARP |
-			       IFF_DYNAMIC | IFF_MULTICAST | IFF_PORTSEL |
-			       IFF_AUTOMEDIA)) |
-		     (dev->flags & (IFF_UP | IFF_VOLATILE | IFF_PROMISC |
-				    IFF_ALLMULTI));
+	WRITE_ONCE(dev->flags,
+		   (flags & (IFF_DEBUG | IFF_NOTRAILERS | IFF_NOARP |
+			     IFF_DYNAMIC | IFF_MULTICAST | IFF_PORTSEL |
+			     IFF_AUTOMEDIA)) |
+		   (dev->flags & (IFF_UP | IFF_VOLATILE | IFF_PROMISC |
+				  IFF_ALLMULTI)));
 
 	/*
 	 *	Load in the correct multicast list now the flags have changed.
diff --git a/net/core/dev.h b/net/core/dev.h
index 4e9e8cd15697..25f84922d379 100644
--- a/net/core/dev.h
+++ b/net/core/dev.h
@@ -200,9 +200,9 @@ void unregister_netdevice_many_notify(struct list_head *head,
 static inline void netif_set_up(struct net_device *dev, bool value)
 {
 	if (value)
-		dev->flags |= IFF_UP;
+		WRITE_ONCE(dev->flags, dev->flags | IFF_UP);
 	else
-		dev->flags &= ~IFF_UP;
+		WRITE_ONCE(dev->flags, dev->flags & ~IFF_UP);
 
 	if (!netdev_need_ops_lock(dev))
 		netdev_lock(dev);
-- 
2.25.1

