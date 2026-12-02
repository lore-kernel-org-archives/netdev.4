Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233674;
	b=CeKbmme+2uUCpaDOjqESoCEgwxwmIBxf45DF8T0289U4igyh9bG4KO+L7nk3tLEN57li
	 gE+qZvF6t+lc27CHTDyEkzaftf9MF3TLfNrfJymrGih6DqGMj54DvNZc5J/8Fd50CSzR7
	 U9eXEO+lv7eCiJmWOc1QNfnUW/jlB88YflhX1fUdu55dyp6CKSRjbEzXB9q0yoclY0vFa
	 WhAnnQJem4VTkHCX62Us7OkuG1Ly/mrGc4u1oukOTebE2ET5IgdAwbDFxKteBsId9Vyxn
	 5IFBn+p8pNK8u1yb+1Ax8jvAd3IzzV4GLQqy7tD3/6DX0LBBpOvdhtCHB4P5HzdR7dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DhxHl5jJMsM+ZsTEHphr5MfPKUriINvPUdrItrmuBP0=;
	b=A5DTTekwtZXsnZlY5d5IqL6VjDfMoU2EitI7MmszgT67wvCLxA3Nc9iFd2j1l1FxpOuC
	 J/Rx0BtoYq2kgKCM6S9HkCLYbk68W0G/cbnq9AD/qG6rDHlP2kCqEDqoOO6A7MxD6JoTo
	 NKhbu+XjLI+73+H3ZmItqw9Ox3pqvFL6psKyHYvqMKmBAmELtF1qpUMtYtcQJDLV1t8wy
	 YWdNmg1MD9LycvsZU8TH40F4lrCB/znVwb3dRsF8MQzuLxxoOsTuP40ZHmy8udaLdZ46H
	 lPcdW/m9C3RlUww30iTPJRPOw61lmNrTDHjYBhHDIq9PbSKp0T0xpMNMR98MwVLE3AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b="DJRXz3M/";
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E681F606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 17:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E681F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=DJRXz3M/
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862b76e3c8cso5754559a34.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 09:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796233673; x=1796838473; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DhxHl5jJMsM+ZsTEHphr5MfPKUriINvPUdrItrmuBP0=;
        b=DJRXz3M/Q5oOR+MplN89rrhEz2XBOETZIEh7JH/Ht9eUFvKj8NYhSXmO+aJqV5J3XI
         ULXtSAF4aVGjBg/CLoVcEJ72l9MqrDgDJAbwRTg6A1bYOB+9AFW1ZHs5QyZf0Q/O7+Ap
         7oHpVw6K7nkNew6Z0Bb6dBJb4gvGmJNIsqQ2VSceT5ieUatkYdLGmVLIeCzlguXwxhPJ
         FIXgEcIWCTN/IaMIKvSN/8cuwhrcboVMPg+4CobXIBIOycXj6osY95UfmWXmBONzeU2v
         YkZRKV25MXty7Vv4yJikgjWkYsCeITTn21cLRejwD/ncEpwk1lMskHjnO5t73MZpGDwo
         ORXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233673; x=1796838473;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DhxHl5jJMsM+ZsTEHphr5MfPKUriINvPUdrItrmuBP0=;
        b=UWwup7l7RMTdAvJQNzQ8fRCDTQ3ssRg+HzR/f+MYqn+gnohjSGm7ZTukob8F9yffXQ
         KmeLoVKoVj85O7bf3JFRkABV7Hyy6ahxis0WmlnOhCm+dzEycW9y4B4QH7Ecd37epThm
         /8XOJ4z5UJSIuGEY+MGQbdXSggAzpiJAdLJgOai6NvdY9+RiCMsfcjYpafwaKqz9M7wJ
         DzWJP4RYZQ1I06cIMuv6WwqfD7vPZkzyQ2kUV0wvgkbGPDVXy/1mhErHl1B9Qg1cjXiF
         L9BuWUjZOkc5Mzebnroeshia1EpyKTZfhiJe9vlM706ScLQtodc9jn5rK5opNpF9YYs9
         HxHg==
