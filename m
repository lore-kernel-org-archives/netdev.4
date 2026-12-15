Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.77.167.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353860;
	b=1RDDFUS/JgG5UEItO8z673qtX/lOEujydPdsFCNYLrPzPrO5hKhPrDwrVts7B9RuxRna
	 tpVqz06pfMn4V9dIbQSmGsGAQ7Qs1KPP3G7QqZepFCBOfzujhLw7jb+O1POtZv3mF0rtR
	 oQVekb20GsGee2ZZZdhn0xjTW2kkQAv8kOIKUCHdmDUEZ18OLBGLPzlgEzihqjLHNwRQR
	 +7pP155nBAsw1D24dQkU4UlaPBCzP+cM0R3Nwg+cE6a0Zb9jVDx3KZOY/rOWj12FKxstY
	 smo05D5sgtl4E4Q3G0Vng8buSP/cc8QDPrxTnQ2OhhXFFa/RKZarO8Je+aZGL3R5Fjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353860;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1T1ydwzqlS6F0eBa1uRTcHDzmlBUIAjx1IKCqqlvbMw=;
	b=McR+XCROnM9PGyCF5XdMpsquFtAqY4hV1u15+y5kKdotF0aEH4bv+HvFcSI7+kXv26At
	 rEQ/HgGH6PqhEcz91Ukn7Na0hslQLWbOH292zEhxKt/RiU3ko1RqLUGlMkbVRZzDkCK5t
	 7ntAioSq7PB/RyiFe2aivgC0UMEqLvvIIColHgAVcN+hBx1ZvqGTzQs4jtWT4+D62ZfmF
	 yE6iafRYOZkeiLOc6HUjB9lWZg/Pusb0CoseesigezixDeDrTxa+tdjqxg/VtYDEtcoqe
	 w5xTOti5ilobtyOC8IAy+9YfUBaPik4kq88pg3QyLKJiw/l7FaEO+3LaFNVFY7zctnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ens-lyon.fr;
	spf=pass smtp.mailfrom=ens-lyon.fr;
	dkim=pass header.d=ens-lyon.fr header.i=@ens-lyon.fr header.a=rsa-sha256 header.s=2024 header.b=0fxzqKgg;
	arc=none smtp.remote-ip=140.77.167.80
