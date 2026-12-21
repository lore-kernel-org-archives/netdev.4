Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857727;
	b=UB4D/VB+OOBwSTyIUGo4dRMw+MhD07IW0TEBBuFK7NRITTZ5L3VFORU7ZUabLzINwJwR
	 UAl8zafQDcsaSvofQXjO/ymNWcMyIX9kZjRvnk+2c0wLC2oPqXNEB25wLsIuusre70CUU
	 W/DQHarWnbaJ6GYUiP0pjyknNrQ4gMf1GE2fGjdnXZUSaT3w+iBjzsCxSedipfr2DXhhU
	 a4MMphXUm58KvjqP60UKmgDF5GPaeDbmeGSgQ9QQIfxe/5hITK+GXTCpDZAhVEJ3d55Uj
	 +QqnW6X6haDIdPE+EboQDaACFPb5NhbfwoX0Jl5rjBD6Lv5KqnZeux5LnrefOn450LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2jjGMmVBEj+Yv1Atz2cXIuiio2upHDChE3BhLh3RR1I=;
	b=CWnFHk/GfPXzxGDEauXtJ53eVG1j5psQCC9SnEgtaFvbGpReZhn5Mo8bpYej/7g+Ddfh
	 AYE5YkY24B5IXi95Ru4fIlkhECAQffWR/QLC2m0YtNO6GZuCcKefGpMWj9NgyZscqhfYw
	 tCse+BLDtlnUiGDM6lntQCmTR3UUQUvuOg848i9CI6skp1+wcuG4KlhroM1ntnJ5UbPql
	 Sghs/XmXZIMvdXxZrLsnLbGSdbgXrPAi2ApVL69KAfHTWTswDjqgjGSD0ptj+JBfNba1Q
	 XmH5ksl2+zqIJRFOaFZK4/eD75mI1L67ryILykbB0bkAr5AJ2Vx0iwE3D+KJx+TCMEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=RFs9pT8n;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E473606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E473606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=RFs9pT8n
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5397886c88.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 04:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797857726; x=1798462526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2jjGMmVBEj+Yv1Atz2cXIuiio2upHDChE3BhLh3RR1I=;
        b=RFs9pT8ngzk9u6e9PK1xbeP2+2C1esEeJV0efZH4vYMWC3nvW/4gXPVW7znDSaXVsF
         b/Z8aEK5TSKLk2uKNtMiqaUCNW1lWR6AYunvLnT169K2+pzCzoV66vhTCZ/SXVYE9r/Y
         J7DFLCL7TVc8MxvHGkYST7ZyNtiWU0CF/wni8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857726; x=1798462526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2jjGMmVBEj+Yv1Atz2cXIuiio2upHDChE3BhLh3RR1I=;
        b=qRX/9ZtFQykYFpH0CH3iRqClxQwTQFVF1RUiivC5TJ9fJohqatgCtLHIttRCnzKuyv
         sPHhkmLKitMnj3H296J88fpHQTL1J/aJVojNJhgHpnQ6QJGpbj+GPOvzgPngWAQG3sSF
         +fpPv/zaXvQWwR1Sbb8ucQ4lc2Pd6oI+IpDOslZ/3qUDYzh7wEk5r7ZKQkE4Wk4c072/
         l0BcEd38BVZRJR72Zk+4TRf/uEKo0Dw6JI/l5vIzg6hSmLwlmIYCD3PMMcEJXiYl56oc
         hoJF6woy8Ta3HLaqdFBemFwKTJhAtZWro2ADqPhgptkgnRu/A9/bkYZ4HhNcXlK/JEQe
         BLCg==
X-Gm-Message-State: AB4q+uEuTsryEiJfTkY3ALZeOx6J1Aim04/Mr1ANjl57aUCXOFzZUut4
	3qUqYiju+gK0A6+lGDrecaZcGMY9pob37+0vZ3EswCZEYh8UPJZFZd2E44zIXVaZP8Di7fTXiWs
	cbd0=
X-Gm-Gg: AZFdTZd8JCZ0dmBnakiVf4YdTCfCw4eloJtCs3ASgp/pbm+PGf2CuZCBgLqrU9siXrj
	6rSFb6cZlmXDRIG4vqT7wdW75GjRQnIAE9pzlbAMbGxOMRn5iJi3ohj+tRWbXERZRvXdve29BCh
	pqIzNEsmZ6+rHvfqupGIR2SC0GdUG4QXlt2llMv24hB+ZTMBlp3Irg+fdgtT+f/Lt2JzOY/viqQ
	XRXUo2DWwLGrn01DIJDJ8Wwlv3TH8afvsVujjorZOQkmU2pY+FDsjHVyNkup5l+8ZBXQFXIrhHK
	UpY66mk3t6hL/T/A0pdqsCfDNQJhs9y8ZVgIF71tG1JjWg8qP6PUKaEOiGKaGazS4Kppg3/c/UC
	iRWvfMefRRNovvCRNROOj0vBddeBgfvGsEGrl+TOnOF7Ip68QD9TAlDP/iRau/kO28fdVALbSpa
	WXZTcmpNz+9SFP3b/lGwc06CHX0jl825cFmHziieZCtCRGsx/MweSUAeIjBS0eVqjT36/NvVD7g
	xdEsthuujqHYQpD6xsT3pm8veBPjgxzWyQRMKDFe8n1BDy+w3v66dJQh6i1DDNYYRAMAZFFoxra
	NM1FuTWM7yfAvAqeJZnnBgv45DyYTVjQfKMJYIKb5JGbdleBEtYPqJ9w
