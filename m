Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436666;
	b=pu6RNHbMzP33Lwi0S+kWdcXaxNwHPvkCbEYevduY/KjDrMkXQLMZz3CXKsRELctTUNIj
	 8qgtkfunbLSiApg6ux4t1f03mYWl/F5P8NyJh2WILcVqfyzqi36Pr5JAnBCUPJWD5iIeO
	 3k6puCTExrKis87STFXfC52vZdjg6LSYmfQYo1OhvpeKTseDJilETrCHnL/ryRIzJUjmB
	 edBylytcXnqrKOJzMho74BLl+im4MW/gsyKkZKY/sUCrlCgsTtaBqtuciuqlexy1zYj7C
	 0gjVh3kbi17lTeKBtP+PSoF2/HIwOoUQQmKMfQLVi60F0jedVdiqHaUy0Rl3NlWSaBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436666;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qtK79Xfy83yFjBHjeDdcI80d67Bkh0ZqQw2xVimfTug=;
	b=M+6yrJT6ovcE6A7lbpsH5LDawVH+9fIMVfxRP67lkpDhAvOcPoqtPwCAk2qtrkqI5BK7
	 JIS+dhXtwoJpNPWLdv1IEijJQgAmf1TUimKRp8uiOk2AQgwqaxvTm/+SiTZm1ah7W7Byu
	 VNj8z9MqIq63glqNnz7DmehnVItZnhRUbUhGRY1eTRcbtbV6vtuvjMmQ6Y1if5GcWqB4f
	 AAL57HeVvgQZnskZ5DLKbPUDq6GNSMEcjDsHW46MiPAYHOwfGMc1E+xK+z/cWJgPk36HX
	 xxRLRgAGEPzmCs+NA9MR4whgYXcXbtpGijgjPmcuuaIddJJsai6RTUzXU3qaQjeNoIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=JcPvNCgd;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88AF606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 05:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D88AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=JcPvNCgd
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798436658; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=qtK79Xfy83yFjBHjeDdcI80d67Bkh0ZqQw2xVimfTug=;
	b=JcPvNCgd1NzsWZDV4vHl54SXfFYc/oXtLy7xO/AdNDj3i73QfimxuPdvAOIvWUQFHBoN7Zl/LMNgFh/k28qnUZ8/kIY+eITfqfxSbTwTdty7SvL9hTtx2q+AcPM5+AXU5XE7UYplLtWMhyqxEdq6qgG/LRcu26qaljLdJ2TgA/E=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=zoutao@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XIp0ADA_1798436656;
Received: from localhost.localdomain(mailfrom:zoutao@linux.alibaba.com fp:SMTPD_---0XIp0ADA_1798436656 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 13:44:17 +0800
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
Subject: [PATCH net v2 0/2] tcp_bbr: fix stale timestamps after long idle
Date: Mon, 28 Dec 2026 13:44:13 +0800
Message-Id: <20261228134353.v2.1-zoutao@linux.alibaba.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Changes in v2:
 - Keep the timestamps 32-bit and detect stale values, instead of
   making probe_rtt_done_stamp 64-bit, as Jiayuan Chen suggested.
 - Drop the "forever" wording. Jiayuan Chen is right that after()
   gives the right answer again once tcp_jiffies32 has moved 2^32
   jiffies past the stamp; the wrong answer lasts up to 2^31 jiffies,
   not forever.
 - Add a patch for min_rtt_stamp. v1 only described that problem in
   the cover letter.

v1: https://lore.kernel.org/netdev/20261225062035.28489-1-zoutao@linux.alibaba.com/

---

This series fixes two places where BBR compares tcp_jiffies32 against a
timestamp that can be more than 2^31 jiffies old. Both need a
connection that stays idle for more than 2^31 jiffies (24.8 days with
HZ=1000, 99.4 days with HZ=250) between the time the timestamp is
recorded and the next time data flows. Pure ACKs do not reach the
congestion control, so nothing refreshes the timestamps while the
connection is idle.

Patch 1 fixes the PROBE_RTT exit check. Once probe_rtt_done_stamp is
more than 2^31 jiffies old, after() reports for up to 2^31 jiffies that
the exit time has not arrived yet, and the connection stays in
PROBE_RTT with cwnd capped at 4 packets.

Patch 2 fixes the min_rtt filter expiry check, which uses the same kind
of comparison against min_rtt_stamp. While the comparison gives the
wrong answer, PROBE_RTT is not entered and min_rtt_us keeps its old
value unless a lower sample arrives. If the path RTT grew while the
connection was idle, cwnd is then sized with a min_rtt_us that is too
small for the path. We have not observed this case; it comes from
reading the code.

Both patches keep the timestamps 32-bit. Each of them is written in
only one way, so a value that could not have been written that way is
one left over from before tcp_jiffies32 moved more than 2^31 jiffies:

 - probe_rtt_done_stamp is always set to tcp_jiffies32 +
   bbr_probe_rtt_mode_ms, so a stamp further in the future than that
   is stale. This is the check PLB uses for pause_until in
   tcp_plb_check_rehash().
 - min_rtt_stamp is always set to the current tcp_jiffies32, so a
   stamp that appears to be in the future is stale.

Testing: net/ipv4/tcp_bbr.o builds with W=1 and no warnings under
allyesconfig and allmodconfig (CONFIG_WERROR=y in both) on top of v7.4.
The full kernel was also built for x86_64 with CONFIG_TCP_CONG_BBR=y
and CONFIG_WERROR=y; a loopback BBR connection entered PROBE_RTT once
the min_rtt filter window had expired and left it again about 200 ms
later.

Tao Zou (2):
  tcp_bbr: fix a connection stuck in PROBE_RTT after long idle
  tcp_bbr: fix stale min_rtt_us after long idle

 net/ipv4/tcp_bbr.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

-- 
2.39.5 (Apple Git-154)

