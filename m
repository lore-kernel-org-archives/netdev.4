Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612453;
	b=DNx1I+ao/B3KI6h9EyjOwOj6erdpsp1RhmYN7651Fu4tT9rLfS2v+TAyeI+zqDvsyuZj
	 TeV1BDbpdPeAdn2Q6cr5nk3cijwndbQVTJQchIE+jOkquF+XJ2q4YgxQvWhYinLYc0BeP
	 VYxZzu6zav0d8TW4MZwp6PjO2bRF4H0nlFBIlO4366PzUPCm5bxuILLMbNPQVjeOVVJFe
	 SVUBk5fWf51TkfgoQKaf7QYlGJZmOcsM2+KEShW53+qZNC2dRg2Cme7R/0ktTOTMJye5x
	 vEpAdHCbZKxgHYZlTCyS1fh6n5GkDXBQhgDc/l1iOWJxQviBo+DQqrrHr0TN2Bgm+Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lhfje33gmv1FltsTp6oeCFvRHvvF6w2vVl6xvbL5mYM=;
	b=WoMJnWpBMN9vcuhmWRzr2Dl8d6NY2DWGaE0+BG/jdrGgijBHtCcJefx+HyA35U9MJ6m9
	 BBGebON163jlmhkHInZrRRUq6pchM7dpbZS/wi/4/pQZdetiqTEa7Zw3qYCorjkuCHDi+
	 VYXDY3hWvcTtcbvoBrPLXXbWwFVUvCS290Kb/zJ7gi1FGxvnAOEvuYZI7XyDHHI9BVS8a
	 zduGBPQ7tC7/0Hb6XtmGRSicGSzOteSB0vASH7uDhSL3pWcUvTiXiiZZMwRwkjuO5EJvt
	 z9QBmmeOV0c4y08/0WEjgSlGKuslbHEdBc9RP84SO5IeetqoWQYKAqtGCvmdH9Urb2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxLiJzF5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451D2606A68E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxLiJzF5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DDC51F000DB;
	Fri, 18 Dec 2026 16:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612452;
	bh=lhfje33gmv1FltsTp6oeCFvRHvvF6w2vVl6xvbL5mYM=;
	h=From:To:Cc:Subject:Date;
	b=lxLiJzF56N0LuZuZVvI6YozTHaQnxWov/JZlnOSnBrVRdB3Ljr10B6jKuKK1C4u+g
	 hoCCR+VfEX6sbROB83v8BwiaEofr7p/HNumuAvQBZhhMGYV9GTXfptoe9GvZbCDebu
	 PLxTBJZvl+wmIIWG8NSCzFonjuKqdpCIIoIX1WPOKXGYT9HhLhN8iRb4DlYBEPKFhu
	 tqFNiAa+Kkd3KCkir1RJ/mndffAHei8NCz5lYFhd7U0vHgt9p78k83RUJP9h0ozVwn
	 bOdKm5Oq3WBuwtUiqD4fmy+ukSajEbBWmwXtTE9nTbo+H3qTRgEI3kamkuUru7wbSn
	 gtpRtyZ3p3B0A==
From: Sasha Levin <sashal@kernel.org>
To: Jiri Pirko <jiri@resnulli.us>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net] rocker: fix lock recursion in ofdpa_fib4_abort()
Date: Fri, 18 Dec 2026 11:47:30 -0500
Message-ID: <20261218164731.3543850-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

ofdpa_fib4_abort() holds ofdpa->flow_tbl_lock while it calls
ofdpa_flow_tbl_del(), which takes the same lock again. Once an IPv4 route
is offloaded to a rocker port, the first non-default IPv4 rule hangs the
rocker workqueue with irqs off and rtnl held:

  WARNING: possible recursive locking detected
  kworker/u16:0/13 is trying to acquire lock:
  (&ofdpa->flow_tbl_lock){....}-{3:3}, at: ofdpa_flow_tbl_del+0xb3/0x2d0
  but task is already holding lock:
  (&ofdpa->flow_tbl_lock){....}-{3:3}, at: ofdpa_fib4_abort+0x80/0x290
   ofdpa_flow_tbl_del+0xb3/0x2d0
   ofdpa_fib4_abort+0x1da/0x290
   rocker_router_fib_event_work+0x1c8/0x2d0

