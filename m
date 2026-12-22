Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964400;
	b=WbH9vMHuxdGKKXDSEUxnNG3Nuhid/pdI9heor3ejjEsRVnnkirAYtHKACitUpIRrhHPB
	 o2frNTRVDS3brDDsis0oavW/ojTLKHAmKDlWIeR8FZMkcn7J4lOlzjX7ZwLqZSg+5Ls4U
	 oYq/7Lvy9QissbMESqt0hcwcFwOJ379kRTJToc8H4hex3eCcWSH7p1qn2vUkz4YrsC3oI
	 9trFi1kfn2e8Y089Fg6XduNuW8VwNPjzpNYH2d+GoRYW7T7hU8JkMTp583cyRSJxezt4s
	 PNMLrTRXUJ9uR/QABu4wyUE4Knrl6mIeaMsuOsmzGM8Mftv8md3fjWRXxWwa7o93YEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7alTAXbQha0v77aqXTPw18DWOWuB6y/2+DiydgcmplU=;
	b=fu7QzXeXl+gsyn5o4/kZwU95AKYENnTxpawyDj9h573oYfWZmdwyABwefBfgwFDOc9ik
	 /tKErh5O5j3jjzjw+0zgStfzV+sBo+stMx0BTk527X1wV0oOrSMTFDjkkjQB6VvtQlcGe
	 h1neUjKyYIi872Mglixui/Zt4PKw49PVXi7h7EbcuTCx57CaHFxBwWkjxdsNKa2tacz7j
	 gg5PWEpW5rWYKcYJcGobmkS7ZDSdNgodPlHIpaKzXEWs4qwjK47cKUHYiHzKUu1JO0QWf
	 QAlvum0zbfmfHVNLWt7Mqevx8zJLfmxH7KjKf3W7WtyLXDDhNd6XqOmeJPgA9thR5wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXTn7NK4;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A00606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 18:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXTn7NK4
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so384956eec.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 10:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964399; x=1798569199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7alTAXbQha0v77aqXTPw18DWOWuB6y/2+DiydgcmplU=;
        b=gXTn7NK4UyCwnddriaayWR2URFmRxkMlJaZi3cznZHlygUTPsQm2TlnXcnf5pH7PqE
         EtmgLq0bbldH53VAFLQSyYLXWq1nkJXrZzx77ACN5PjR+YXazC0dJnIChKz1cBlxxOPu
         Fy0wF27geSnCGW/1LJ99FJcmeuBKCUq/U40jNoQurCJDLdXoK1bRHq2TA3zV3J0Lgbyp
         gd4qiVjpRa6cMzu5C3gWRlH5Sy/FJZU070O2zdODVDd1m7ENltEZfPwwZVY0GWYGTBRo
         +Sq7r4TGpvF4TcFQDanjKofKxEdmG6GKjBeGX3cJjiDMbb45yJinU7UA2lQ0BZ6lV8W9
         TMlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964399; x=1798569199;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7alTAXbQha0v77aqXTPw18DWOWuB6y/2+DiydgcmplU=;
        b=j/OXnUjQp+vrLTRzM41k2o9up9SrcBpwalqAG2HzIONyzW5bFGYnC3YTZQDFUTh8ke
         XxnK1XqQ76ZrS0d5V9H1/9gYhJ/dnVX/GMg3mG6/Y2TsjPcN/7L+hnGPG471dziIf17T
         85IIUOR5P2tLwn8Dn+bc+R4IAKsfY432zz8UKyEaO/H0vPGzHY+Us7LR+VNbLm8HTwgc
         8ZIioJLtF/aZYYcbInQeJOAvOGwHONaXGdDv8uWebb9n0W70kfGkEjtg8yqf6+Qv8/zV
         20MVXdpdDzdiupgpEDM5qYAUQYlPvThWgfEwOasddOKDW3M/DW2rtLu7rsKci3/amyu4
         xqfA==