X-Forwarded-Encrypted: i=1; AL+hErEqiDJ4YLO8SkxHbpkB2KMBWj+/pjE3DYAB7+4wOhLRKgvUmiKiURM4PzbwTowby38RmyXvzI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yEJK7bRRMepd5gUmr3u3b/yDd3wwuGsx0UDBm0kX341UDMrB0
	VBC0HmSQr3E0bIBf4yQYTimAddulHw1J4uIbhFF23KaGOBemnxQIBxr4TqtP5Xvm7Nc=
X-Gm-Gg: AZFdTZcvAGrUD+bVQK2/jNTbbmfUnWdJL3w+z0hMNYpiY3knPUB4WiKrBRjCLwy1fX8
	wGja39ZKfYEy+dBl9Qvr2RuHk0ptC+ADByytXGSDiz9MO0kuidrLZHOuXhMPSQoeDrjp2+FrKm8
	O67LbZtk0C69nSlcVBcQZIzFWXCbLFFHJErrRFOTaCZ7SKzacO0ziSEckoHdI7OqT0hHbrh7FTb
	AyCvlu/o5B/piXh8vIVZFUFN6uKmC8e2TnkyWk3OMAc+XZu6GlVY14TifCWB5nhc35/bt6GmTUv
	aTJR8kIT6ukGfwj1pm3dpvCdxVqoELRdMR2uxSP0/iQo88pSN91dVTKi1xnDqgZe9U1BSIAP60S
	402O2veA3N6z6V3e1Z5Vb8dUR4df0WpffFGp9QaUHhiQ4E4ceiYFlIjaTelSDDLhL4v0si4SbGv
	I3M128VC//3mIkr9YVnVJowQe5Y3ry51iS86FUvps2t1256EsJVwVjEvfphfcpGwTxAVaWS3G+L
	JadJAFlhdW4uHohxJS1+FmGZUC/EJl5kbPiz1CSqKvBprYdc49FXeAkxHLqLVJhRTNk0qIRksgT
	znCMSBxtZvGaPl1pcg==
X-Received: by 2002:a05:6830:43a0:b0:862:bb04:b567 with SMTP id 46e09a7af769-86315932b63mr42370780a34.29.1796233672675;
        Wed, 02 Dec 2026 09:47:52 -0800 (PST)
Received: from [127.0.1.1] ([2a09:bac6:bf21:3b05::5e1:2c])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm13803946a34.24.2026.12.02.09.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:47:52 -0800 (PST)
From: Chris J Arges <carges@cloudflare.com>
Date: Wed, 02 Dec 2026 11:47:39 -0600
Subject: [PATCH net v4] wireguard: drain per-peer queues with sentinels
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-fix-wg-peer-removal-v4-1-55e7d45fd250@cloudflare.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NQW7CMBAF0Ksgr2vk8SSkZsU9EAszHoOrECM7m
 FYod8ekVVWpWf7Rn/cfInMKnMV29RCJS8ghDjU0bytBZzucWAZXs9BKb5RRIH34lPeTvDInmfg
 Si+1lg57QKKcQQNTPa+Jam9W9GHgUh+9jvh0/mMaX96qdQx5j+pq3C8zlnxm9OFNAguysAqN8S
 +4IO+rjzfneJl5TvMwzRf+BAJchXSFF1rF5b3XT2kUIfyEA6JYhrBBuyHeIpJ1p/kHTND0BEjH
 H+GQBAAA=
X-Change-ID: 20260901-fix-wg-peer-removal-43fc390d0311
To: "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org, 
 kernel-team@cloudflare.com, Chris J Arges <carges@cloudflare.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796233671; l=9967;
 i=carges@cloudflare.com; h=from:subject:message-id;
 bh=cU2hdTGFqWAFkpf5wUkHQ2qS6xu5RxpCDzlxJB7SxME=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgaxY1IIT5oTohBZJmhnVgJo2HsM7Sv
 9I0LdJCgpeGX6gAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QO84MIXqdnBOlN7qFtzbTd4fOZWc2MMfKnnh9fayxo0Xxqvi0g5g6RuO7Ll2cd/OhBhaGQ6sK8M
 JAK3Gj+xUOQY=
