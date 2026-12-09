Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796874972;
	b=CNJ5SdIL1v9qqes6Eof/6n2k33OuT9NP8l/m8IILtcVDnKkUtlY4uZ0zanaJK5/6mu2i
	 xRvyNKH5aNHouv9bayPjSuoKQjjSzT6pTE/iyvSugXXwor7u1/UTEMP7YuHctRxxzAn/g
	 6f/d6N6Qx6KNOqAnq3R/ZoFacxV4isxQSTBE8aKIaX7/ma6z5Tg46qDKEmzDwL9Jh3hr6
	 b5ewddQ76D0yMQQJsppcQLwbS0Jckh8ydICiNA5//luZYWGPtGWor3wkR1XBXRq6nAZtB
	 33GasVhjP7/tiRu3kOH09CbIV/QzTdZ182TMAh1sbBgikjYUNM+vEyh+rV8GIrHdlmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874972;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RxOdxq6LftnQlDgnsEKv0upSbgtVR8OEh2NXVx6ytKY=;
	b=oYwggffur+3JUtOShILly7XcTH1mJ5L8wlHNi5aAP1U9e5WgaIXJWQJgn3afjzZD+0nB
	 YK9w61P+Ba8d2MKuwmKgkjKDnqtOjjtmex6u5W3Dl013xODDkK/NVRysUmohuIfACNbJ3
	 obBuxPkPycT5tEKz9CqpBsGD9bLbgEUZ+NLXZL+6CnjTqwjzuVf43fjum27O2PHt8WGbS
	 sj3XmDg/M1J4xSWLhKRdagyzaOuct1gSOGzFjFRN3TQToCU/bVotfz6wcDroLrtwwClTB
	 x9RjwkBu/q7X0TJZt09TJfNvs2IvGg8UaOy8XtHblyrEh29wuA6iXXhHZz2UQ+rVmeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbiyaxWA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB7A606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbiyaxWA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796874971;
	b=b5xdfx6zHNhAg0g4OhpDkZWYnQpcqtDpht5hOn3rH02StafGL+aAOBC/SNEcy5Fa7Czm
	 Wifr1UdL+XPL2YLy8SdphMhkNKT9aMEQxxe6a36AnvJhpmGoiZNHG7RGzsgF/4SZMkoTH
	 GZVONruhRzYu7T+XcMoh1boEYd4O9ORpFQK3KC0RHucRMkn3CrHg3f/z9RahU028ZUJQR
	 Hy8k2cvXROyfKmOUyqhWyzD66B2LeVr4cJSALdmE+yhVNLTvgJ8pkH9YqkGU6Rd3QDzxb
	 /4PugtIw1hlJSrERpVjZAxqcXDuWfcJdMHpu9IaXVv2NZAZZpumNXvWk5zxIYsM1/rw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796874971;
	h=DKIM-Signature:Received:MIME-Version:Content-Type:Message-Id:
	 X-B4-Tracking:X-Change-ID:From:Date:Subject:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RxOdxq6LftnQlDgnsEKv0upSbgtVR8OEh2NXVx6ytKY=;
	b=kcwEEKDqTgFNS/M/1vj3FhCH0hjRI+fjNg8s1bolBGw22Q1hPvGJsZjo08Tk2C4Ctx4s
	 XH65/77MZbBn+tqwdN+Crfmy6DrglRKiWHLJwCQA3M1iI3zcJmfCyh9NfO/AlPKpLl0vx
	 6gu0CTUuCibRszEbWHO7O7Th0kcqQMsgXaOpKkdFfhHkld23SCF8t+HikWOjPyrI265Ca
	 2O7ehxsNWJEfWENjRhGs647UnJRtA0MwplMvuCNAtkbJhu/KTjGVezbxNswpVIH4+5yJL
	 6wYgtCmjvh+aCvwy5i+xHHQaN57+ea829N5Y6y95Qvvw/r0sawTNRXqvAJoOxXp6FaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D2FC1F0092B;
	Thu, 10 Dec 2026 03:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874971;
	bh=RxOdxq6LftnQlDgnsEKv0upSbgtVR8OEh2NXVx6ytKY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XbiyaxWAvvcQqPuYOdhi3hvTxm/kD+otTSOHEa6QnpCn2pIw9CER2w9yGP2bfpXGx
	 WktYxZ4gX8Ege64Vsw4+3ltRjAZjgWAdgrUWHo3HT98DeLcPnC3x+ktyMiJ8l/YIwR
	 yGJg579Y6O05BZjcul3cSRfkPKx38FWKYQXBiaiG1E6sqo5RNDDwEvibEe42L7hRH4
	 mRYrUzkX/N8+N5DpE3xVNmTUJ0rKQhh8ZR1FXKG9GwIkjcwIokKmDSuJCdQXLGY4DN
	 BM4tkPdlO7FhNuEzHLDFXoRXSxUxf6ZjoaUhAWPbP8mtUPX62OKCslArPN+/vR3eN9
	 oI05RP54pM5OA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E1EB51D70;
	Thu, 10 Dec 2026 03:56:10 +0000 (UTC)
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
Message-Id: <20261210-sched-taprio-v2c-v2-1-7042eb1abe72@certik.com>
X-B4-Tracking: v=1; b=H4sIAN0QGmsC/yWMSwrDMAwFrxK0rsARaRa9SunCH6VWKXaw3BAIu
 XvtdjnDe3OAchFWuA0HFN5EJacGdBnAR5uejBIaAxmaRxoNqo8csNq1SMaNPF7DFGierDOLg3Z
 bCy+y/5J3SFzh8Zf6cS/2tcf6zFlldMUmH7tSTqHm/Mbu4Ty/C17h6ZkAAAA=