X-Forwarded-Encrypted: i=1; AL+hErGVNVD/snqKNfUWn35ir8vp44q3V37UbxtltVypHg6NG2IIPVWwr1DyZ2Jq2b//YvyNXqL8VAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwRiu4vWi+gF3kOx+N8Y9w+dK9EoarKpNgCmFn26hxhQPslU2G
	vtx/3tIYw6mu7eaBHtAOLUOv/fwpBD0splyZ10qVmPmyPYfvcP743gKhSOxheQgEFRI=
X-Gm-Gg: AZFdTZeBrix5Oj7zp1eH54riPpNhYZTvufSj8E+/A7BgAjhhI7ROZGfkOTSaR75XwCE
	Hu+xEq3gAgtDGo/AsDWNGqItS0PTDzLTxITWj+k3fK31yKS3sifbxlNip0A2IVRKzcRBbTRpXJV
	t2+vOCSZXfqiV+d6O0wvAYK88/BugBvkMX4BMyl2oHn2V7GwaLNZYlgYG3x/ferEFNU3ZhhpGWv
	m0wwk2ECJ8DdL7Sfh6CEOAweJjRWYUNdg6DAZiNqnPIa31AF/2YXFckedtCtWYw/uEw6TZ8GOcy
	+4dWm9o3IdcUm0xTYh1QEt3D/G50CL3Qo3aNnggs6Ri9wp1vzYv/B2Z+Ri2JPt3j/Dvat1TR/es
	+Y+piNUAPGQW6Xj2LHRp/tl+WDcBBX0mMRHy7c/W27Rkje1bsCZtWMWRGOYghcOVMSxxQ0zn719
	forC4L9xtV3MEilqa+mU1GsYripPKvunFDZkqDuC3Pck3ud5aNTAN0XbfL5XQ2Yti6i4OaLk9r/
	7a97GpSyrh4e6coYf/HVoDO2U3hrz/YjNn/uBpiVl7O1PoqZTEdSJjC0PUVB6ixXN1wLlZJCYy5
	rLx92oVIzunv7d0xFBt9CY0UA4rGwjoJDgpvrXRK3zFIdSXr3NqnikNFBjNP3SU6qTRZtb7dzOf
	T6A==
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38b2783ccdfmr4008921eec.9.1797964398988;
        Tue, 22 Dec 2026 10:33:18 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm38020943eec.12.2026.12.22.10.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:33:18 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kai Aizen <kai.aizen.dev@gmail.com>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net
Subject: [PATCH net] tipc: fix use-after-free of the neighbor monitor
Date: Tue, 22 Dec 2026 18:33:07 +0000
Message-ID: <20261222183307.698638-1-zhangjiayi1014@gmail.com>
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

bearer_disable() calls tipc_mon_delete() under RTNL, which clears
tn->monitors[bearer_id] and frees the monitor at once. The packet
receive path uses the same pointer without RTNL:

  softirq                          bearer_disable()
  -------                          ----------------
  tipc_rcv()
    tipc_node_write_unlock()
      tipc_mon_peer_up()
        mon = tipc_monitor()
                                   tipc_mon_delete()
                                     monitors[bearer_id] = NULL
                                     kfree(mon)
        write_lock_bh(&mon->lock)

  BUG: KASAN: slab-use-after-free in _raw_write_lock_bh
   tipc_mon_peer_up
   tipc_node_write_unlock
   tipc_rcv
   tipc_udp_recv

For an Ethernet bearer tipc_disable_l2_media() calls synchronize_net()
before the monitor is deleted, which waits for the normal receive path.
For a UDP bearer nothing waits.

Make monitors[] an RCU pointer. The functions that are called without RTNL
look it up and use the monitor under rcu_read_lock(), and so does
tipc_mon_remove_peer(). The others are called under RTNL and use
rtnl_dereference(). tipc_mon_delete() frees the monitor with kfree_rcu().
The rcu_head is the first member, because kfree_rcu() needs its offset to
be below 4096, and the hash table that was first is already 4096 bytes long
on 64-bit.

A reader can find no monitor at all. tipc_mon_peer_up(), tipc_mon_rcv(),
tipc_mon_prep() and tipc_mon_get_state() did not check for that. A reader
can also find a monitor that tipc_mon_delete() has already emptied, with
mon->self set to NULL. Read mon->self under mon->lock and check it. This
makes get_self() unused, so remove it.

