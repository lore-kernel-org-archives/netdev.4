Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961402;
	b=LTbA074YblK/yksGQaQnorF3tcFyBvxKT1jVrNzhMNk9+SbHsVXsHRWGd4y8Dyd7L9Ry
	 JogRLG3k+DKIGpDQMFKLCpHH/R8R6pPFefPgXX7E4rx8cb67WqXjizKh4GiZJQfKwA8XM
	 5JNzT1vYQjDU6C/ILRz58MiYgm5Ure24sqwDEL5fkloI3sC1cLrU5xxH5gbw7Jgyn3fL5
	 6lu8t1Wv4jcZ1t0TrgtCoiP3Taryz60x/AoXmmixPRBiSiy6H7hVYCih+K8s3q2u1wtiJ
	 XbI3/9vnmt/OLyVNBi4bnywVzpWheP90WDVTO38dNq/Da0xjomBGQr2y2K9kd/kzLiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OS7zHRfntPvgfPO5DFMXM6HN8VJ7YXHI15qyWYrBUMw=;
	b=4B78SnwX3EbdsqTROEeao5QhteY5ckpdZRfq6ahRwLH8tG9jHQXBYTbUjq5Xn8Miw5a4
	 yLbBOXo/oNGkDzp6ooSW1OI4/n0x4qID2WApbHAPnZHvPO/bqJECgRQoWVfaQGJPo37Nt
	 hKevgcjR9f46N86ZcXYN/P8P8SF+ke5ZwSoEwGTwc1hC9Z+PcP9TxUbywf83R91E4Tp4J
	 nUczXv+qbfSgoi0yI0XsgltPqqYIWq2fde2/KvowN7AW4fKAMlJYRWxr8/KgZ/5PrmXVs
	 eMd7Z7uvJDsXeItyiOuqya9OeGXHPju5vr7Q5xFUqFh3WOL8FyWoGs+UaB2h0dvthcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DUW3Bwd2;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48904606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48904606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DUW3Bwd2
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921de759a01so12114586d6.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796961401; x=1797566201; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OS7zHRfntPvgfPO5DFMXM6HN8VJ7YXHI15qyWYrBUMw=;
        b=DUW3Bwd2JvFiXSk0PFP2Lcw6O6KM6Uk9ng4e5jNe7I4qf9iAGwoIhlLmorkGS3aAtH
         SRcrl0vzm8St/RfWc5GKOzFy0EZ6fbDLFOIQeCVULOc+4icSxrKOpK0pLvXpRSkbFPlc
         Z/sFZPxfTrUXwMo6xog2YgIAeXPKSQd+DPr2jZGd1d3DUjQEkShju7VJyO/dYISqwZ42
         fRJCFjJnT14ukimhqtTlVJUxvEQgv9jAQSwFKdYv8w7ka6pmYmc3I46LXvjrwL4JXugE
         uzHtDhlqjXMNOd9fX2DrJnhsAngDiXet4NOKEwzbZ/Lfh0+oYzxHGFdHGXixbd91mde1
         Adlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961401; x=1797566201;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OS7zHRfntPvgfPO5DFMXM6HN8VJ7YXHI15qyWYrBUMw=;
        b=PnFDw5JCOaFVjw7KMR5WUTPfI3S7zfIGxa1GcsfOTvCkLpycp7rSBvWhcUid4teJGY
         TYrXqsdIpD7VAwQO1vDJzMXfPoh/0P1HQpyig6uC+PIdPA4Q/fzgQ3nLD8As87zKhM2R
         6J9b2M08ExryuWoQWnXYHNRLz0q3r1As2EmJ4UG7IHj+R0aeOxEtGWb0BZatmHFksmWX
         RsMqisx51xNp3n/9XmSOsP7xRNXfrMDm2NXBXAJxSi/Jd/egG7jiI4aHNf1NDsnboy0u
         iI2/LtFkAtT8PnWnOEl2IjdL7N/UDYRfUp59xXCt0V/kz+o8gUpjqGO01UesABEi6Zad
         lDsQ==
