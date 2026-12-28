Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436669;
	b=IGXeaU/iPe0T9dkNj2hEBjfK/345fgpq2XsFLABkAcSnlB5bn1KyBVfN4mnnv6azYy8z
	 nTkB5qEYiXmk2H6eT3qG5JlTaYcyd2kV7r/ldWRFNo9dGiQ6MiLmp4O4H/mMJYiEd8APV
	 1ml7C5czTAmQHYak5vtOLfp4KI2LEhRS/H+vKFF5DSgDQZs5BO+XTx+R74s8rDuZ/0GFT
	 6dPBPrZ1s2sBczfy8cAyPDBRR83EyzfpyqUNwCZ96PgleofOjSWP/2WQmjy/AiVs+2F4a
	 9QjfHPqJ7RT7CsPDhycb2TDJ4yh5r0SMiFeixnpz+00KzK7Juvo6KjeFyVReNgq11AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436669;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V/v6hp1jzLHdX76vJ3F6dSHnKbEPd8pKp8uy842E/eg=;
	b=gs4ULTH32O7pGVrgYgLb7t+dcPzaauMScbO3kn+XTgXLr+LUI9rJj1TuEXR3z0p8sqQ2
	 GW4Sk4g7SgJ+nz94s0RWXQzCWbI+7sBchXRJ0cmpzHvhd2bj9/Q9nybFwS7Ah50IHWsvM
	 lhjddDHEr245fPAcPErsqzO3Fbi9mkmmpk96kAH4zhpnTwWVBShzfM6/QQZK9usFOBsMH
	 8XE25B+HraRGEfk5g356HoCZXRKvQxqoA2HnzWU4gcqE9TS1FoQLPoBHPBGMkJVKQ9dlJ
	 hJ3X+6IOkteJYBGTpe/qwHOD1+QcnlqWan6sRaSwUfC3OONBdx4OQUzSKmTFEiLNMDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="Ip/9JD8+";
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4028E606A68E
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 05:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4028E606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ip/9JD8+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798436659; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=V/v6hp1jzLHdX76vJ3F6dSHnKbEPd8pKp8uy842E/eg=;
	b=Ip/9JD8+teyjW05xevDHw+O87AvCBxIuUG++uhhbLm2Vs9pcDKR/WWsfKR4RcNs5LFSfdLuvn7DbTG7a7eAGZ8QRYNCTd2gZorOHBsL5zWhCfXLCMa6jEFBSV/weaYYS1JFaQk2uN+CJXsh44ABpxieQeRGvqUc5NngF6XEro/Q=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=zoutao@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XIp0ADc_1798436658;
Received: from localhost.localdomain(mailfrom:zoutao@linux.alibaba.com fp:SMTPD_---0XIp0ADc_1798436658 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 13:44:19 +0800
From: Tao Zou <zoutao@linux.alibaba.com>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	ycheng@google.com,
	nanditad@google.com,
	vanj@google.com,
	soheil@google.com,
	jiayuan.chen@linux.dev
Subject: [PATCH net v2 1/2] tcp_bbr: fix a connection stuck in PROBE_RTT after long idle
Date: Mon, 28 Dec 2026 13:44:14 +0800
Message-Id: <20261228134353.v2.2-zoutao@linux.alibaba.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261228134353.v2.1-zoutao@linux.alibaba.com>
References: <20261228134353.v2.1-zoutao@linux.alibaba.com>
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

BBR leaves PROBE_RTT only once tcp_jiffies32 is past
bbr->probe_rtt_done_stamp. The connection can stay idle for an
arbitrary time after the stamp is recorded, and pure ACKs do not reach
the congestion control, so nothing checks the stamp while it is idle.
Once the stamp is more than 2^31 jiffies old (24.8 days with HZ=1000),
the after() comparison reports on every check that the exit time has
not arrived yet. The connection then stays in PROBE_RTT with cwnd
capped at 4 packets for up to another 2^31 jiffies, until the
comparison wraps around.

The stamp is only ever set to tcp_jiffies32 + bbr_probe_rtt_mode_ms, so
a stamp further in the future than that cannot be a valid one. It is
one left over from before tcp_jiffies32 moved more than 2^31 jiffies,
so treat it as expired, in the same way PLB handles a stale pause_until
in tcp_plb_check_rehash().

Fixes: 0f8782ea1497 ("tcp_bbr: add BBR congestion control")
Cc: stable@vger.kernel.org
Signed-off-by: Tao Zou <zoutao@linux.alibaba.com>
---
 net/ipv4/tcp_bbr.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_bbr.c b/net/ipv4/tcp_bbr.c
index ecf11be46f38..777dd0f1ece7 100644
--- a/net/ipv4/tcp_bbr.c
+++ b/net/ipv4/tcp_bbr.c
@@ -918,8 +918,15 @@ static void bbr_check_probe_rtt_done(struct sock *sk)
 	struct tcp_sock *tp = tcp_sk(sk);
 	struct bbr *bbr = inet_csk_ca(sk);
 
+	/* Note that the stamp can be more than 2^31 jiffies old if the
+	 * connection goes idle after it is recorded, since pure ACKs do not
+	 * reach the congestion control. We detect this by noting that a valid
+	 * stamp is never more than bbr_probe_rtt_mode_ms in the future.
+	 */
 	if (!(bbr->probe_rtt_done_stamp &&
-	      after(tcp_jiffies32, bbr->probe_rtt_done_stamp)))
+	      (after(tcp_jiffies32, bbr->probe_rtt_done_stamp) ||
+	       before(tcp_jiffies32 + msecs_to_jiffies(bbr_probe_rtt_mode_ms),
+		      bbr->probe_rtt_done_stamp))))
 		return;
 
 	bbr->min_rtt_stamp = tcp_jiffies32;  /* wait a while until PROBE_RTT */
-- 
2.39.5 (Apple Git-154)

