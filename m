Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321158;
	b=SRv1/dLcsuAiQ8+9d5oIjLDrwLuhdGoxX5E9CLyd4ZBVC4LDCW0PpGNPtydp1Bo5bkTh
	 6uU5lRLKy7iCxNWky9wuEVxGUjW/aCJN//OS49wFMGcIzRQe/8l9sJIKPKVwgt06N3Dk1
	 BgC35L1ALZNg0lYTAF8cslpylC2q21PifzmJXNzgPVpGJx2Ep2gFSkzTNeuVkEAVpj4BK
	 saB5Bnfz2aUaG5l53woLwSYky3/AZs5g10+4F/vuQJGo09mze5zShib1q/SuR9oYt+jRr
	 JRp9Hxv2Afk/9cjQX2LkuU4JJYph7E+58j3GGOX9Ztt0Ic/iOjJFUOkrebS2/Ks1BbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xkltmk732nBzU/h77F8dlPHWfI0WMMY+i7oW/0cD5hY=;
	b=uWbfpMWj874RpJDrT5G82TF2hLPwh/ieFW2TJhSdt4x1meO5dpb0aL0KjobzrYGNcsbL
	 6PROntKkPyXxGtsIl7e1hOyLLwgie+bORHsuviMOANBWbJQCC8fs/3ic59XWDhsV92NJ/
	 aKRrJjRPQ0WCM9YRJGjEORctNIIiY5Ky3Xd1wrciJli1D+NWLDh8WeSJ8+WDRxqzQ2RqD
	 Ws9nXkvA7aqfL4+vuX608iT7HUwQOpaLt40xss9aiIDEg2/bTdnTsnvbPc30Rs9vmVBOM
	 4RnJG3Yyl7iaUhEmBKvfjOVlNHVnTue1cbH+dat/BY+eWOK1K1gnLsY3EPFvIyA/WHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNRGCJQ1;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED71606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vNRGCJQ1
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c50aaad19fbso54316966b.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 23:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321156; x=1797925956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xkltmk732nBzU/h77F8dlPHWfI0WMMY+i7oW/0cD5hY=;
        b=vNRGCJQ1ZYDFKaQNCiGFJiBimhQRe5bOe7KygTYFTd+jPZ7IxQMPSpEAX/wRTge9ha
         VVpAC9uSMhoEVDW89IEFz/Ucbjc9nwzrUh5TBzA5VqVfKvhsgDhKnDDKuLjFts1T72m+
         V4WG2HNmIKVQa/6TUuyS/CfZ65xxjrPPpDI7UVeKsVBfSlfTwaccRKpDC+WwMlhRuPc6
         ANwWCovAZkjlUTW0uJiGU5aQWVXPQw4cCwNVYrw2eyQ+4vtDJLmdNWDIF7+l9MFNBW7H
         XNKA9CrtL1UDDrOdM7octYQpR6asXQMAwizQFZ7pvDJqMuRU2vIhyb57WX0fM1xiqtse
         6GSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321156; x=1797925956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkltmk732nBzU/h77F8dlPHWfI0WMMY+i7oW/0cD5hY=;
        b=FyPelEudb8eXSdFKyUGG6SWOLq+I1c0TUEmYsYw5rjzjwXjVJWAlpxq9Aim/w625+7
         d5tfSeFSgWJ3g4eMz1qkcgBVO97BaHd9gMHM2m/qLMTC0x3/d4kyote/SrP9jj0qFcHf
         QAC8Q8OTk+3lEr+DRVoR/Yepz00ifnLZ/LvbFxfsXO7+ATPGScWys87GQbr9HGgEEF/L
         5qKxTt3A4JxHh+LKr4xDuEqTY7h83r4MMxHjr/+Ynu0tKWNB9PX+YFTsXcFgGgJasysb
         ACq5RGGzUg1R6EIBQwAIThlv8kyMXtTLLdrsXCOCgcxdGTAe2EKi4fCstxSWAnwzz+MQ
         Jg9g==
