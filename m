Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633937;
	b=N3k6Ra/VOuKBb9uBLpZqPXXA3+/5qxi8HnLoqu3zkGuGqD6WpS8NqQ/BrsZI4HWXNqRY
	 cX1cJAjG9DaZT4Qv/3ZpxwORHbwXTrPnQapWnxkDZqz8TReAK24mP7nmIXq9pefuZYrWZ
	 gsoKqVXbIjFh3p/NScZWR9Vf8Fm2/7w9H5Y+5SeZZwOlP4FDMTVXc5X1ZLV8TYGTKOJQC
	 su0usPnsHvT4oi3EGIzLlPa8ee+nqE3QjptYMlo3zFylprW3ahU5s0Cla0RlSsAy121xt
	 S6of+eje5qQuCyXh6sdLy4L12wqnT6SxMUfuuFsjS1DP5UT9HPbStWIFkuZIMPhJL2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633937;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=AbcewkZ6MXEyiZsePetSsA2KY4JeUnoUlv1DJ1SPmgM=;
	b=Vs6iPEHpxUCj35BqzODcYesKSMtM8ZP5TS2NWJGut2bRvRAyYVd0ciLkgWf+xsAcpuA4
	 WKT/kL5QbePwLHpkXlUiYhWLdI0CCa6zuf6XAJVoQmZuSRP4xIHTL65gJ1DSFHPnTYFwZ
	 klhrN/A43gfwi+543r01fuUQKD78CH1KJIcuwqnujORAf4dfWRyp9FJMbdRA9ZVT/7eN2
	 vPjrxZFJxfOVD+VR7RVheb39x2No75Udr8ksLxEthnLPYSWxUWdfNCfx7hqTERgAZIRtJ
	 cPkBO5X6LjfurnqKMeDM2QRyNPcrXsIOjweT8L+K/lUqzAx5OjZh+V5RdpQ/tYDNX5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lq+UXmP6;
	arc=none smtp.remote-ip=91.218.175.196