X-Developer-Key: i=carges@cloudflare.com; a=openssh;
 fpr=SHA256:Cun99EBiH0EV7wvmfTBF9eDrld2NJx+aD4ScWZ45Q5M

peer_remove_after_dead() flushes device-wide packet crypto and handshake
workqueues while holding RTNL. Unrelated peers can keep those workqueues
busy, delaying removal and other users of RTNL.

After closing packet admission, append an internal sentinel to each of
the peer's TX and RX queues and wait for their completions. The serial
consumers reach each sentinel only after handling all preceding packets.
Reserve an extra queue slot for each sentinel so full queues can drain.

A crypto helper can publish a packet's final state before queuing TX work
or scheduling NAPI. An already-running consumer can process the packet
and its following sentinel during that interval. Guard publication and
notification in RCU read-side sections, then wait for a grace period after
both completions. This finishes those notification calls before flushing
the peer's TX work and disabling NAPI. Use synchronize_net() to expedite
this wait while RTNL is held.

Keep the sentinels on the remover's stack until the consumers finish, and
recognize them before normal packet, keypair and reference handling.
Flush only this peer's handshake work; timer teardown already flushes its
key-clearing work.

Signed-off-by: Chris J Arges <carges@cloudflare.com>
---
Changes in v4:
- Use synchronize_net() for grace period sync
- Clarify and update comments.
- Link to v3: https://patch.msgid.link/20261117-fix-wg-peer-removal-v3-1-36cf733c2d94@cloudflare.com

Changes in v3:
- Use sentinel approach and not use atomic counts for every RX/TX packet.
- Link to v2: https://patch.msgid.link/20260913-fix-wg-peer-removal-v2-1-0cade985245a@cloudflare.com

Changes in v2:
- wait for RX packets to drain from peer’s NAPI queue
- Link to v1: https://patch.msgid.link/20260902-fix-wg-peer-removal-v1-1-7a0190f5cdb1@cloudflare.com
---
 drivers/net/wireguard/peer.c     | 42 ++++++++++++++++++++++++----------------
 drivers/net/wireguard/queueing.c | 10 ++++++++++
 drivers/net/wireguard/queueing.h | 27 ++++++++++++++++++--------
 drivers/net/wireguard/receive.c  |  4 ++++
 drivers/net/wireguard/send.c     |  4 ++++
 5 files changed, 62 insertions(+), 25 deletions(-)

