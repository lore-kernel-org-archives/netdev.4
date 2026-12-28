Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447690;
	b=BJcOWfhtnWheARTDafUYfeF+2WZJlmjWcnSWy+pCWD1s+rz2t8jbs4d+Ay9EfRiK1yiT
	 GnAGGEOCjuFPm+7F/LFgOXDhmf/hpM4jtkD0UXm01Pey40BvjpVzeuhh8e+AUip+pEZYa
	 L2OggbGQJ3DBvsnYNXJG0J+R3iAzvE3J9ynGXJH2JV5cMC7TyRdXobGNh01U/Vwo67tSz
	 9HwS/sK7Wadecd+nI7k/3KbPaMmqYVWq1wv7TwusxtOQ7m26tZ66GSXw/Jy2IUewfUtq7
	 vwbNIDWywPe+M/8Nq4nvAB9d/dJ94jqSZ17aYWjqircP9Z//g0CwR7qED2eflrbWu+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447690;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=P4s0sBjiEiMDG48M/oJXkMyTiZAfUUcJZYV9zb8OZJE=;
	b=EUFtpyvn1O2vLZCth9qwuysvkwZAUZXKm6yrHDNCnY732flnjY+UpOZurHWEtlAVWrnw
	 ++ecZaK8Ppp1hKF/c04V9nECdq484RCztsP4yVnKYd+hGj80j5JystFmhB8EGWZKk/3sO
	 UzHNEspet57exHta6zDEoLJum3pqpNRjZ+8MUbzGdmZ7a+Vo90u3Fumxa55Pyz55BghuL
	 l4fTjj/KmCUAIOKSLeeZGsox0iBlxed8f9mAPv3mturlDmnimfHoW0MoRHT1XbhBsPkqG
	 su2sLZhBWRcQIeeIk5yhMm84zlIAZjFMiNobF0W4VEeDV9n8YfpBEiJPe9+chYdfLjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=OqmV1+qx;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB61606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 08:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=OqmV1+qx
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=P4s0sBjiEiMDG48M/oJXkMyTiZAfUUcJZYV9zb8OZJE=;
	b=OqmV1+qxi175ibOoURttUvpgwQZ22Xdm957SPGGDDwT25gbDmLUAeZgUXq77eoC0fgjqLj3zj
	47yu8Vaz12JYvAsDRQHME04Q7XtK+7mNeE9ktE2crxMQYuBGL4J9mmesssLBW485Kec/XYIj+PC
	YA2NJ79F9/6FW9TCXFe5fws=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jyVLM06ggzLlTh;
	Mon, 28 Dec 2026 16:46:19 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 45D864056C;
	Mon, 28 Dec 2026 16:48:05 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 28 Dec
 2026 16:48:04 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <jmaloy@redhat.com>, <tung.quang.nguyen@est.tech>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <tipc-discussion@lists.sourceforge.net>,
	<yuehaibing@huawei.com>
Subject: [PATCH net] tipc: fix skb leak in tipc_l2_send_msg() on bearer teardown
Date: Mon, 28 Dec 2026 17:11:23 +0800
Message-ID: <20261228091123.1795378-1-yuehaibing@huawei.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk100014.china.huawei.com (7.202.194.62)

tipc_disable_l2_media() clears b->media_ptr before synchronize_net().
A concurrent RESET sender can still reach tipc_l2_send_msg() after
b->up is cleared, observe a NULL media_ptr, and return without freeing
the skb.  Both tipc_bearer_xmit() and tipc_bearer_xmit_skb() transfer
skb ownership to the media send callback, so free the skb when
media_ptr is NULL.

Root cause with concurrent execution on CPU0 and CPU1:

  CPU0: tipc_nl_bearer_disable()
    -> bearer_disable()
         clear_bit_unlock(0, &b->up);        // bearer is down
         tipc_node_delete_links();           // delete bearer links
         b->media->disable_media(b)
           -> tipc_disable_l2_media()
                dev_remove_pack(&b->pt);     // sync before clear
                RCU_INIT_POINTER(dev->tipc_ptr, NULL);
                RCU_INIT_POINTER(b->media_ptr, NULL);
                // b is still in bearer_list, media_ptr is NULL
                synchronize_net();
                dev_put(dev);
         RCU_INIT_POINTER(b->media_ptr, NULL);
         if (b->disc)
                 tipc_disc_delete(b->disc);
         RCU_INIT_POINTER(tn->bearer_list[bearer_id], NULL);
         tipc_bearer_put(b);

  CPU1: tipc_node_timeout() / tipc_node_link_down()
    -> tipc_bearer_xmit()
         rcu_read_lock();
         b = bearer_get(net, bearer_id);
         // reads tn->bearer_list[bearer_id]; still finds b before
         // CPU0's RCU_INIT_POINTER(tn->bearer_list[bearer_id], NULL)
         -> b->media->send_msg()              // RESET bypasses up test
              -> tipc_l2_send_msg()
                   dev = rcu_dereference(b->media_ptr); // NULL
                   if (!dev)
                           return 0;         // skb ownership lost
         rcu_read_unlock();

Fixes: f4c3d89fc986 ("tipc: fix UAF in tipc_l2_send_msg()")
Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 net/tipc/bearer.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/tipc/bearer.c b/net/tipc/bearer.c
index bad8a513d91c..5a1db543e9bd 100644
--- a/net/tipc/bearer.c
+++ b/net/tipc/bearer.c
@@ -536,8 +536,10 @@ int tipc_l2_send_msg(struct net *net, struct sk_buff *skb,
 	int delta;
 
 	dev = (struct net_device *)rcu_dereference(b->media_ptr);
-	if (!dev)
+	if (!dev) {
+		kfree_skb(skb);
 		return 0;
+	}
 
 	delta = SKB_DATA_ALIGN(dev->hard_header_len - skb_headroom(skb));
 	if ((delta > 0) && pskb_expand_head(skb, delta, 0, GFP_ATOMIC)) {
-- 
2.34.1

