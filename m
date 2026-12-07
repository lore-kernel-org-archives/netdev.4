Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633932;
	b=a8OfHuj0EpZ8R/7GglOQ8k4OGtsLEjwPDkCBb0fojBLmARXwTB3bakR4qB3iCAdz1zDp
	 smUy2WoPjfdxtx7vRVUQGc1/uKejDh72uX/n3qOON4WZ8VPNNHbpgdXpfDOQbT6EhLYAS
	 kRRlCFyCcD+mjgNWupoBv4TAuvITXdBbc4egnjsndvqa3Mx5MHVI7O/QXvWoKhxuY3fnU
	 024lDt3R+F2Q5tkDhd26R0ZoVYPxXKx0gpdzkLZ5uqT0e6HuLBBFM7/y7o/dzaJ8LErKn
	 qkhRiY5frlxVZqDesqFpY/Wd6vq8x+q/cZXAY1ab5mTuw71+SZfOaK9OPJBgBJNfG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633932;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=vTK9bPFrYpaseJl630ct5YBFWEFFKjek39DFw34C7tA=;
	b=TbomCUzTR6Qft7s5Bi6l7GQHzY/pzfMiKrKfIeSbE2cM5E9OfN2ZAXt9Gu5DGVzSw0d2
	 Fz5Em20yQu7uIbG6WiM1ytKVJ52LWCo303Zb0msOHrjNjrMZpTvzBJZsVoUP/dMJ5ouy9
	 mP4IwYbf21a9ALBRkde76mdn6edLUGwNGGZYKeoE4fVHWz4E3TRfFb+mk7fs2TBgh1hzo
	 +7OPb5+69QukmQnTINm5j35JMMioY0005S38JrRYSaOBoRaJo4KS7FmJoJQRVO7QrQSEC
	 Tt5U9THyi/psg8zj2IlvAMn8H7Y55na1AHUALIT4/Zfl88y8WCOALytBAP629wNz7xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hd1nZdwi;
	arc=none smtp.remote-ip=95.215.58.126
Received: from mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D124606A68B
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D124606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hd1nZdwi
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TmJjkzMXt+47PNiVywGDGjj5hudFG/luwhPtksHqIpE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633930; v=1; x=1797238730;
 b=hd1nZdwi5Pbo3V1C+OWD+RE18C3yhlwcp+hT0ryuu5Fa4VnceyG3R+6fpw28CtyQiKPYjPRy
 Cj8qH4zEXCu+SbUlb48Q+q8qaO1+W1gNp0ttKZLZEdIU9Ybt6PQSz0+AwHYJ6Auon2FB2xm5yOp
 WWHzseXIJSCKHuD7KThiATr8=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e3dc133998cee562;
	Mon, 07 Dec 2026 08:58:50 +0000
X-Mizu-Trace-ID: e3dc133998cee562
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 07 Dec 2026 03:58:38 -0500
Subject: [PATCH net-next 1/2] wireguard: device: drop the rcu_barrier()
 from wg_destruct()
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-feat-wg-destruct-gp-v1-1-5b6eaf1332e9@linux.dev>
References: <20261207-feat-wg-destruct-gp-v1-0-5b6eaf1332e9@linux.dev>
In-Reply-To: <20261207-feat-wg-destruct-gp-v1-0-5b6eaf1332e9@linux.dev>
To: "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

wg_destruct() calls rcu_barrier() after freeing the packet queues to
wait for the peers to be freed: the last wg_peer_put() on a peer queues
rcu_release() with call_rcu().

rcu_release() only touches the peer and peer_cache, and nothing that
wg_destruct() frees after the barrier is used by it. The callbacks only
have to finish before module unload destroys peer_cache, which
wg_device_uninit() already waits for with its own rcu_barrier() after
unregistering the link ops. Yet every device deletion waits for all RCU
callbacks pending in the system, about 9 ms on an idle 32 vCPU VM.

Remove the rcu_barrier() from wg_destruct().

Deleting 20 wireguard devices one by one with "ip link del" on a 32 vCPU
VM while another wireguard device stays up, 5 runs per boot, base and
patched kernels alternating over 3 boots, time per device (median,
range in parentheses):

  devices        before (ms)        after (ms)   change
  bare      41.5 (39.5-43.5)  32.0 (30.4-35.5)     -23%
  2 peers   58.0 (55.0-60.0)  48.5 (46.0-50.0)     -16%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/net/wireguard/device.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/wireguard/device.c b/drivers/net/wireguard/device.c
index 67b07ee2d6600..2e51f3021d8d2 100644
--- a/drivers/net/wireguard/device.c
+++ b/drivers/net/wireguard/device.c
@@ -258,7 +258,6 @@ static void wg_destruct(struct net_device *dev)
 	wg_packet_queue_free(&wg->handshake_queue, true);
 	wg_packet_queue_free(&wg->decrypt_queue, false);
 	wg_packet_queue_free(&wg->encrypt_queue, false);
-	rcu_barrier(); /* Wait for all the peers to be actually freed. */
 	wg_ratelimiter_uninit();
 	memzero_explicit(&wg->static_identity, sizeof(wg->static_identity));
 	kvfree(wg->index_hashtable);

-- 
2.43.0

