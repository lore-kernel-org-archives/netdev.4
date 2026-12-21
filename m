Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845438;
	b=0qrIBqcN9sefEEl9B68m1b6b4aaMN5n70FElV+sBVvj/49R3Ia8BbN2mXGbsJzBHFMOr
	 9tQpvRQhr9lw10QfWyBgiPYCu+8tJBBws8m5KsNSGupg3MCnKAopYcSEskc0LduN78F/O
	 HOxxY4qZ5hHdfaBwA7aoSdgNCtwSvnfLKtwvhmu67E5JWECwzBmaj6JZm2bQkzoxbeMDC
	 Qd4+Iaet2AhjuuS5QdRNkmuqUB66lExNoEjgpfRjTd7Kyco/gxZHoDjAQH50ahXQ+Xwvb
	 3QKGxeRmq8aowA//qGgfiUHazjM7hqXHtdAU7SdjJ0beWqXjQCOhnZvnD9uC0o2fwhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845438;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vnzoZZA75nzVEJbSUxK2RidCv6qkUkS2FMb2rNK6OXs=;
	b=0FhkvgJSe5fHnPCcFlyxKVELKxBhtzLAqvpSaB4UHfKYwbcC7z9ypESOwV+J+JULq8ah
	 Pswk2X/4wZ01fZtgd8p5bwLQzASA0kBH6XAiNFEXlLJkGZxydlIxd+0v6cJKuemq6LEtp
	 r0HEFwrYP9eQd1HS2YGx7Alszmtuk1yt7Wqv3waZ5LkKeTmJKyGZap/GZ8BqLbub3qMee
	 FpMHOqbGOctW1eT6KMTRdNqRdijRUj6IsXqOUyawjUR8nzjbQa3McaE0zmlMPKmPTIm3n
	 Tg+1bSFyqyT0PCseKeNYssqN9Nq0A35s4I2b1umWfkepohk4xiaxAMJzKu1YiZAp1hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E82B6606A335
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82B6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app2 (Coremail) with UTF8SMTP id IQEQrMBGDsi08ShrQUINAA--.31547S2;
	Mon, 21 Dec 2026 17:30:28 +0800 (CST)
Received: from pride-PowerEdge-R740.. (unknown [222.20.126.129])
	by gateway (Coremail) with SMTP id _____wDn1Eqy8Shrch0WAA--.4832S2;
	Mon, 21 Dec 2026 17:30:26 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: netdev@vger.kernel.org,
	sashal@kernel.org,
	richardcochran@gmail.com,
	horatiu.vultur@microchip.com,
	daniel.machon@microchip.com,
	UNGLinuxDriver@microchip.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Quan Sun <m202672221@hust.edu.cn>,
	Lei Guo <M202572300@hust.edu.cn>
Subject: [PATCH] net: lan966x: fix ptp_skbs double decrement on a stale TX skb
Date: Mon, 21 Dec 2026 17:30:24 +0800
Message-ID: <20261221093024.3047258-1-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:IQEQrMBGDsi08ShrQUINAA--.31547S2
Authentication-Results: app2; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxAF17CFy7AF47tF47JFy7ZFb_yoWrJF48pF
	4rX398t34vqw13Aan7Ka40vw4fGF48K3s5CFWxGrnxCr15GrWxur10k3ya9r1DJrsYqF13
	Xw1Utr98CF1DXFDanT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHYb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxV
	WxJVW8Jr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26r4UJVWxJr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r1q6r43Mx
	kIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I8I
	3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWxJVW8Jr1lIxAI
	cVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07UGzuXUUUUU=
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

lan966x_ptp_txtstamp_old_release() reclaims the slot of skbs that have
been queued for more than LAN966X_PTP_TIMEOUT, and it runs under
port->tx_skbs.lock only, before lan966x_ptp_txtstamp_request() takes
lan966x->ptp_ts_id_lock.

lan966x_ptp_txtstamp_release(), which the xmit error paths call, then
decrements lan966x->ptp_skbs unconditionally before unlinking the skb.

A single increment can therefore be balanced by two decrements: the
transmitting thread queues a two-step skb, gets delayed past the timeout
(preemption with no lock held, or the non-FDMA lan966x_port_inj_ready()
poll), a concurrent xmit on the same port purges the now stale skb and
subtracts its slot, and when the stalled xmit finally fails it subtracts
the same slot again through lan966x_ptp_txtstamp_release().

ptp_skbs is a u16 guarded by an equality-only test against
LAN966X_MAX_PTP_ID, so the underflow makes the counter wrap and the
512-slot admission check fails open instead of fail-closed.

Take the purge under ptp_ts_id_lock so that the reclaim and the error
path release are serialized, and make lan966x_ptp_txtstamp_release()
drop the slot only when the skb is still on the queue.  Checking
skb->next under tx_skbs.lock also avoids the
__skb_unlink() on an already unlinked skb, which would dereference NULL.

Fixes: 33575065401d ("net: lan966x: release the in-flight slot of a stale TX skb")
Reported-by: Lei Guo <M202572300@hust.edu.cn>
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 .../ethernet/microchip/lan966x/lan966x_ptp.c  | 30 +++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c b/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
index 9be2cfe6f..1fd39cf55 100644
--- a/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
+++ b/drivers/net/ethernet/microchip/lan966x/lan966x_ptp.c
@@ -413,9 +413,16 @@ int lan966x_ptp_txtstamp_request(struct lan966x_port *port,
 	if (rew_op != IFH_REW_OP_TWO_STEP_PTP)
 		return 0;
 
-	purged = lan966x_ptp_txtstamp_old_release(port);
-
 	spin_lock_irqsave(&lan966x->ptp_ts_id_lock, flags);
+
+	/*
+	 * Reclaim the slots of stale skbs under ptp_ts_id_lock, so that this
+	 * accounting and lan966x_ptp_txtstamp_release() are serialized against
+	 * each other.  Otherwise a skb that is purged here while its xmit is
+	 * still in flight gets its slot subtracted a second time when that xmit
+	 * fails and calls lan966x_ptp_txtstamp_release().
+	 */
+	purged = lan966x_ptp_txtstamp_old_release(port);
 	lan966x->ptp_skbs -= purged;
 	if (lan966x->ptp_skbs == LAN966X_MAX_PTP_ID) {
 		spin_unlock_irqrestore(&lan966x->ptp_ts_id_lock, flags);
@@ -445,9 +452,22 @@ void lan966x_ptp_txtstamp_release(struct lan966x_port *port,
 	unsigned long flags;
 
 	spin_lock_irqsave(&lan966x->ptp_ts_id_lock, flags);
-	port->ts_id--;
-	lan966x->ptp_skbs--;
-	skb_unlink(skb, &port->tx_skbs);
+
+	/*
+	 * The skb may already have been reclaimed by
+	 * lan966x_ptp_txtstamp_old_release() from a concurrent xmit on the same
+	 * port, in which case its slot has been accounted for.  Only release it
+	 * if it is still queued; __skb_unlink() on an already unlinked skb
+	 * dereferences NULL pointers.
+	 */
+	spin_lock(&port->tx_skbs.lock);
+	if (skb->next) {
+		__skb_unlink(skb, &port->tx_skbs);
+		port->ts_id--;
+		lan966x->ptp_skbs--;
+	}
+	spin_unlock(&port->tx_skbs.lock);
+
 	spin_unlock_irqrestore(&lan966x->ptp_ts_id_lock, flags);
 }
 

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.43.0