X-Received: by 2002:a05:701b:450e:20b0:19a:20d3:a3d6 with SMTP id a92af1059eb24-1c149f98210mr6590140c88.1.1797857726388;
        Mon, 21 Dec 2026 04:55:26 -0800 (PST)
Received: from exu-caveira.tail33bf8.ts.net ([2804:14d:5c54:4d67::2000])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm28870792c88.11.2026.12.21.04.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:55:26 -0800 (PST)
From: Victor Nogueira <victor@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	sashiko-bot <sashiko-bot@kernel.org>
Subject: [PATCH net-next v5 1/6] net/sched: fq: skip empty rounds in the deficit refill loop
Date: Mon, 21 Dec 2026 09:55:11 -0300
Message-ID: <QDISC-TIAE.v5.r0.20261218103652-1@mojatatu.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <QDISC-TIAE.v5.r0.20261218103652@mojatatu.com>
References: <QDISC-TIAE.v5.r0.20261218103652@mojatatu.com>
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

This is a followup of commit 8f735d64382d ("net/sched: bound qdisc_pkt_len
to prevent qdisc soft lockup") as reported by Sashiko.

The issue: fq_dequeue() refills the head flow one quantum per iteration
until it has credit. With a quantum of 256 and a size table that inflates
the packet length to QDISC_PKT_LEN_MAX (1 MiB), one dequeue over 8192
flows spins under the qdisc lock with BH disabled for milliseconds.

The Fix: while no flow of the old list can be served, a round gives every
flow one quantum and leaves the list order unchanged, so the rounds still
owed can be computed from the current head and added to every flow in one
pass. fq_skip_rounds() does that once this dequeue call has visited a flow
of old_flows without credit FQ_SKIP_ROUNDS_THRESH times (the scan runs on
the 8th visit, after 7 one-quantum refills).

An empty flow gets the credit it would have had when detached by the
one-quantum loop. It stays in the list and is detached on its normal
visit, so the throttle, drop and detach paths do not need to know about
the bulk pass. A packet that arrives for such a flow before its visit is
queued as an old flow: it is not moved to new_flows and does not get
the flow_refill_delay credit top-up.

The scan stops at the first flow that can already be served, and at the
first flow that is not in the current band (fq_flow_add_tail() would move
it). While a one-quantum refill in this call leaves a non-empty flow with
positive credit on the current band's old_flows, the scan cannot skip
anything, so it is not tried again until that flow leaves the list
unserved. Visits are counted only on old_flows, and the next scan is
allowed only after as many visits as flows the last scan looked at. A
scan whose credit add is a single quantum does nothing the normal refill
loop would not do, so it returns without the second pass.

Some context: all flows share the same quantum, so a scan needs a single
divide, plus one per empty flow that is about to be detached. With 8192
flows behind a size table, the longest fq_dequeue() goes from 11.2 ms to
45 us and the total time in fq_dequeue() during the drain goes from
165 ms to 4.0 ms.

The bulk pass skips the gaps between credit levels. If a flow that
becomes servable is throttled instead of served, the same dequeue call
can still visit the list once per level; this series does not bound that
case. No Fixes: tag: the one-quantum refill is the original design, not
a regression.

Conditions to recreate the bug:
- root: stab mtu 2048 tsize 0 overhead 1048576 tbf rate 100kbit \
    burst 2mb limit 1000000 (stab must be on the root)
- child: fq quantum 256 orphan_mask 65535
- one packet in each of 8192 flows (a distinct destination or port per
  packet so the flow hash separates them; orphan_mask lifts the default
  1024-flow orphan cap), then raise the tbf rate to release them
- fq also hits the loop when a band holds only empty flows while packets
  wait in another band or in throttled flows
- CAP_NET_ADMIN (unshare -Urn is enough)

Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260819143213.57401-1-jhs@mojatatu.com
Link: https://lore.kernel.org/netdev/179182028153.434549.4854377793269282267@kernel.org/
Link: https://lore.kernel.org/netdev/3ab59725-e34c-4243-bc72-d93f837bcad1@redhat.com/
Link: https://lore.kernel.org/netdev/CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com/
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Victor Nogueira <victor@mojatatu.com>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
---
v4 -> v5:
- stop scanning old_flows for the rest of the call once a one-quantum
  refill leaves a non-empty flow with positive credit on the current
  band's old_flows; set the suppression only when the refilled flow stays
  in the scanned band, and clear it again when that flow leaves old_flows
  unserved (throttled); count visits only on old_flows and reword the
  8th-visit threshold comment.
- return before the second pass when the credit add is one quantum.
- state the actual bound: a throttled flow can still cost one pass per
  credit level; this series does not bound that case. No Fixes: tag.
- Sashiko v4 reviews: gemini
  https://sashiko.dev/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com
  and nipa
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-TIAE.v4.r0.20261214094809%40mojatatu.com

 net/sched/sch_fq.c | 94 +++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 93 insertions(+), 1 deletion(-)

diff --git a/net/sched/sch_fq.c b/net/sched/sch_fq.c
index a282812c192e..4e878623c6a9 100644
--- a/net/sched/sch_fq.c
+++ b/net/sched/sch_fq.c
@@ -732,16 +732,94 @@ static struct fq_flow_head *fq_pband_head_select(struct fq_perband_flows *pband)
 	return pband->old_flows.first ? &pband->old_flows : NULL;
 }
 
