Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798018595;
	b=rjmzIKrpzIXA51rGxi1q/ovLbNvjAPleBYUg2eTh2U8bg9jn3pX8X03pQEr2BlLDGv6N
	 8UxXvUGZ5AB1/X0HVBKzLayqc700+LqqRb9QM8/tbe9sqIZM+2X7P1ZW9B2mZE9jnpNvf
	 3aM7QXzf/ymIDSkcsaLZIlinAREM3lhRH1dNNFin70icMM+yMQ4ft8hthPhjtuqwhTzlV
	 51WW5i89J0F3YAtbDt7w/2YxqXOne61nfkmUf6kJGfq9F6qmzYZM4KGCele3AgXNUl/Yc
	 jj+avjur6J9vxCzXBur4zIKfY47g4QgQzH340hCHvoiW/TVhst/EQiNXbHHHtawQb2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018595;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IvnLtyAm3v+GGHb17/dan14Ef+yMlr+zt2cUx8tNOcE=;
	b=vzHcV1aShY9Hu3qf9SqhBJOXVf3z23kkmvxEIJyheymsVu5JO5ejSTSaupW0SQ77lGiA
	 k15vMG8EZqJ7PfIZjANMeox2fZSE0F+Av1ynrR/t3RbnPN3gfcx3FfT7v+NlM3W+xxya7
	 n2ncJgUvGqXcJmVDvcF7N4WBd3MCqVaLw+xQTEqPs0/n/qX/oEm8hL8Vq7TKGhfuotCQV
	 yVxyzZCocPUGFiGQt9TM6PSM/DuLI//Mpeolj3E4+bHK7XmEl9mbgH+og05XfY2G8O3F0
	 dqs5xwatBZcSziyL5Z9JPAGukSwkLI3QdZvoRW5zm6cTPAoOMsADvgQ84xwqUGSq29A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1C1iOms;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EBC606A334
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1C1iOms
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798018595;
	b=AMgcsIvOJj4rYyaUWW41L2f/+vFLnG0S4hjZOcbtWkLcoobBLpLBTPw0sa3yBatGZzBx
	 B3JY9WSQ9qOrVXssJc6HNLH21ZluHnQWsGksBhJPDNM/jumAZiVAMlWiJl6jk35+OkCmp
	 ac3Mtpjzf5NCLaGsLFNExuakb5kw19lQN7yIsSXupgCysLh78Fz9h9AehLVLyCVwx+Who
	 peUFUJiQFpTFoG6Int96VGlQdNUMagyQpDRgzcCcL0ux7Uzw2aeTeVVDhv6A+/SIKwRm6
	 33VVLxO6m8Amv6YRbuTRbmrnWM2V64+gDUFlo8WHeTpYKppIaOTyB56JJgKj+oxvuTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798018595;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IvnLtyAm3v+GGHb17/dan14Ef+yMlr+zt2cUx8tNOcE=;
	b=qurfvjvb51EPPJt8Php5yUJW92DeZU4Xw9uqBGXynpT7VMstx1GDyl5iPpZGjZr4Zk2T
	 4UirSiD+HQHqGSrUDQ/dy6Z6O29pnQWhXq1girBabmCs/3WEd6zZFZeo0rog8vjG3Wnpi
	 bb+fUWUCxTNw1Bn8APWPHQ47H73cVq6bVhlnxPl+LcjCupqnhzHy0B51qY8lj0L4V7Gsd
	 2tCfx5sx2gUlnSpKQZYzzXLLgvdsTOXppLFQ+RVmL7f4J6H3Raodob6mYfmoRGXyk+7WK
	 uM4vudRHv+A9mbiDp5i1j1AoQDGWYHcfBhKmQALZQ8Qoha1oFjny7pxTFARYLlPZmkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8390B1F000D9;
	Wed, 23 Dec 2026 09:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798018595;
	bh=IvnLtyAm3v+GGHb17/dan14Ef+yMlr+zt2cUx8tNOcE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=S1C1iOms37UgEMRpvriNywoz8d8dZ1BPh8OvGGR6UTC8Pc5ktT34pwsudL+Jd9jcR
	 SD5YoTKlLFMuR1LyyLvM9QZfcIqzgh1kdLYtZApBZ2uKylxvmzjfukTWpmoxcxJUVJ
	 twsnKLnjxXy/1PVFgnNfKLwYiryuHdfSB6FxCqTh47DU4I4tYSdPVqU0pjdYB59Vpu
	 me2s/YnI0c7nQtYpW8xu9BAd4SQ3zguc8NmWKlpg2OcBAvpUK3o4pllKEAU9DPBRTw
	 FBC+1DCNs9I9iGNZvSNBVoaSCtTDZ+Nvu8kU6JoLiUiD0qiIJN2mCcRqVRdv/M8PvY
	 f6kiGUbTQpsFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F22356F09;
	Wed, 23 Dec 2026 09:36:34 +0000 (UTC)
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
Message-Id: <20261223-sched-taprio-v4-v4-1-9bd59cd70801@certik.com>
X-B4-Tracking: v=1; b=H4sIAFKVK2sC/yWMywrCMBBFf6XM2gFNYyH+irjIY2pGJCmZtAil/
 26iy3O49+wgVJgEbsMOhTYWzqmBPg3go01PQg6NQZ3VdFFqRPGRAla7FM64aSRtHM3maiY9Qns
 thWb+/Ip3SFTh8Zeyuhf52lt95qwQumKTj10JpVBzfmP3cBxfHaeYW5gAAAA=