X-Change-ID: 20261210-sched-taprio-v2c-5d4d264ab0fb
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Wed, 09 Dec 2026 14:04:44 +0000
Subject: [PATCH net v2] net/sched: taprio: check the usable txtime window
To: netdev@vger.kernel.org
Cc: vinicius.gomes@intel.com, jhs@mojatatu.com, jiri@resnulli.us, 
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
 vedang.patel@intel.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796870365; l=7657;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=EUcTRpjuK/5ciD/ZUvnk92GMJsXRoouUY4Bpua2zDQg=;
 b=AoVzxcXyIQ1YQyW82KlRzKF4s6e8Wh/Q7NkujJBCFWFZA0R/Whu+RAGIR1W4lDT0QYoowPUlY
 LVUM3Rxu7NJBoHKzHmJO60xB4NDhWvlOuFxLmL/XnZ7oirSFKle6JVn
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
search at the cycle boundary and compare against the usable window.
A packet that fits no active entry takes the existing drop path.

A link speed change can make the search and retry loop disagree if
they compute the packet duration separately. Pass one duration from
the caller so both checks use the same value.

When a future admin schedule replaces an oper schedule, the search
can use a time before the admin base. A negative signed remainder then
puts the apparent cycle end one cycle late, allowing a packet into an
entry whose real window is too short. Normalize the remainder and
start searching the admin schedule no earlier than its base time.

An unprivileged user can trigger the lockup in a user and network
namespace with one packet. A peer can trigger it by eliciting a large
reply when the host has such a schedule configured.

A reproducer is available on request.

Fixes: 4cfd5779bd6e ("taprio: Add support for txtime-assist mode")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Changes in v2:
- Pass one packet duration into the search, addressing Sashiko's
  speed-change finding.
- Normalize the cycle remainder and clamp an oper-to-admin search to
  the admin base, addressing Sashiko's future-base finding.
- Remove the stale search comment. Raw gate-duration accounting is a
  separate reporting and max-SDU issue; enqueue checks the clipped
  window.
- v1: https://lore.kernel.org/r/20261205-sched-taprio2-v1-1-09c11317bcad@certik.com

Tested on net 39938b43216:
- In the future-admin-base case, base sent one 6,250-byte UDP packet
  with no qdisc drop; v2 dropped it.
- The original 1,400-byte reproducer timed out on base; v2 sent the
  packet and exited normally.
- A 45-second speed stress completed with 51,746 changes on base and
  51,103 on v2; neither run hit the race.
- taprio.json: 12 pass, 0 fail, 2 dependency skips on both sides.
- W=1 sch_taprio.o built on x86_64 and i386 with zero warnings on
  both sides. The v2 bzImage booted in KVM. Strict checkpatch reported
  0 errors, 0 warnings and 0 checks.

This was found and the fix prepared with AI coding tools (OpenAI Codex
agents, with review by Claude). I went over the analysis, the review
and the patch before signing off.

 net/sched/sch_taprio.c | 35 +++++++++++++++++------------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 4f69ef3d8..50edeaa3c 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -228,13 +228,15 @@ static void switch_schedules(struct taprio_sched *q,
 }
 
 /* Get how much time has been already elapsed in the current cycle. */