X-Forwarded-Encrypted: i=1; AL+hErHizbz5ar9EPzJkm+h4fI9DMgDavttR4QLmlEevNSYA0xlO8ZXeXArxu4ZhpvV+AhfhPJWgH1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR8xKVSaty4XXPCSkLEdpuLDDiKpevNJnff34z5JmgqryQWpYZ
	Z8z0WY2xB147hdL1+RXw26OUcyefUUcArXa6Bb25/DBTDIcsfwwc7MCk6/v2Isi8XbAYI3EQlxS
	f++sBvcCVxw==
X-Received: from qvbme12.prod.google.com ([2002:a05:6214:5d0c:b0:921:3bc:3a87])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5e8e:0:b0:921:152a:4e48
 with SMTP id 6a1803df08f44-923e53ebaf1mr18746226d6.32.1796961400865; Thu, 10
 Dec 2026 19:56:40 -0800 (PST)
Date: Thu, 10 Dec 2026 22:56:40 -0500
In-Reply-To: <20261203091913.265684-1-gaoxingwang1@huawei.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203091913.265684-1-gaoxingwang1@huawei.com>
Message-ID: <willemb.3846957333b3@google.com>
Subject: Re: [PATCH net] net: ipvlan: fix vid leak when lowerdev loses filter feature
From: Willem de Bruijn <willemb@google.com>
To: gaoxingwang <gaoxingwang1@huawei.com>, netdev@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: kuniyu@google.com, liuhangbin@kylinos.cn, dskr99@gmail.com, 
	maciej.fijalkowski@intel.com, maheshb@google.com, zhusicong@h-partners.com, 
	huyizhen2@huawei.com
Content-Type: text/plain; charset="utf-8"