X-Change-ID: 20261223-sched-taprio-v4-e49bef959643
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Wed, 23 Dec 2026 09:35:44 +0000
Subject: [PATCH net v4] net/sched: taprio: check the usable txtime window
To: netdev@vger.kernel.org
Cc: vinicius.gomes@intel.com, jhs@mojatatu.com, jiri@resnulli.us, 
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
 vedang.patel@intel.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798018386; l=4873;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=6LuDypM48xJ2po2plulxhyouzyLR7EYsez3DQ+RdbQg=;
 b=jWOCyYzyGkH3KzzCFcPDCcw+W1GKxA2C+SpfqPKYa1nr1RhRhdJYG/exAfpdgK6I0V3IMWow+
 JithAUvMIsFDmYtWL7Kog2jreSi0Jte7bO4dGIALAqA4wIMVOECifAR
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com
Content-Transfer-Encoding: 7bit

From: Dickson Wu <dickson.wu@certik.com>

In txtime-assist mode, find_entry_to_transmit() compares a packet's
transmission time with the configured entry interval. A cycle can end
an entry earlier, leaving a window shorter than the packet. The
function still selects that entry, and get_packet_txtime() retries
one cycle at a time while holding the qdisc lock. It never finds a
window that fits.

The search also considers an entry starting exactly at the cycle end,
even though the schedule restarts at its first entry there. Stop the
search at the cycle boundary and compare the packet duration against
the positive usable window. Keep the configured interval as a second
limit: a cycle extension can make the computed window longer than the
entry, and accepting a longer packet can cross an admin handover. A
packet that fits no active entry takes the existing drop path.

A link speed change can make the search and retry loop disagree if
they compute the packet duration separately. Pass one duration from
the caller so both checks use the same value.

An unprivileged user can trigger the lockup in a user and network
namespace with one packet.

A reproducer is available on request.

This bug was found and the fix prepared with AI coding tools (OpenAI Codex
agents, with review by Claude).

Fixes: 4cfd5779bd6e ("taprio: Add support for txtime-assist mode")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Changes in v4:
- Keep the original bounded usable-window fix and one-duration check.
- Reject a nonpositive computed window before subtracting its endpoints.
- Retain the configured entry interval as an upper bound when an extension
  makes the computed window longer than the interval.
- Remove the admin fallback and extended-oper-cycle probe. Their far-future
  searches could run a very long retry loop and delay later packets sharing an
  entry. The unpatched net tip already drops packets which fit only those
  extended windows.
- Leave the projected-candidate limitation in the review's third example as
  it is on the unpatched tip; this patch does not add that path.
- v3: https://lore.kernel.org/r/20261218-sched-taprio-txtime-v3-1-ab3d6f3adc4d@certik.com
- v2: https://lore.kernel.org/r/20261210-sched-taprio-v2c-v2-1-7042eb1abe72@certik.com
- v1: https://lore.kernel.org/r/20261205-sched-taprio2-v1-1-09c11317bcad@certik.com

 net/sched/sch_taprio.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 9902a87c28fa..50788289e4c2 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -355,19 +355,18 @@ static struct sched_entry *find_entry_to_transmit(struct sk_buff *skb,
 						  ktime_t time,
 						  ktime_t *interval_start,
 						  ktime_t *interval_end,
+						  ktime_t packet_transmit_time,
 						  bool validate_interval)
 {
-	ktime_t curr_intv_start, curr_intv_end, cycle_end, packet_transmit_time;
+	ktime_t curr_intv_start, curr_intv_end, cycle_end;
 	ktime_t earliest_txtime = KTIME_MAX, txtime, cycle, transmit_end_time;
 	struct sched_entry *entry = NULL, *entry_found = NULL;
-	struct taprio_sched *q = qdisc_priv(sch);
 	struct net_device *dev = qdisc_dev(sch);
 	bool entry_available = false;
 	s32 cycle_elapsed;
 	int tc, n;
 
 	tc = netdev_get_prio_tc_map(dev, skb->priority);
-	packet_transmit_time = length_to_duration(q, qdisc_pkt_len(skb));
 
 	*interval_start = 0;
 	*interval_end = 0;
@@ -385,11 +384,13 @@ static struct sched_entry *find_entry_to_transmit(struct sk_buff *skb,
 		curr_intv_end = get_interval_end_time(sched, admin, entry,
 						      curr_intv_start);
 
-		if (ktime_after(curr_intv_start, cycle_end))
+		if (!ktime_before(curr_intv_start, cycle_end))
 			break;
 
 		if (!(entry->gate_mask & BIT(tc)) ||
-		    packet_transmit_time > entry->interval)
+		    packet_transmit_time > entry->interval ||
+		    !ktime_after(curr_intv_end, curr_intv_start) ||
+		    packet_transmit_time > ktime_sub(curr_intv_end, curr_intv_start))
 			continue;
 
 		txtime = entry->next_txtime;
@@ -437,7 +438,8 @@ static bool is_valid_interval(struct sk_buff *skb, struct Qdisc *sch)
 	admin = rcu_dereference(q->admin_sched);
 
 	entry = find_entry_to_transmit(skb, sch, sched, admin, skb->tstamp,
-				       &interval_start, &interval_end, true);
+				       &interval_start, &interval_end,
+				       length_to_duration(q, qdisc_pkt_len(skb)), true);
 	rcu_read_unlock();
 
 	return entry;
@@ -530,7 +532,7 @@ static long get_packet_txtime(struct sk_buff *skb, struct Qdisc *sch)
 		entry = find_entry_to_transmit(skb, sch, sched, admin,
 					       minimum_time,
 					       &interval_start, &interval_end,
-					       false);
+					       packet_transmit_time, false);
 		if (!entry) {
 			txtime = 0;
 			goto done;
-- 
2.43.0