X-Forwarded-Encrypted: i=1; AL+hErHTxW62Du523t2sAr0ULdPOxQAeJBZnlQ0CNtakXDL5QKVxorZMiVPRQQRyEVKHdDybkFzfvj0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BN75zbP3iAjRuknx3ji21CA+MPye9uKWEyjJZxZTJRc8HomIU
	5v/Slw6SGvp+SWQ7hxbglzRXuMydsHlYh1c2iuMDV914ycapE20SIaWz
X-Gm-Gg: AZFdTZfTRUzhqcem7U8kFXFDIeQOU5NVx7HEgqXQ5/Jf9Tj6lAAh5cBFvtFpeb/UTqP
	Nukw0lPDmr6Pim9BCOCZNFJDn1EXulJYwGnvDu7X3V4Kk+7U+/7fUj7hRN1WBvW+S/N43Xpcudc
	4imwF4Vxbg6I51nAsJmltlrUAWohQF800hdg6ox0Y1ZxZ2DafSDrz+BJ2DQaXHDk8O4bXbI5mac
	DZdbnlSp0Io9cCWc5H3761DuzqYmfJTCA9I790IxUpJs3Lqs6SY4yroRMWO9gK08HzFJp3kAXNU
	1C6iO72/+9Wa8JlTR7RyLke3mwZvRUlnWtDYA+C7amI9AIuLAXH5OesRl2lBJBrrvkmg/3OrO4O
	CVjTqbF5HW7Pgv/SOWbebrO6Mf6gvgPG0AgdWH0DSEprJnQ1Mvxa9eGITrcyeO3/BSvINdZH2pO
	/g5H985ZHyY160jJUEZVlx5jq375cE4RnezUXoeW0RG5w+mde3jnUn9IZqA3Q0hgMeaHhFjiDck
	lu0A8m/R19b57foUv1s6IYAuPPTxGniRjMQyj9u/u/7y+op+WFHCPJgbBAQhurvrQAY288QSK8J
	IPnQ1X202UKZZEaCyPf7oBbQi8RiQJJZ00smsxev8H/hyMGp91eq59yCpZ0ICw==
X-Received: by 2002:a17:907:2d09:b0:c55:8af2:d1d5 with SMTP id a640c23a62f3a-c564b8654b3mr88097966b.39.1797321156017;
        Mon, 14 Dec 2026 23:52:36 -0800 (PST)
Received: from theodors-laptop.. ([5.255.118.7])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565791edb3sm28636366b.87.2026.12.14.23.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:52:35 -0800 (PST)
From: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
Subject: [PATCH net v2] wireguard: device: wait for receive processing in wg_stop()
Date: Tue, 15 Dec 2026 10:52:20 +0300
Message-Id: <20261215075220.973519-1-theodorlarionov@gmail.com>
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