+/* Called from fq_dequeue() when the first flow of pband->old_flows has
+ * no credit, and new_flows is empty.
+ *
+ * As long as no flow can be served, each round gives one quantum to every
+ * flow and leaves old_flows in the same order. When packets are much bigger
+ * than the quantum (for example inflated by a size table), thousands of such
+ * rounds can be needed. Add them all at once.
+ *
+ * An empty flow gets the credit it would have had when detached by the
+ * one-quantum loop. It stays in the list and is detached on its next visit.
+ *
+ * Returns true if credits were changed, and the number of flows looked at
+ * in *scanned.
+ */
+static bool fq_skip_rounds(const struct fq_sched_data *q,
+			   const struct fq_perband_flows *pband,
+			   unsigned int *scanned)
+{
+	u32 add = U32_MAX, quantum = q->quantum;
+	int max_credit = INT_MIN;
+	bool changed = false;
+	unsigned int n = 0;
+	struct fq_flow *f;
+
+	for (f = pband->old_flows.first; f; f = f->next) {
+		n++;
+		/* fq_flow_add_tail() would move f to another band. */
+		if (f->band != q->band_nr)
+			goto out;
+		if (!f->qlen)
+			continue;
+		if (f->credit > 0)
+			goto out;
+		max_credit = max(max_credit, f->credit);
+	}
+
+	/* All flows have the same quantum: the non-empty flow with the
+	 * highest credit is the first one to get credit.
+	 */
+	if (max_credit != INT_MIN)
+		add = DIV_ROUND_UP(1U - (u32)max_credit, quantum) * quantum;
+
+	/* One quantum is a single round; let the normal loop do it. */
+	if (add == quantum)
+		goto out;
+
+	for (f = pband->old_flows.first; f; f = f->next) {
+		int credit = f->credit;
+
+		if (!f->qlen) {
+			if (credit > 0)
+				continue;
+			/* Only flows to be detached need a divide. */
+			if (add > (u32)-credit) {
+				credit += DIV_ROUND_UP(1U - (u32)credit,
+						       quantum) * quantum;
+				f->credit = credit;
+				changed = true;
+				continue;
+			}
+		}
+		f->credit = credit + add;
+		changed = true;
+	}
+out:
+	*scanned = n;
+	return changed;
+}
+
+/* Number of visits to a flow of old_flows with no credit before
+ * fq_skip_rounds() is tried: the scan runs on the 8th visit, after 7
+ * one-quantum refills.
+ */
+#define FQ_SKIP_ROUNDS_THRESH  8
+
 static struct sk_buff *fq_dequeue(struct Qdisc *sch)
 {
 	struct fq_sched_data *q = qdisc_priv(sch);
 	u64 offload_horizon = fq_offload_horizon(sch, q);
+	unsigned int next_scan = FQ_SKIP_ROUNDS_THRESH;
 	struct fq_perband_flows *pband;
 	struct fq_flow_head *head;
 	u64 time_next_packet = 0;
+	unsigned int visits = 0;
+	bool servable = false;
 	struct sk_buff *skb;
-	struct fq_flow *f;
 	unsigned long rate;
+	struct fq_flow *f;
 	int retry;
 	u32 plen;
 	u64 now;
@@ -782,9 +860,21 @@ static struct sk_buff *fq_dequeue(struct Qdisc *sch)
 	f = head->first;
 	retry = 0;
 	if (f->credit <= 0) {
+		if (unlikely(head == &pband->old_flows && !servable &&
+			     ++visits >= next_scan)) {
+			unsigned int scanned;
+			bool skipped = fq_skip_rounds(q, pband, &scanned);
+
+			/* Bound scans by the visits since the last scan. */
+			next_scan = visits + scanned;
+			if (skipped)
+				goto begin;
+		}
 		f->credit += q->quantum;
 		head->first = f->next;
 		fq_flow_add_tail(q, f, OLD_FLOW);
+		if (f->qlen && f->credit > 0 && f->band == q->band_nr)
+			servable = true;
 		goto begin;
 	}
 
@@ -797,6 +887,8 @@ static struct sk_buff *fq_dequeue(struct Qdisc *sch)
 			head->first = f->next;
 			f->time_next_packet = time_next_packet;
 			fq_flow_set_throttled(q, f);
+			/* This positive flow left old_flows unserved. */
+			servable = false;
 			goto begin;
 		}
 		prefetch(&skb->end);
-- 
2.43.0