Received: from mta0.migadu.com (out-196.mta0.migadu.com [91.218.175.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEA5606A324
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 08:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CEA5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lq+UXmP6
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fIJ+jAzc2eHoy6zIdH11Gcv0lNBQC1jVMiPZg/vgdIY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633935; v=1; x=1797238735;
 b=lq+UXmP6BduSEFGMbTUks1//hX2NutCQRlYPXQVaZY4sffsl036r/JBon+CUhgRuxTQOaSD8
 tUmEKpcsIl98WOx+RP/pMs5YIQsqOIj6L96MQGSq7LW53pB6zF97mmYgrk+6m4+sinNM3grptZW
 x2slDejv3RziqBd5JzlNgltA=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7902ffb632de9c8c;
	Mon, 07 Dec 2026 08:58:55 +0000
X-Mizu-Trace-ID: 7902ffb632de9c8c
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 07 Dec 2026 03:58:39 -0500
Subject: [PATCH net-next 2/2] wireguard: device: wait for one grace period
 when destroying a device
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
Message-Id: <20261207-feat-wg-destruct-gp-v1-2-5b6eaf1332e9@linux.dev>
References: <20261207-feat-wg-destruct-gp-v1-0-5b6eaf1332e9@linux.dev>
In-Reply-To: <20261207-feat-wg-destruct-gp-v1-0-5b6eaf1332e9@linux.dev>
To: "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

wg_destruct() clears the sockets with wg_socket_reinit() and then
removes the peers with wg_peer_remove_all(). Each calls
synchronize_net(): the first before freeing the old sockets, the second
after marking the peers dead and before tearing them down.

The two waits run back to back and neither depends on the other, so
destroying a device waits for two grace periods, about 8 ms each on an
idle 32 vCPU VM.

Split wg_peer_remove_all() into wg_peer_make_all_dead() and
wg_peer_remove_all_dead(). In wg_destruct(), mark the peers dead before
replacing the sockets, so that the synchronize_net() in
wg_socket_reinit() covers both. Packets that arrive on the sockets in
between see is_dead, as when peers are removed over netlink while the
device is up.

Deleting 20 wireguard devices one by one with "ip link del" on a 32 vCPU
VM while another wireguard device stays up, 5 runs per boot, kernels
with the previous patch and with this one alternating over 3 boots,
time per device (median, range in parentheses):

  devices        before (ms)        after (ms)   change
  bare      32.0 (30.4-35.5)  23.4 (22.4-25.5)     -27%
  2 peers   48.5 (46.0-50.0)  40.5 (39.5-42.0)     -16%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/net/wireguard/device.c |  5 ++++-
 drivers/net/wireguard/peer.c   | 24 +++++++++++++++++++-----
 drivers/net/wireguard/peer.h   |  2 ++
 3 files changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireguard/device.c b/drivers/net/wireguard/device.c
index 2e51f3021d8d2..bfa86e20f6e4e 100644
--- a/drivers/net/wireguard/device.c
+++ b/drivers/net/wireguard/device.c
@@ -242,6 +242,7 @@ static const struct net_device_ops netdev_ops = {
 static void wg_destruct(struct net_device *dev)
 {
 	struct wg_device *wg = netdev_priv(dev);
+	LIST_HEAD(dead_peers);
 
 	rtnl_lock();
 	list_del(&wg->device_list);
@@ -249,9 +250,11 @@ static void wg_destruct(struct net_device *dev)
 	mutex_lock(&wg->device_update_lock);
 	rcu_assign_pointer(wg->creating_net, NULL);
 	wg->incoming_port = 0;
+	wg_peer_make_all_dead(wg, &dead_peers);
+	/* The synchronize_net() in here also takes the dead peers out of use. */
 	wg_socket_reinit(wg, NULL, NULL);
 	/* The final references are cleared in the below calls to destroy_workqueue. */
-	wg_peer_remove_all(wg);
+	wg_peer_remove_all_dead(&dead_peers);
 	destroy_workqueue(wg->handshake_receive_wq);
 	destroy_workqueue(wg->handshake_send_wq);
 	destroy_workqueue(wg->packet_crypt_wq);
diff --git a/drivers/net/wireguard/peer.c b/drivers/net/wireguard/peer.c
index 1cb502a932e07..abac0c3ff3a74 100644
--- a/drivers/net/wireguard/peer.c
+++ b/drivers/net/wireguard/peer.c
@@ -164,10 +164,10 @@ void wg_peer_remove(struct wg_peer *peer)
 	peer_remove_after_dead(peer);
 }
 
-void wg_peer_remove_all(struct wg_device *wg)
+/* The caller must synchronize_net() before wg_peer_remove_all_dead(). */
+void wg_peer_make_all_dead(struct wg_device *wg, struct list_head *dead_peers)
 {
 	struct wg_peer *peer, *temp;
-	LIST_HEAD(dead_peers);
 
 	lockdep_assert_held(&wg->device_update_lock);
 
@@ -176,13 +176,27 @@ void wg_peer_remove_all(struct wg_device *wg)
 
 	list_for_each_entry_safe(peer, temp, &wg->peer_list, peer_list) {
 		peer_make_dead(peer);
-		list_add_tail(&peer->peer_list, &dead_peers);
+		list_add_tail(&peer->peer_list, dead_peers);
 	}
-	synchronize_net();
-	list_for_each_entry_safe(peer, temp, &dead_peers, peer_list)
+}
+
+void wg_peer_remove_all_dead(struct list_head *dead_peers)
+{
+	struct wg_peer *peer, *temp;
+
+	list_for_each_entry_safe(peer, temp, dead_peers, peer_list)
 		peer_remove_after_dead(peer);
 }
 
+void wg_peer_remove_all(struct wg_device *wg)
+{
+	LIST_HEAD(dead_peers);
+
+	wg_peer_make_all_dead(wg, &dead_peers);
+	synchronize_net();
+	wg_peer_remove_all_dead(&dead_peers);
+}
+
 static void rcu_release(struct rcu_head *rcu)
 {
 	struct wg_peer *peer = container_of(rcu, struct wg_peer, rcu);
diff --git a/drivers/net/wireguard/peer.h b/drivers/net/wireguard/peer.h
index 718fb42bdac7e..1d72ab0bfae33 100644
--- a/drivers/net/wireguard/peer.h
+++ b/drivers/net/wireguard/peer.h
@@ -79,6 +79,8 @@ static inline struct wg_peer *wg_peer_get(struct wg_peer *peer)
 void wg_peer_put(struct wg_peer *peer);
 void wg_peer_remove(struct wg_peer *peer);
 void wg_peer_remove_all(struct wg_device *wg);
+void wg_peer_make_all_dead(struct wg_device *wg, struct list_head *dead_peers);
+void wg_peer_remove_all_dead(struct list_head *dead_peers);
 
 int wg_peer_init(void);
 void wg_peer_uninit(void);

-- 
2.43.0