diff --git a/drivers/net/wireguard/peer.c b/drivers/net/wireguard/peer.c
index 1cb502a932e0..0aa17fa0a082 100644
--- a/drivers/net/wireguard/peer.c
+++ b/drivers/net/wireguard/peer.c
@@ -93,6 +93,10 @@ static void peer_make_dead(struct wg_peer *peer)
 
 static void peer_remove_after_dead(struct wg_peer *peer)
 {
+	struct sk_buff tx = { }, rx = { };
+	DECLARE_COMPLETION_ONSTACK(tx_done);
+	DECLARE_COMPLETION_ONSTACK(rx_done);
+
 	WARN_ON(!peer->is_dead);
 
 	/* No more keypairs can be created for this peer, since is_dead protects
@@ -105,28 +109,32 @@ static void peer_remove_after_dead(struct wg_peer *peer)
 	 */
 	wg_timers_stop(peer);
 
-	/* The transition between packet encryption/decryption queues isn't
-	 * guarded by is_dead, but each reference's life is strictly bounded by
-	 * two generations: once for parallel crypto and once for serial
-	 * ingestion, so we can simply flush twice, and be sure that we no
-	 * longer have references inside these queues.
+	/* While is_dead guards against new TX/RX, there may be existing items
+	 * in encryption/decryption queues. To address that, queue a sentinel
+	 * on those queues and wait for completion for both tx/rx queues.
+	 */
+	wg_prev_queue_enqueue_sentinel(&peer->tx_queue, &tx, &tx_done);
+	wg_prev_queue_enqueue_sentinel(&peer->rx_queue, &rx, &rx_done);
+	queue_work_on(wg_cpumask_choose_online(&peer->serial_work_cpu, peer->internal_id),
+		      peer->device->packet_crypt_wq, &peer->transmit_packet_work);
+	napi_schedule(&peer->napi);
+	wait_for_completion(&tx_done);
+	wait_for_completion(&rx_done);
+
+	/* Handle edge cases where a consumer can finish a packet before crypto
+	 * helper schedules the consumer again. Use RCU sync to ensure that all
+	 * notification helpers finish. Expedite the grace period under RTNL.
 	 */
+	synchronize_net();
 
-	/* a) For encrypt/decrypt. */
-	flush_workqueue(peer->device->packet_crypt_wq);
-	/* b.1) For send (but not receive, since that's napi). */
-	flush_workqueue(peer->device->packet_crypt_wq);
-	/* b.2.1) For receive (but not send, since that's wq). */
+	/* Keep the sentinels alive until both consumers have finished. */
+	flush_work(&peer->transmit_packet_work);
 	napi_disable(&peer->napi);
-	/* b.2.1) It's now safe to remove the napi struct, which must be done
-	 * here from process context.
-	 */
+	/* netif_napi_del() must run in process context. */
 	netif_napi_del(&peer->napi);
 
-	/* Ensure any workstructs we own (like transmit_handshake_work or
-	 * clear_peer_work) no longer are in use.
-	 */
-	flush_workqueue(peer->device->handshake_send_wq);
+	/* wg_timers_stop() already flushed clear_peer_work. */
+	flush_work(&peer->transmit_handshake_work);
 
 	/* After the above flushes, a peer might still be active in a few
 	 * different contexts: 1) from xmit(), before hitting is_dead and
diff --git a/drivers/net/wireguard/queueing.c b/drivers/net/wireguard/queueing.c
index 26d235d15235..db3b94e57db7 100644
--- a/drivers/net/wireguard/queueing.c
+++ b/drivers/net/wireguard/queueing.c
@@ -77,6 +77,16 @@ bool wg_prev_queue_enqueue(struct prev_queue *queue, struct sk_buff *skb)
 	return true;
 }
 
+void wg_prev_queue_enqueue_sentinel(struct prev_queue *queue, struct sk_buff *skb,
+				    struct completion *completion)
+{
+	PACKET_CB(skb)->completion = completion;
+	atomic_set_release(&PACKET_CB(skb)->state, PACKET_STATE_DRAIN);
+	/* Reserve an extra slot even if the queue is full. */
+	atomic_inc(&queue->count);
+	__wg_prev_queue_enqueue(queue, skb);
+}
+
 struct sk_buff *wg_prev_queue_dequeue(struct prev_queue *queue)
 {
 	struct sk_buff *tail = queue->tail, *next = smp_load_acquire(&NEXT(tail));
diff --git a/drivers/net/wireguard/queueing.h b/drivers/net/wireguard/queueing.h
index 663b19b78395..253dbe6db506 100644
--- a/drivers/net/wireguard/queueing.h
+++ b/drivers/net/wireguard/queueing.h
@@ -7,6 +7,7 @@
 #define _WG_QUEUEING_H
 
 #include "peer.h"
+#include <linux/completion.h>
 #include <linux/types.h>
 #include <linux/skbuff.h>
 #include <linux/ip.h>
@@ -53,12 +54,16 @@ void wg_packet_encrypt_worker(struct work_struct *work);
 enum packet_state {
 	PACKET_STATE_UNCRYPTED,
 	PACKET_STATE_CRYPTED,
-	PACKET_STATE_DEAD
+	PACKET_STATE_DEAD,
+	PACKET_STATE_DRAIN
 };
 
 struct packet_cb {
 	u64 nonce;
-	struct noise_keypair *keypair;
+	union {
+		struct noise_keypair *keypair;
+		struct completion *completion;
+	};
 	atomic_t state;
 	u32 mtu;
 	u8 ds;
@@ -133,6 +138,10 @@ void wg_prev_queue_init(struct prev_queue *queue);
 /* Multi producer */
 bool wg_prev_queue_enqueue(struct prev_queue *queue, struct sk_buff *skb);
 
+/* Called only after packet admission has stopped. */
+void wg_prev_queue_enqueue_sentinel(struct prev_queue *queue, struct sk_buff *skb,
+				    struct completion *completion);
+
 /* Single consumer */
 struct sk_buff *wg_prev_queue_dequeue(struct prev_queue *queue);
 
@@ -176,27 +185,29 @@ static inline int wg_queue_enqueue_per_device_and_peer(
 
 static inline void wg_queue_enqueue_per_peer_tx(struct sk_buff *skb, enum packet_state state)
 {
-	/* We take a reference, because as soon as we call atomic_set, the
-	 * peer can be freed from below us.
-	 */
+	/* Keep the peer alive across state publication and TX scheduling. */
 	struct wg_peer *peer = wg_peer_get(PACKET_PEER(skb));
 
+	/* Teardown waits for this section after the drain sentinel completes. */
+	rcu_read_lock();
 	atomic_set_release(&PACKET_CB(skb)->state, state);
 	queue_work_on(wg_cpumask_choose_online(&peer->serial_work_cpu, peer->internal_id),
 		      peer->device->packet_crypt_wq, &peer->transmit_packet_work);
 	wg_peer_put(peer);
+	rcu_read_unlock();
 }
 
 static inline void wg_queue_enqueue_per_peer_rx(struct sk_buff *skb, enum packet_state state)
 {
-	/* We take a reference, because as soon as we call atomic_set, the
-	 * peer can be freed from below us.
-	 */
+	/* Keep the peer alive across state publication and RX scheduling. */
 	struct wg_peer *peer = wg_peer_get(PACKET_PEER(skb));
 
+	/* Teardown waits for this section after the drain sentinel completes. */
+	rcu_read_lock();
 	atomic_set_release(&PACKET_CB(skb)->state, state);
 	napi_schedule(&peer->napi);
 	wg_peer_put(peer);
+	rcu_read_unlock();
 }
 
 #ifdef DEBUG
diff --git a/drivers/net/wireguard/receive.c b/drivers/net/wireguard/receive.c
index 824bbefce61c..beca1e6308dd 100644
--- a/drivers/net/wireguard/receive.c
+++ b/drivers/net/wireguard/receive.c
@@ -452,6 +452,10 @@ int wg_packet_rx_poll(struct napi_struct *napi, int budget)
 	       (state = atomic_read_acquire(&PACKET_CB(skb)->state)) !=
 		       PACKET_STATE_UNCRYPTED) {
 		wg_prev_queue_drop_peeked(&peer->rx_queue);
+		if (unlikely(state == PACKET_STATE_DRAIN)) {
+			complete(PACKET_CB(skb)->completion);
+			break;
+		}
 		keypair = PACKET_CB(skb)->keypair;
 		free = true;
 
diff --git a/drivers/net/wireguard/send.c b/drivers/net/wireguard/send.c
index 67d01478eb76..e72264b64e72 100644
--- a/drivers/net/wireguard/send.c
+++ b/drivers/net/wireguard/send.c
@@ -270,6 +270,10 @@ void wg_packet_tx_worker(struct work_struct *work)
 	       (state = atomic_read_acquire(&PACKET_CB(first)->state)) !=
 		       PACKET_STATE_UNCRYPTED) {
 		wg_prev_queue_drop_peeked(&peer->tx_queue);
+		if (unlikely(state == PACKET_STATE_DRAIN)) {
+			complete(PACKET_CB(first)->completion);
+			break;
+		}
 		keypair = PACKET_CB(first)->keypair;
 
 		if (likely(state == PACKET_STATE_CRYPTED))

---
base-commit: 0e4c3240b03093264d501ab24c65726d29921987
change-id: 20260901-fix-wg-peer-removal-43fc390d0311

Best regards,
--  
Chris J Arges <carges@cloudflare.com>