tipc_mon_create() published the monitor before it was initialized. Do it
last.

The __rcu annotation, tipc_monitor_rtnl() with its callers, the check for a
missing monitor in tipc_mon_peer_up(), and the removal of get_self() are
taken from v3 of a patch by Kai Aizen, see the link below.

Fixes: 35c55c9877f8 ("tipc: add neighbor monitoring framework")
Reported-by: Kai Aizen <kai.aizen.dev@gmail.com>
Closes: https://lore.kernel.org/all/80ae67e96de2f702028e5bacc89db4575e1531ca.1777559945.git.kai.aizen.dev@gmail.com/
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
v3 of Kai Aizen's patch is from 2026-04-30 and has no newer version:
https://lore.kernel.org/all/80ae67e96de2f702028e5bacc89db4575e1531ca.1777559945.git.kai.aizen.dev@gmail.com/
New here are the rcu_read_lock() sections, the check for a missing monitor
in tipc_mon_rcv(), tipc_mon_prep() and tipc_mon_get_state(), the check of
mon->self under mon->lock, kfree_rcu() in place of synchronize_rcu(), and
the publication at the end of tipc_mon_create(). The last two were asked
for in the comments on v3.

Tested on 7.4-rc6 with net/tipc of 9e74372f2d5d, with KASAN and lockdep, in
QEMU: two namespaces with a UDP bearer, one of them disables and enables
the bearer all the time. The test kernels had a test-only delay of 500 ms
in tipc_mon_peer_up().
  7.4-rc6 without this patch: the KASAN report above
  with this patch:            90 times disabled and enabled, the link came
                              up again, no report
In a second test with this patch the monitor was active (threshold 1), so
that the nodes exchange domain records, and another process dumped it
through netlink: 25 times disabled and enabled, 126 dumps, no report.

AI tools assisted with the analysis, the code and the changelog.

 net/tipc/core.h    |    2 -
 net/tipc/monitor.c |  122 ++++++++++++++++++++++++++++++++++------------------
 2 files changed, 80 insertions(+), 44 deletions(-)

