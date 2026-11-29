Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970013;
	b=VzMMyy4DrQkQ6rezPGaJQKNjIH7OQbuvCTEE4F5wINi3n/3ulay6oLz2W584sQCuVmC8
	 eQ0u7vZCxOkIW/70iB+pM1Sc8eVfyZ5C/v6cHx3UciJaF6vljaecMdcwslqnYrX0QiuXz
	 iQ3IB8YpQIFvF4a5v9JKT9ctnBh9q5R0L6NNftGJDF4E5wxhxMrx7txe7U7ziN3xULwQp
	 5/6kHSqZ264Xqh3cEnMOgC2+9IQ1hhh/0rgGvSfZ/ydPORYCsG9SZ80UpxhGuf1jq8rZT
	 wRhjbFwgnxOdXb6vxiCNQD+WILQfZqyxJkWlJf0/wklAY/Q5CWIVLIcN84JTUZLTelQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=CIn3T3k+oI3mBpeN8tRZpjWQAED5XWQtrDdCEOzNBO4=;
	b=36CUZeO58dYb5fRuFXRNfoU65uMeC7myDHpIMCB3M3iD6iWCbLc0wpX8QlzKYQQXQIfh
	 mfLLuitnuRXQVXQj24jwGqeNEHmogvXmYMvLbMSrnwXO2ESiWoPskaEKBtKjsnOscRnld
	 6T1djDjnfywudotmxSd8K3gC2/9GNAIekud1NupOdc3/6MEZIYBtCkGXPHLYN7nFfyS9O
	 qLWkvDq5WNHe4/cJ89qES4zgAPzCH16VI3k0iLmU1MPRDGXQwqr7hE3zGI2Tb1/7Dv0Q3
	 DSULIq8I0wYHDc54MmPT8XqU1ECtSrFtygYsSHc3ZumoUmc9Bl3yDiqTcoIQ2hsf+Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PS2WbBsN;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A27D606A332
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A27D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PS2WbBsN
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-946038e22f5so852583785a.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 08:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795970012; x=1796574812; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CIn3T3k+oI3mBpeN8tRZpjWQAED5XWQtrDdCEOzNBO4=;
        b=PS2WbBsNNtB+XW7SQI2yXOrlbOJ3e63HrJCQQDwEbLdCoqJox0KjmC/QtlOinQxMrr
         U13OfOmAARbX3GJ3AILee9KHGVUr4ISZcONSO6WdgmKpA5aQaqQtnqCLheS/2TXRd/WD
         UbBPJkAca9hA7aT/HHY75nugjftoZvar7s2UbWWgRSJH8AR6I3jbHSR9PzuTqI/kUqmp
         yOG7uxEdcPkHXoL986pEWC2pzv0APV9rkNgekEVt0EVoRi3cIa3A3lcuY0bFzJaRupLW
         cHAJ0NW7D8ydPniuNdHaUE/zG4Eb2yCALt56LmtyP7Ytu/wJS+tldateZpwbY2ElPvxH
         pIOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970012; x=1796574812;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIn3T3k+oI3mBpeN8tRZpjWQAED5XWQtrDdCEOzNBO4=;
        b=K228yzsGa/AFSNWML7uGs1M4oZ32vCPc/fz7MwwvOhIIkIE9sbSyM+fSKnVyz87bud
         ANp10IfU6SRn/dM82ZNarXyxZhSZOtrONqJUhDR8BKx98rBd/0LtfR+doOfw0L/BLR8x
         pAJWqAPzu7GnNptPEQVLXOr7leyz/3a1giNjciwCpCyE0CNjzVenFSD7Gop1ztcG7zZz
         EOhlKwNKPvVkUH9ZDCxEvNC3ubWFjw1xxtP0e0G/ay4z122v79jXjUlZRVER7i2sZJBc
         vbjwMyb5LM5JittxmIOcunN1AYyQfjGo2o+YDRVyYxaF2ypMrwg4RCXjiQlUOjuIdEd/
         yD6Q==