-static s32 get_cycle_time_elapsed(struct sched_gate_list *sched, ktime_t time)
+static s64 get_cycle_time_elapsed(struct sched_gate_list *sched, ktime_t time)
 {
 	ktime_t time_since_sched_start;
-	s32 time_elapsed;
+	s64 time_elapsed;
 
 	time_since_sched_start = ktime_sub(time, sched->base_time);
-	div_s64_rem(time_since_sched_start, sched->cycle_time, &time_elapsed);
+	div64_s64_rem(time_since_sched_start, sched->cycle_time, &time_elapsed);
+	if (time_elapsed < 0)
+		time_elapsed += sched->cycle_time;
 
 	return time_elapsed;
 }
@@ -244,7 +246,7 @@ static ktime_t get_interval_end_time(struct sched_gate_list *sched,
 				     struct sched_entry *entry,
 				     ktime_t intv_start)
 {
-	s32 cycle_elapsed = get_cycle_time_elapsed(sched, intv_start);
+	s64 cycle_elapsed = get_cycle_time_elapsed(sched, intv_start);
 	ktime_t intv_end, cycle_ext_end, cycle_end;
 
 	cycle_end = ktime_add_ns(intv_start, sched->cycle_time - cycle_elapsed);
@@ -323,10 +325,6 @@ static void taprio_update_queue_max_sdu(struct taprio_sched *q,
 	}
 }
 
-/* Returns the entry corresponding to next available interval. If
- * validate_interval is set, it only validates whether the timestamp occurs
- * when the gate corresponding to the skb's traffic class is open.
- */
 static struct sched_entry *find_entry_to_transmit(struct sk_buff *skb,
 						  struct Qdisc *sch,
 						  struct sched_gate_list *sched,
@@ -334,19 +332,18 @@ static struct sched_entry *find_entry_to_transmit(struct sk_buff *skb,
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
-	s32 cycle_elapsed;
+	s64 cycle_elapsed;
 	int tc, n;
 
 	tc = netdev_get_prio_tc_map(dev, skb->priority);
-	packet_transmit_time = length_to_duration(q, qdisc_pkt_len(skb));
 
 	*interval_start = 0;
 	*interval_end = 0;
@@ -364,11 +361,11 @@ static struct sched_entry *find_entry_to_transmit(struct sk_buff *skb,
 		curr_intv_end = get_interval_end_time(sched, admin, entry,
 						      curr_intv_start);
 
-		if (ktime_after(curr_intv_start, cycle_end))
+		if (!ktime_before(curr_intv_start, cycle_end))
 			break;
 
 		if (!(entry->gate_mask & BIT(tc)) ||
-		    packet_transmit_time > entry->interval)
+		    packet_transmit_time > ktime_sub(curr_intv_end, curr_intv_start))
 			continue;
 
 		txtime = entry->next_txtime;
@@ -416,7 +413,8 @@ static bool is_valid_interval(struct sk_buff *skb, struct Qdisc *sch)
 	admin = rcu_dereference(q->admin_sched);
 
 	entry = find_entry_to_transmit(skb, sch, sched, admin, skb->tstamp,
-				       &interval_start, &interval_end, true);
+				       &interval_start, &interval_end,
+				       length_to_duration(q, qdisc_pkt_len(skb)), true);
 	rcu_read_unlock();
 
 	return entry;
@@ -491,7 +489,7 @@ static long get_packet_txtime(struct sk_buff *skb, struct Qdisc *sch)
 	rcu_read_lock();
 	admin = rcu_dereference(q->admin_sched);
 	sched = rcu_dereference(q->oper_sched);
-	if (admin && ktime_after(minimum_time, admin->base_time))
+	if (admin && !ktime_before(minimum_time, admin->base_time))
 		switch_schedules(q, &admin, &sched);
 
 	/* Until the schedule starts, all the queues are open */
@@ -509,7 +507,7 @@ static long get_packet_txtime(struct sk_buff *skb, struct Qdisc *sch)
 		entry = find_entry_to_transmit(skb, sch, sched, admin,
 					       minimum_time,
 					       &interval_start, &interval_end,
-					       false);
+					       packet_transmit_time, false);
 		if (!entry) {
 			txtime = 0;
 			goto done;
@@ -520,8 +518,9 @@ static long get_packet_txtime(struct sk_buff *skb, struct Qdisc *sch)
 		txtime = max_t(ktime_t, txtime, interval_start);
 
 		if (admin && admin != sched &&
-		    ktime_after(txtime, admin->base_time)) {
+		    !ktime_before(txtime, admin->base_time)) {
 			sched = admin;
+			minimum_time = max_t(ktime_t, minimum_time, admin->base_time);
 			sched_changed = true;
 			continue;
 		}
-- 
2.43.0