diff --git a/net/tipc/core.h b/net/tipc/core.h
index 9ce5f9f..cd582f7 100644
--- a/net/tipc/core.h
+++ b/net/tipc/core.h
@@ -109,7 +109,7 @@ struct tipc_net {
 	u32 num_links;
 
 	/* Neighbor monitoring list */
-	struct tipc_monitor *monitors[MAX_BEARERS];
+	struct tipc_monitor __rcu *monitors[MAX_BEARERS];
 	int mon_threshold;
 
 	/* Bearer list */
diff --git a/net/tipc/monitor.c b/net/tipc/monitor.c
index 1465ef1..b6f63fb 100644
--- a/net/tipc/monitor.c
+++ b/net/tipc/monitor.c
@@ -85,6 +85,7 @@ struct tipc_peer {
 };
 
 struct tipc_monitor {
+	struct rcu_head rcu;
 	struct hlist_head peers[NODE_HTABLE_SIZE];
 	int peer_cnt;
 	struct tipc_peer *self;
@@ -99,7 +100,12 @@ struct tipc_monitor {
 
 static struct tipc_monitor *tipc_monitor(struct net *net, int bearer_id)
 {
-	return tipc_net(net)->monitors[bearer_id];
+	return rcu_dereference(tipc_net(net)->monitors[bearer_id]);
+}
+
+static struct tipc_monitor *tipc_monitor_rtnl(struct net *net, int bearer_id)
+{
+	return rtnl_dereference(tipc_net(net)->monitors[bearer_id]);
 }
 
 const int tipc_max_domain_size = sizeof(struct tipc_mon_domain);
@@ -192,13 +198,6 @@ static struct tipc_peer *get_peer(struct tipc_monitor *mon, u32 addr)
 	return NULL;
 }
 
-static struct tipc_peer *get_self(struct net *net, int bearer_id)
-{
-	struct tipc_monitor *mon = tipc_monitor(net, bearer_id);
-
-	return mon->self;
-}
-
 static inline bool tipc_mon_is_active(struct net *net, struct tipc_monitor *mon)
 {
 	struct tipc_net *tn = tipc_net(net);
@@ -351,15 +350,19 @@ static void mon_assign_roles(struct tipc_monitor *mon, struct tipc_peer *head)
 
 void tipc_mon_remove_peer(struct net *net, u32 addr, int bearer_id)
 {
-	struct tipc_monitor *mon = tipc_monitor(net, bearer_id);
-	struct tipc_peer *self;
 	struct tipc_peer *peer, *prev, *head;
+	struct tipc_monitor *mon;
+	struct tipc_peer *self;
 
+	rcu_read_lock();
+	mon = tipc_monitor(net, bearer_id);
 	if (!mon)
-		return;
+		goto out;
 
-	self = get_self(net, bearer_id);
 	write_lock_bh(&mon->lock);
+	self = mon->self;
+	if (!self)
+		goto exit;
 	peer = get_peer(mon, addr);
 	if (!peer)
 		goto exit;
@@ -385,6 +388,8 @@ void tipc_mon_remove_peer(struct net *net, u32 addr, int bearer_id)
 	mon_assign_roles(mon, head);
 exit:
 	write_unlock_bh(&mon->lock);
+out:
+	rcu_read_unlock();
 }
 
 static bool tipc_mon_add_peer(struct tipc_monitor *mon, u32 addr,
@@ -421,11 +426,18 @@ static bool tipc_mon_add_peer(struct tipc_monitor *mon, u32 addr,
 
 void tipc_mon_peer_up(struct net *net, u32 addr, int bearer_id)
 {
-	struct tipc_monitor *mon = tipc_monitor(net, bearer_id);
-	struct tipc_peer *self = get_self(net, bearer_id);
-	struct tipc_peer *peer, *head;
+	struct tipc_peer *self, *peer, *head;
+	struct tipc_monitor *mon;
+
+	rcu_read_lock();
+	mon = tipc_monitor(net, bearer_id);
+	if (!mon)
+		goto out;
 
 	write_lock_bh(&mon->lock);
+	self = mon->self;
+	if (!self)
+		goto exit;
 	peer = get_peer(mon, addr);
 	if (!peer && !tipc_mon_add_peer(mon, addr, &peer))
 		goto exit;
@@ -436,21 +448,26 @@ void tipc_mon_peer_up(struct net *net, u32 addr, int bearer_id)
 	mon_assign_roles(mon, head);
 exit:
 	write_unlock_bh(&mon->lock);
+out:
+	rcu_read_unlock();
 }
 
 void tipc_mon_peer_down(struct net *net, u32 addr, int bearer_id)
 {
-	struct tipc_monitor *mon = tipc_monitor(net, bearer_id);
-	struct tipc_peer *self;
-	struct tipc_peer *peer, *head;
+	struct tipc_peer *self, *peer, *head;
 	struct tipc_mon_domain *dom;
+	struct tipc_monitor *mon;
 	int applied;
 
+	rcu_read_lock();
+	mon = tipc_monitor(net, bearer_id);
 	if (!mon)
-		return;
+		goto out;
 
-	self = get_self(net, bearer_id);
 	write_lock_bh(&mon->lock);
+	self = mon->self;
+	if (!self)
+		goto exit;
 	peer = get_peer(mon, addr);
 	if (!peer) {
 		pr_warn("Mon: unknown link %x/%u DOWN\n", addr, bearer_id);
@@ -473,6 +490,8 @@ void tipc_mon_peer_down(struct net *net, u32 addr, int bearer_id)
 	mon_assign_roles(mon, head);
 exit:
 	write_unlock_bh(&mon->lock);
+out:
+	rcu_read_unlock();
 }
 
 /* tipc_mon_rcv - process monitor domain event message
@@ -480,13 +499,13 @@ exit:
 void tipc_mon_rcv(struct net *net, void *data, u16 dlen, u32 addr,
 		  struct tipc_mon_state *state, int bearer_id)
 {
-	struct tipc_monitor *mon = tipc_monitor(net, bearer_id);
 	u16 new_member_cnt, new_gen, acked_gen, arrv_dlen;
 	struct tipc_mon_domain *arrv_dom = data;
 	struct tipc_mon_domain dom_bef;
 	bool probing = state->probing;
 	int i, applied_bef, new_dlen;
 	struct tipc_mon_domain *dom;
+	struct tipc_monitor *mon;
 	struct tipc_peer *peer;
 
 	state->probing = false;
@@ -520,7 +539,14 @@ void tipc_mon_rcv(struct net *net, void *data, u16 dlen, u32 addr,
 	if (!more(new_gen, state->peer_gen) && !probing)
 		return;
 
+	rcu_read_lock();
+	mon = tipc_monitor(net, bearer_id);
+	if (!mon)
+		goto out;
+
 	write_lock_bh(&mon->lock);
+	if (!mon->self)
+		goto exit;
 	peer = get_peer(mon, addr);
 	if (!peer || !peer->is_up)
 		goto exit;
@@ -562,22 +588,26 @@ void tipc_mon_rcv(struct net *net, void *data, u16 dlen, u32 addr,
 	mon_assign_roles(mon, peer_head(peer));
 exit:
 	write_unlock_bh(&mon->lock);
+out:
+	rcu_read_unlock();
 }
 
 void tipc_mon_prep(struct net *net, void *data, int *dlen,
 		   struct tipc_mon_state *state, int bearer_id)
 {
-	struct tipc_monitor *mon = tipc_monitor(net, bearer_id);
 	struct tipc_mon_domain *dom = data;
-	u16 gen = mon->dom_gen;
-	u16 len;
+	struct tipc_monitor *mon;
+	u16 gen, len;
 
-	/* Send invalid record if not active */
-	if (!tipc_mon_is_active(net, mon)) {
+	rcu_read_lock();
+	mon = tipc_monitor(net, bearer_id);
+	if (!mon || !tipc_mon_is_active(net, mon)) {
+		/* Send invalid record if not active */
 		dom->len = 0;
-		return;
+		goto out;
 	}
 
+	gen = mon->dom_gen;
 	/* Send only a dummy record with ack if peer has acked our last sent */
 	if (likely(state->acked_gen == gen)) {
 		len = dom_rec_len(dom, 0);
@@ -586,7 +616,7 @@ void tipc_mon_prep(struct net *net, void *data, int *dlen,
 		dom->gen = mon_cpu_to_le16(gen);
 		dom->ack_gen = mon_cpu_to_le16(state->peer_gen);
 		dom->member_cnt = 0;
-		return;
+		goto out;
 	}
 	/* Send the full record */
 	read_lock_bh(&mon->lock);
@@ -595,26 +625,30 @@ void tipc_mon_prep(struct net *net, void *data, int *dlen,
 	memcpy(data, &mon->cache, len);
 	read_unlock_bh(&mon->lock);
 	dom->ack_gen = mon_cpu_to_le16(state->peer_gen);
+out:
+	rcu_read_unlock();
 }
 
 void tipc_mon_get_state(struct net *net, u32 addr,
 			struct tipc_mon_state *state,
 			int bearer_id)
 {
-	struct tipc_monitor *mon = tipc_monitor(net, bearer_id);
+	struct tipc_monitor *mon;
 	struct tipc_peer *peer;
 
-	if (!tipc_mon_is_active(net, mon)) {
+	rcu_read_lock();
+	mon = tipc_monitor(net, bearer_id);
+	if (!mon || !tipc_mon_is_active(net, mon)) {
 		state->probing = false;
 		state->monitoring = true;
-		return;
+		goto out;
 	}
 
 	/* Used cached state if table has not changed */
 	if (!state->probing &&
 	    (state->list_gen == mon->list_gen) &&
 	    (state->acked_gen == mon->dom_gen))
-		return;
+		goto out;
 
 	read_lock_bh(&mon->lock);
 	peer = get_peer(mon, addr);
@@ -627,6 +661,8 @@ void tipc_mon_get_state(struct net *net, u32 addr,
 		state->list_gen = mon->list_gen;
 	}
 	read_unlock_bh(&mon->lock);
+out:
+	rcu_read_unlock();
 }
 
 static void mon_timeout(struct timer_list *t)
@@ -649,11 +685,11 @@ static void mon_timeout(struct timer_list *t)
 int tipc_mon_create(struct net *net, int bearer_id)
 {
 	struct tipc_net *tn = tipc_net(net);
+	struct tipc_mon_domain *dom;
 	struct tipc_monitor *mon;
 	struct tipc_peer *self;
-	struct tipc_mon_domain *dom;
 
-	if (tn->monitors[bearer_id])
+	if (tipc_monitor_rtnl(net, bearer_id))
 		return 0;
 
 	mon = kzalloc_obj(*mon, GFP_ATOMIC);
@@ -665,7 +701,6 @@ int tipc_mon_create(struct net *net, int bearer_id)
 		kfree(dom);
 		return -ENOMEM;
 	}
-	tn->monitors[bearer_id] = mon;
 	rwlock_init(&mon->lock);
 	mon->net = net;
 	mon->peer_cnt = 1;
@@ -678,22 +713,23 @@ int tipc_mon_create(struct net *net, int bearer_id)
 	timer_setup(&mon->timer, mon_timeout, 0);
 	mon->timer_intv = msecs_to_jiffies(MON_TIMEOUT + (tn->random & 0xffff));
 	mod_timer(&mon->timer, jiffies + mon->timer_intv);
+	rcu_assign_pointer(tn->monitors[bearer_id], mon);
 	return 0;
 }
 
 void tipc_mon_delete(struct net *net, int bearer_id)
 {
+	struct tipc_monitor *mon = tipc_monitor_rtnl(net, bearer_id);
 	struct tipc_net *tn = tipc_net(net);
-	struct tipc_monitor *mon = tipc_monitor(net, bearer_id);
-	struct tipc_peer *self;
 	struct tipc_peer *peer, *tmp;
+	struct tipc_peer *self;
 
 	if (!mon)
 		return;
 
-	self = get_self(net, bearer_id);
 	write_lock_bh(&mon->lock);
-	tn->monitors[bearer_id] = NULL;
+	RCU_INIT_POINTER(tn->monitors[bearer_id], NULL);
+	self = mon->self;
 	list_for_each_entry_safe(peer, tmp, &self->list, list) {
 		list_del(&peer->list);
 		hlist_del(&peer->hash);
@@ -705,7 +741,7 @@ void tipc_mon_delete(struct net *net, int bearer_id)
 	timer_shutdown_sync(&mon->timer);
 	kfree(self->domain);
 	kfree(self);
-	kfree(mon);
+	kfree_rcu(mon, rcu);
 }
 
 void tipc_mon_reinit_self(struct net *net)
@@ -714,7 +750,7 @@ void tipc_mon_reinit_self(struct net *net)
 	int bearer_id;
 
 	for (bearer_id = 0; bearer_id < MAX_BEARERS; bearer_id++) {
-		mon = tipc_monitor(net, bearer_id);
+		mon = tipc_monitor_rtnl(net, bearer_id);
 		if (!mon)
 			continue;
 		write_lock_bh(&mon->lock);
@@ -800,7 +836,7 @@ msg_full:
 int tipc_nl_add_monitor_peer(struct net *net, struct tipc_nl_msg *msg,
 			     u32 bearer_id, u32 *prev_node)
 {
-	struct tipc_monitor *mon = tipc_monitor(net, bearer_id);
+	struct tipc_monitor *mon = tipc_monitor_rtnl(net, bearer_id);
 	struct tipc_peer *peer;
 
 	if (!mon)
@@ -829,7 +865,7 @@ int tipc_nl_add_monitor_peer(struct net *net, struct tipc_nl_msg *msg,
 int __tipc_nl_add_monitor(struct net *net, struct tipc_nl_msg *msg,
 			  u32 bearer_id)
 {
-	struct tipc_monitor *mon = tipc_monitor(net, bearer_id);
+	struct tipc_monitor *mon = tipc_monitor_rtnl(net, bearer_id);
 	char bearer_name[TIPC_MAX_BEARER_NAME];
 	struct nlattr *attrs;
 	void *hdr;
-- 
2.53.0