X-Gm-Message-State: APuU4Z/lGvpw0JrqgNw3EdcCzkJDatIV0mRv/AAyccLCa5bAE09jNB57
	sZmMcaZiHJpJN8qCdG5il+pO/gsB/VCcOyTTJvsGZvHMyIwfqG1kLKe5FY3oa4XxDN07JOSCE9L
	ZjG/8Dg2nhQsdB1JQmJKlnaKbW+SL1iYfk6dl1n5/ZhBRIsl+FBbUmAzBrTyvFsRK7SQA5bUBes
	H7yVLni+zARPbMz5Fzsg983EtHzansAlM6rDVhaqAnWA==
X-Received: from qkmu13.prod.google.com ([2002:a05:620a:22d:b0:93d:62ab:cee6])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:6910:b0:93e:d1d0:67f
 with SMTP id af79cd13be357-949bab34f38mr5634871885a.51.1795970011869; Sun, 29
 Nov 2026 08:33:31 -0800 (PST)
Date: Sun, 29 Nov 2026 11:30:36 -0500
In-Reply-To: <20261129163327.893403-1-willemb@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129163327.893403-1-willemb@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129163327.893403-2-willemb@google.com>
Subject: [PATCH net-next v2 1/5] net: ipa: remove ethernet-specific artifacts
 from modem netdev setup
From: Willem de Bruijn <willemb@google.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, elder@kernel.org, 
	Willem de Bruijn <willemb@google.com>, Alex Elder <elder@riscstar.com>
Content-Type: text/plain; charset="UTF-8"

Commit 75944b040bbc ("net: ipa: open-code ether_setup()") open-coded
ether_setup(), including fields that do not apply to this headerless
ARPHRD_RAWIP device:

- min_header_len = ETH_HLEN, while hard_header_len is 0
- an Ethernet broadcast address, while addr_len is 0
- clearing IFF_BROADCAST | IFF_MULTICAST, which are never set

Remove these and replace the etherdevice.h include with if_ether.h for
ETH_P_MAP and ETH_MIN_MTU.

With min_header_len left at 0, the device behaves like other headerless
devices (such as tun and rmnet) in af_packet's vlan_get_tci(), where
min_header_len == hard_header_len instead of returning early on the
mismatch. Normal IPA traffic uses ETH_P_MAP rather than a VLAN
ethertype, so it is unaffected.

Cc: Alex Elder <elder@kernel.org>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Acked-by: Alex Elder <elder@riscstar.com>
---
 drivers/net/ipa/ipa_modem.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/net/ipa/ipa_modem.c b/drivers/net/ipa/ipa_modem.c
index d84c1dbd3b1a..d7892fcb0ef4 100644
--- a/drivers/net/ipa/ipa_modem.c
+++ b/drivers/net/ipa/ipa_modem.c
@@ -5,8 +5,8 @@
  */
 
 #include <linux/errno.h>
-#include <linux/etherdevice.h>
 #include <linux/if_arp.h>
+#include <linux/if_ether.h>
 #include <linux/if_rmnet.h>
 #include <linux/netdevice.h>
 #include <linux/pm_runtime.h>
@@ -223,15 +223,12 @@ static void ipa_modem_netdev_setup(struct net_device *netdev)
 	netdev->header_ops = NULL;
 	netdev->type = ARPHRD_RAWIP;
 	netdev->hard_header_len = 0;
-	netdev->min_header_len = ETH_HLEN;
 	netdev->min_mtu = ETH_MIN_MTU;
 	netdev->max_mtu = IPA_MTU;
 	netdev->mtu = netdev->max_mtu;
 	netdev->addr_len = 0;
 	netdev->tx_queue_len = DEFAULT_TX_QUEUE_LEN;
-	netdev->flags &= ~(IFF_BROADCAST | IFF_MULTICAST);
 	netdev->priv_flags |= IFF_TX_SKB_SHARING;
-	eth_broadcast_addr(netdev->broadcast);
 
 	/* The endpoint is configured for QMAP */
 	netdev->needed_headroom = sizeof(struct rmnet_map_header);
-- 
2.56.1.839.g22a8290db9-goog