Past the lock, ofdpa_flow_tbl_del() would free the entry twice, as it's
passed the table entry itself. The loop also dereferences
flow_entry->fi, which is NULL for the /32 routes of IPv4 neighbours.

Move the matching entries to a local list under the lock. After dropping
it, send a waiting delete command for each entry and free it once. Skip
entries without a fib_info.

Found with slockdep, a static lock-order checker. The report above is
from an unmodified kernel with lockdep and KASAN, in QEMU 8.2.2 with
its emulated rocker switch, after these steps on a down rocker port:

  ip addr add 192.0.2.1/24 dev <port>
  ip rule add from 198.51.100.0/24 table 100

A permanent neighbour instead of the address gives a KASAN NULL
pointer oops in ofdpa_fib4_abort(). The fix was tested against both
in that setup, not on real hardware or with selftests.

Fixes: 936bd486564a ("rocker: use FIB notifications instead of switchdev calls")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/rocker/rocker_ofdpa.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/rocker/rocker_ofdpa.c b/drivers/net/ethernet/rocker/rocker_ofdpa.c
index 1e0558bd78c3b..68a1ded469677 100644
--- a/drivers/net/ethernet/rocker/rocker_ofdpa.c
+++ b/drivers/net/ethernet/rocker/rocker_ofdpa.c
@@ -2752,6 +2752,8 @@ static void ofdpa_fib4_abort(struct rocker *rocker)
 	struct ofdpa_port *ofdpa_port;
 	struct ofdpa_flow_tbl_entry *flow_entry;
 	struct hlist_node *tmp;
+	HLIST_HEAD(del_list);
+	struct fib_nh *nh;
 	unsigned long flags;
 	int bkt;
 
@@ -2760,21 +2762,29 @@ static void ofdpa_fib4_abort(struct rocker *rocker)
 
 	spin_lock_irqsave(&ofdpa->flow_tbl_lock, flags);
 	hash_for_each_safe(ofdpa->flow_tbl, bkt, tmp, flow_entry, entry) {
-		struct fib_nh *nh;
-
 		if (flow_entry->key.tbl_id !=
 		    ROCKER_OF_DPA_TABLE_ID_UNICAST_ROUTING)
 			continue;
+		if (!flow_entry->fi)
+			continue;
 		nh = fib_info_nh(flow_entry->fi, 0);
 		ofdpa_port = ofdpa_port_dev_lower_find(nh->fib_nh_dev, rocker);
 		if (!ofdpa_port)
 			continue;
 		nh->fib_nh_flags &= ~RTNH_F_OFFLOAD;
-		ofdpa_flow_tbl_del(ofdpa_port,
-				   OFDPA_OP_FLAG_REMOVE | OFDPA_OP_FLAG_NOWAIT,
-				   flow_entry);
+		hash_del(&flow_entry->entry);
+		hlist_add_head(&flow_entry->entry, &del_list);
 	}
 	spin_unlock_irqrestore(&ofdpa->flow_tbl_lock, flags);
+
+	hlist_for_each_entry_safe(flow_entry, tmp, &del_list, entry) {
+		nh = fib_info_nh(flow_entry->fi, 0);
+		ofdpa_port = ofdpa_port_dev_lower_find(nh->fib_nh_dev, rocker);
+		flow_entry->cmd = ROCKER_TLV_CMD_TYPE_OF_DPA_FLOW_DEL;
+		rocker_cmd_exec(ofdpa_port->rocker_port, false,
+				ofdpa_cmd_flow_tbl_del, flow_entry, NULL, NULL);
+		kfree(flow_entry);
+	}
 	ofdpa->fib_aborted = true;
 }
 
-- 
2.53.0