Received: from lxc-smtp1.ens-lyon.fr (lxc-smtp1.ens-lyon.fr [140.77.167.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B379606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B379606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ens-lyon.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ens-lyon.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ens-lyon.fr header.i=@ens-lyon.fr header.a=rsa-sha256 header.s=2024 header.b=0fxzqKgg
Received: from localhost (localhost [127.0.0.1])
	by lxc-smtp1.ens-lyon.fr (Postfix) with ESMTP id 13EC72219FF;
	Tue, 15 Dec 2026 17:57:31 +0100 (CET)
X-Virus-Scanned: by amavis-2.13.0 (20230106) (Debian) at ens-lyon.fr
Received: from lxc-smtp1.ens-lyon.fr ([127.0.0.1])
 by localhost (lxc-smtp1.ens-lyon.fr [127.0.0.1]) (amavis, port 10024)
 with ESMTP id Yneezz9cAdPA; Tue, 15 Dec 2026 17:57:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ens-lyon.fr; s=2024;
	t=1797353850; bh=1T1ydwzqlS6F0eBa1uRTcHDzmlBUIAjx1IKCqqlvbMw=;
	h=From:To:Cc:Subject:Date:From;
	b=0fxzqKggESnjDPbilauuYxaTFxCjQZZolDY+LbgZtzgsLCE3krN533agVZKeLao1m
	 +oott1+a3oOvpip3YfnhNmYLNBKXn4uKuS1B0WrrBB5t8LWtJULYBFOzIUlWMcFjFx
	 rGQGQ2LPOb3qlvuCcknhh2ed8OuiiOTk98lTatpJrLry8I3rzFJXI9MQP5AUakI9Nn
	 nKLj+XAacjg/2VVOT25OQh6VuDigmNiEJv5NrtWYK2xQQlFq2jtVQBpb+WCRxsIM0g
	 5Z/EBRA5ArVvo4jzr/urSSMo/iWletBxCv2Rvd4LT9SQwbiISnUDHEEOYZ3ZmBOHKD
	 01wiIw1v3ZUyw==
Received: from fq-codel-lab.lip.ens-lyon.fr (dhcp-13-199.lip.ens-lyon.fr [140.77.13.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(Client did not present a certificate)
	by lxc-smtp1.ens-lyon.fr (Postfix) with ESMTPSA id DF07E2219B0;
	Tue, 15 Dec 2026 17:57:29 +0100 (CET)
From: carina.deaconu@ens-lyon.fr
To: netdev@vger.kernel.org
Cc: thomas.begin@ens-lyon.fr,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net-next v3] net/sched: fq_codel: choose random fat flow to drop from, if multiple are equal
Date: Tue, 15 Dec 2026 17:57:28 +0100
Message-ID: <20261215165728.2151-1-carina.deaconu@ens-lyon.fr>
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

From: Andreea-Carina Deaconu <carina.deaconu@ens-lyon.fr>

Original bias: When the FQ Codel queue capacity is reached and we proceed
in fq_codel_drop() to drop packets from the "fat flow" (the flow with
the biggest size), if there are two or more equal "fat flows", we always
drop from the first flow found (the flow with the lowest index).

Fix: When searching for the "fat flow", keep a candidate count and, if
there is more than one candidate, choose a random one to drop from.

Reported-by: Thomas Begin <thomas.begin@ens-lyon.fr>
Reported-by: Andreea-Carina Deaconu <carina.deaconu@ens-lyon.fr>
Signed-off-by: Andreea-Carina Deaconu <carina.deaconu@ens-lyon.fr>
---
Changes in v3:
- Initialize drop_idx to 0 in case it is never assigned afterwards
  (fixes warning reported by kernel test robot <lkp@intel.com>)
- v2: https://lore.kernel.org/netdev/20261211181054.3255-1-carina.deaconu@ens-lyon.fr/

Changes in v2:
- Remember first_idx in the first pass and use it directly if ties<=1
- Start the second pass from first_idx (only if ties>1)
- Use get_random_u32_below(ties) instead of modulo
- Improve variable names
- v1: https://lore.kernel.org/netdev/7336ca91af4536c2a1a96ca60700a815@ens-lyon.fr/

 net/sched/sch_fq_codel.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/net/sched/sch_fq_codel.c b/net/sched/sch_fq_codel.c
index e0fcda26ff62..b92ab9c7e319 100644
--- a/net/sched/sch_fq_codel.c
+++ b/net/sched/sch_fq_codel.c
@@ -13,6 +13,7 @@
 #include <linux/in.h>
 #include <linux/errno.h>
 #include <linux/init.h>
+#include <linux/random.h>
 #include <linux/skbuff.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
@@ -139,9 +140,9 @@ static unsigned int fq_codel_drop(struct Qdisc *sch, unsigned int max_packets,
 {
 	struct fq_codel_sched_data *q = qdisc_priv(sch);
 	struct sk_buff *skb;
-	unsigned int maxbacklog = 0, idx = 0, i, len;
 	struct fq_codel_flow *flow;
-	unsigned int threshold;
+	unsigned int maxbacklog = 0, first_idx = 0, ties = 0, pos = 0;
+	unsigned int drop_idx = 0, threshold, pick, len, i;
 	unsigned int mem = 0;
 
 	/* Queue is full! Find the fat flow and drop packet(s) from it.
@@ -154,14 +155,32 @@ static unsigned int fq_codel_drop(struct Qdisc *sch, unsigned int max_packets,
 	for (i = 0; i < q->flows_cnt; i++) {
 		if (q->backlogs[i] > maxbacklog) {
 			maxbacklog = q->backlogs[i];
-			idx = i;
+			first_idx = i;
+			ties = 1;
+		} else if (maxbacklog > 0 && q->backlogs[i] == maxbacklog) {
+			ties++;
+		}
+	}
+
+	if (ties <= 1) {
+		drop_idx = first_idx;
+	} else {
+		pick = get_random_u32_below(ties);
+		for (i = first_idx; i < q->flows_cnt; i++) {
+			if (q->backlogs[i] == maxbacklog) {
+				if (pos == pick) {
+					drop_idx = i;
+					break;
+				}
+				pos++;
+			}
 		}
 	}
 
 	/* Our goal is to drop half of this fat flow backlog */
 	threshold = maxbacklog >> 1;
 
-	flow = &q->flows[idx];
+	flow = &q->flows[drop_idx];
 	len = 0;
 	i = 0;
 	do {
@@ -174,12 +193,12 @@ static unsigned int fq_codel_drop(struct Qdisc *sch, unsigned int max_packets,
 
 	/* Tell codel to increase its signal strength also */
 	WRITE_ONCE(flow->cvars.count, flow->cvars.count + i);
-	WRITE_ONCE(q->backlogs[idx], q->backlogs[idx] - len);
+	WRITE_ONCE(q->backlogs[drop_idx], q->backlogs[drop_idx] - len);
 	q->memory_usage -= mem;
 	__qdisc_qstats_drop(sch, i);
 	qstats_backlog_sub(sch, len);
 	WRITE_ONCE(sch->q.qlen, sch->q.qlen - i);
-	return idx;
+	return drop_idx;
 }
 
 static int fq_codel_enqueue(struct sk_buff *skb, struct Qdisc *sch,
-- 
2.53.0