Since commit db2952dfbdf1 ("wireguard: device: leverage core stats
allocator"), netdev_run_todo() frees dev->tstats before it calls
wg_destruct(). wg_stop() closes the sockets but does not wait for
receive processing that is already running, so a handshake receive
worker or a NAPI poll can call update_rx_stats() after the stats are
freed. This use-after-free write corrupts the per-cpu object allocated
there next. When that object is a fib6 route cache, route teardown
crashes:

  KASAN: null-ptr-deref in range [0x0000000000000118-0x000000000000011f]
  RIP: 0010:__fib6_drop_pcpu_from.part.0+0x103/0x310

After closing the sockets, wait for wg_receive() calls that are still
running, drain the handshake queue and cancel the handshake receive
workers, flush the crypt workqueue, and quiesce each peer's NAPI with
napi_disable() and napi_enable().

cancel_work_sync() waits only for a worker that is running. Work that
the freezer holds back on the freezable handshake workqueue is
cancelled, so wg_stop() never sleeps on it under RTNL. napi_disable()
waits for a scheduled poll on !CONFIG_SMP as well, where
napi_synchronize() returns immediately.

Transmit needs no change: send4() and send6() return before updating
the stats once the sockets are cleared, and wg_socket_reinit() waits
for senders already past that check.

Fixes: db2952dfbdf1 ("wireguard: device: leverage core stats allocator")
Suggested-by: Paolo Abeni <pabeni@redhat.com>
Cc: stable@vger.kernel.org
Signed-off-by: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
---
Found with a custom syzkaller-based fuzzer.

Changes in v2:
- Drain the handshake queue and cancel the handshake receive workers;
  v1 flushed the freezable handshake workqueue under RTNL.
- Quiesce peer NAPI with napi_disable() and napi_enable();
  napi_synchronize() returns immediately on !CONFIG_SMP.
- Link to v1: https://lore.kernel.org/netdev/20261209100126.123746-1-theodorlarionov@gmail.com/

syzbot has reported crashes that fit this bug, closed as invalid or
obsoleted:

  general protection fault in __fib6_drop_pcpu_from (6)
  https://syzkaller.appspot.com/bug?extid=1e7754bbf472315fa1e2
  general protection fault in __fib6_drop_pcpu_from (7)
  https://syzkaller.appspot.com/bug?id=2faf8b62933cd4c2221c6e1babc5cc0a2f3c00b5
  general protection fault in __fib6_drop_pcpu_from (8)
  https://syzkaller.appspot.com/bug?id=720b4a284d4d0cd43e38c0b918c21038cf8b5b70
  general protection fault in dst_dev_put (7)
  https://syzkaller.appspot.com/bug?id=780f554e4d489bd0205400f9fcfcd4f3d7b4e5ea
  general protection fault in dst_dev_put (8)
  https://syzkaller.appspot.com/bug?id=ac1d140e92ae45461c3d66eae7bb4df980be0d7b
  general protection fault in wg_packet_receive
  https://syzkaller.appspot.com/bug?id=508816a33dbf17dd721533884e51359373912e81
  general protection fault in wg_packet_send_staged_packets
  https://syzkaller.appspot.com/bug?extid=74b619ee17a93629f02c
  general protection fault in get_work_pool (2)
  https://syzkaller.appspot.com/bug?id=de35c5142a1ab96aa894e0e461a74cff9ea38c5a
  general protection fault in get_work_pool (3)
  https://syzkaller.appspot.com/bug?extid=4e0017337d722bcb26a9

 drivers/net/wireguard/device.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireguard/device.c b/drivers/net/wireguard/device.c
index 67b07ee2d660..69faedee8009 100644
--- a/drivers/net/wireguard/device.c
+++ b/drivers/net/wireguard/device.c
@@ -117,6 +117,7 @@ static int wg_stop(struct net_device *dev)
 	struct wg_device *wg = netdev_priv(dev);
 	struct wg_peer *peer;
 	struct sk_buff *skb;
+	int cpu;
 
 	mutex_lock(&wg->device_update_lock);
 	list_for_each_entry(peer, &wg->peer_list, peer_list) {
@@ -127,10 +128,20 @@ static int wg_stop(struct net_device *dev)
 		wg_noise_reset_last_sent_handshake(&peer->last_sent_handshake);
 	}
 	mutex_unlock(&wg->device_update_lock);
+	wg_socket_reinit(wg, NULL, NULL);
+	synchronize_net();
 	while ((skb = ptr_ring_consume(&wg->handshake_queue.ring)) != NULL)
 		kfree_skb(skb);
+	for_each_possible_cpu(cpu)
+		cancel_work_sync(&per_cpu_ptr(wg->handshake_queue.worker, cpu)->work);
 	atomic_set(&wg->handshake_queue_len, 0);
-	wg_socket_reinit(wg, NULL, NULL);
+	flush_workqueue(wg->packet_crypt_wq);
+	mutex_lock(&wg->device_update_lock);
+	list_for_each_entry(peer, &wg->peer_list, peer_list) {
+		napi_disable(&peer->napi);
+		napi_enable(&peer->napi);
+	}
+	mutex_unlock(&wg->device_update_lock);
 	return 0;
 }
 
-- 
2.34.1