gaoxingwang wrote:
> I have found a memleak in ipvlan, here is the detail.
> 
> ipvlan forwards ndo_vlan_rx_add_vid/ndo_vlan_rx_kill_vid to its lower
> device via vlan_vid_add()/vlan_vid_del(), which takes a reference of
> the vid on the lower device.
> 
> The kill path is guarded by vlan_hw_filter_capable() in
> vlan_kill_rx_filter_info(): when the device no longer advertises
> NETIF_F_HW_VLAN_CTAG_FILTER, ndo_vlan_rx_kill_vid is skipped. The
> filter feature is inherited from the lower device, so turning off the
> rx-vlan-filter of the lower device (e.g. via ethtool) also clears it
> on the ipvlan device and breaks the add/kill pairing: when the ipvlan
> device is later unregistered, the references it took on the lower
> device are never released, and the vlan_info/vlan_vid_info objects
> leak once the lower device is unregistered as well.
> 
> Reproducer (kmemleak, e.g. on bond0 which exposes rx-vlan-filter in
> its hw_features):
> 
>     ip link add bond0 type bond && ip link set bond0 up
>     ip link add ipv0 link bond0 type ipvlan mode l2
>     ip link set ipv0 up
>     ethtool -K bond0 rx-vlan-filter off
>     ip link del ipv0
>     ip link del bond0
>     echo scan > /sys/kernel/debug/kmemleak
>     
> BUG: memory leak
> unreferenced object 0xffff0000d148e000 (size 256):
>   comm "syz.2.759", pid 4740, jiffies 4295212514 (age 1787.924s)
>   hex dump (first 32 bytes):
>     00 00 fc b7 00 00 ff ff 00 00 00 00 00 00 00 00  ................
>     00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
>   backtrace:
>     create_object usr/src/kernels/mm/kmemleak.c:766 [inline]
>     kmemleak_alloc+0xb4/0xd0 usr/src/kernels/mm/kmemleak.c:1038
>     kmemleak_alloc_recursive usr/src/kernels/include/linux/kmemleak.h:42 [inline]
>     slab_post_alloc_hook usr/src/kernels/mm/slab.h:774 [inline]
>     slab_alloc_node usr/src/kernels/mm/slub.c:3543 [inline]
>     __kmem_cache_alloc_node+0x340/0x470 usr/src/kernels/mm/slub.c:3582
>     kmalloc_trace+0x44/0x100 usr/src/kernels/mm/slab_common.c:1050
>     kmalloc usr/src/kernels/include/linux/slab.h:609 [inline]
>     kzalloc usr/src/kernels/include/linux/slab.h:730 [inline]
>     vlan_info_alloc usr/src/kernels/net/8021q/vlan_core.c:153 [inline]
>     vlan_vid_add+0x1a0/0x438 usr/src/kernels/net/8021q/vlan_core.c:329
>     ipvlan_vlan_rx_add_vid+0x44/0x60 usr/src/kernels/drivers/net/ipvlan/ipvlan_main.c:422
>     vlan_add_rx_filter_info.part.0+0x78/0xa8 usr/src/kernels/net/8021q/vlan_core.c:211
>     vlan_add_rx_filter_info usr/src/kernels/net/8021q/vlan_core.c:171 [inline]
>     __vlan_vid_add usr/src/kernels/net/8021q/vlan_core.c:306 [inline]
>     vlan_vid_add+0x344/0x438 usr/src/kernels/net/8021q/vlan_core.c:336
>     vlan_vid0_add usr/src/kernels/net/8021q/vlan.c:372 [inline]
>     vlan_device_event+0x544/0x1110 usr/src/kernels/net/8021q/vlan.c:413
>     notifier_call_chain+0xd0/0x1e0 usr/src/kernels/kernel/notifier.c:93
>     raw_notifier_call_chain+0x44/0x60 usr/src/kernels/kernel/notifier.c:461
>     call_netdevice_notifiers_info+0xa0/0x160 usr/src/kernels/net/core/dev.c:2040
>     call_netdevice_notifiers_extack usr/src/kernels/net/core/dev.c:2078 [inline]
>     call_netdevice_notifiers usr/src/kernels/net/core/dev.c:2092 [inline]
>     __dev_notify_flags+0x10c/0x210 usr/src/kernels/net/core/dev.c:8872
>     rtnl_configure_link+0x130/0x180 usr/src/kernels/net/core/rtnetlink.c:3379
>     rtnl_newlink_create+0x268/0x660 usr/src/kernels/net/core/rtnetlink.c:3566
>     __rtnl_newlink+0x99c/0x9f0 usr/src/kernels/net/core/rtnetlink.c:3778
>     rtnl_newlink+0x6c/0xa8 usr/src/kernels/net/core/rtnetlink.c:3791
> 
> BUG: memory leak
> unreferenced object 0xffff0000d40e3280 (size 32):
>   comm "syz.2.759", pid 4740, jiffies 4295212514 (age 1787.924s)
>   hex dump (first 32 bytes):
>     a0 e0 48 d1 00 00 ff ff a0 e0 48 d1 00 00 ff ff  ..H.......H.....
>     81 00 00 00 01 00 00 00 00 00 00 00 00 00 00 00  ................
>   backtrace:
>     create_object usr/src/kernels/mm/kmemleak.c:766 [inline]
>     kmemleak_alloc+0xb4/0xd0 usr/src/kernels/mm/kmemleak.c:1038
>     kmemleak_alloc_recursive usr/src/kernels/include/linux/kmemleak.h:42 [inline]
>     slab_post_alloc_hook usr/src/kernels/mm/slab.h:774 [inline]
>     slab_alloc_node usr/src/kernels/mm/slub.c:3543 [inline]
>     __kmem_cache_alloc_node+0x340/0x470 usr/src/kernels/mm/slub.c:3582
>     kmalloc_trace+0x44/0x100 usr/src/kernels/mm/slab_common.c:1050
>     kmalloc usr/src/kernels/include/linux/slab.h:609 [inline]
>     kzalloc usr/src/kernels/include/linux/slab.h:730 [inline]
>     vlan_vid_info_alloc usr/src/kernels/net/8021q/vlan_core.c:196 [inline]
>     __vlan_vid_add usr/src/kernels/net/8021q/vlan_core.c:302 [inline]
>     vlan_vid_add+0x20c/0x438 usr/src/kernels/net/8021q/vlan_core.c:336
>     ipvlan_vlan_rx_add_vid+0x44/0x60 usr/src/kernels/drivers/net/ipvlan/ipvlan_main.c:422
>     vlan_add_rx_filter_info.part.0+0x78/0xa8 usr/src/kernels/net/8021q/vlan_core.c:211
>     vlan_add_rx_filter_info usr/src/kernels/net/8021q/vlan_core.c:171 [inline]
>     __vlan_vid_add usr/src/kernels/net/8021q/vlan_core.c:306 [inline]
>     vlan_vid_add+0x344/0x438 usr/src/kernels/net/8021q/vlan_core.c:336
>     vlan_vid0_add usr/src/kernels/net/8021q/vlan.c:372 [inline]
>     vlan_device_event+0x544/0x1110 usr/src/kernels/net/8021q/vlan.c:413
>     notifier_call_chain+0xd0/0x1e0 usr/src/kernels/kernel/notifier.c:93
>     raw_notifier_call_chain+0x44/0x60 usr/src/kernels/kernel/notifier.c:461
>     call_netdevice_notifiers_info+0xa0/0x160 usr/src/kernels/net/core/dev.c:2040
>     call_netdevice_notifiers_extack usr/src/kernels/net/core/dev.c:2078 [inline]
>     call_netdevice_notifiers usr/src/kernels/net/core/dev.c:2092 [inline]
>     __dev_notify_flags+0x10c/0x210 usr/src/kernels/net/core/dev.c:8872
>     rtnl_configure_link+0x130/0x180 usr/src/kernels/net/core/rtnetlink.c:3379
>     rtnl_newlink_create+0x268/0x660 usr/src/kernels/net/core/rtnetlink.c:3566
>     __rtnl_newlink+0x99c/0x9f0 usr/src/kernels/net/core/rtnetlink.c:3778
>     rtnl_newlink+0x6c/0xa8 usr/src/kernels/net/core/rtnetlink.c:3791
> 
> Fix this in the NETDEV_FEAT_CHANGE handler: when a filter feature bit
> is about to be cleared, drop the vid references the ipvlan device
> holds on the lower device for that protocol while the bit is still
> set (otherwise vlan_kill_rx_filter_info() skips them too), and push
> them back if the filtering capability returns.  This is the same
> per-protocol handling that vlan_drop_rx_ctag/stag_filter_info() and
> vlan_get_rx_ctag/stag_filter_info() give a device whose own features
> change, so reuse those helpers.
>  
> macvlan is not affected: it propagates the feature changes with
> netdev_update_features(), so the vid references on the lower device
> are dropped and re-added automatically by
> vlan_drop_rx_{ctag,stag}_filter_info()/vlan_get_rx_{ctag,stag}_filter_info()
> in __netdev_update_features(). ipvlan assigns dev->features directly
> and bypasses that cleanup.
>  
> Fixes: 2ad7bf363841 ("ipvlan: Initial check-in of the IPVLAN driver.")
> Closes: https://lore.kernel.org/netdev/6a4cb6ca.57639fcc.86d58.000b.GAE@google.com/
> Signed-off-by: zhusicong <zhusicong@h-partners.com>

This patch fails to apply cleanly to the current net tree, so CI checks
were skipped. Please rebase onto current net and fix the author/DCO
trailers (add an in-body From line for zhusicong and your own
Signed-off-by if you are forwarding the patch). Also please trim the
commit message, esp. that stack output, to the relevant parts.

pw-bot: cr
