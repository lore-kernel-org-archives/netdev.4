Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436669;
	b=jUz/ry3omEt0871EvULwYhQjohEitnrB4h8d7qoL4F2br/U56kqs8RObxdfb8JoJQNFz
	 McviNWps85mAijqKmj5I+qFpqLXHpeGxrjzuMoMIq1wp648hVj2fUbGBa+yw2s2gJv5v4
	 UBziydfEqza0tg3zV5QD3dL+eIY6YHYhffSNdSFuWZlStdrjXAvqOjEqLO4dFCC8Rtgyb
	 efCTbL/slMLZ3Fm9Ic3UnKQ0OuGD26hHqCVojeTBU/yvKDRjQLeAHuRW1bkUpd88zlGiX
	 PUI3rH71TnjUAv6gtgiBZKp4M4N7TYAHCE+4tI78F5ZMZmKQwpifYwHwnLsliUtlkPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436669;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CJOT/SsPOV/OVUfZporktusb05QsMriqBkEZn4FMfus=;
	b=nDny1sSB8lhPUsBLa12cBMOtJK7MhAN/oa6BgVWku2oyChL0v3+/LGxUyQCQJzNd+9ty
	 366/7kc7MG6VR7hf9c26JpgqYjac9ZTP8ILUV+eskb9QC2u8x1ra0hagi02iexu6k+Qtc
	 mpJXfa1RcHsArVsUuqlFHRD6inCrcM5vr2SotwslmGq+kgjBY7M2lPbwSiNe2PxnS5EUW
	 0vBiXn+aTSPxeu0s9zrshSjNW6cPK5wXRT6nSjJf1Yr7y+KSgEaceYmCU+rk490wDIBwu
	 KGDYx6xCS4O7j42oQgi7V7cE0xtLUMHUrVQOw+iQusv86LLSOEPmG2VvKNjOqIh7x2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dpWaR7No;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926D3606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 05:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dpWaR7No
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798436661; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=CJOT/SsPOV/OVUfZporktusb05QsMriqBkEZn4FMfus=;
	b=dpWaR7NoFCVhfdidGVmsa0dczjEQ7g7yz0pSj1qryzvyRtCRdiUTsxvvt312MNnpvFYwTKfjLOKIz0NPLLZuAAoK69BoWveAmBqcmWqx4itfhRW+tkn3+2S5PRjD0eEE/q1FoeP7Ei2ursh3vhWciQaLYQhoot1HnLQH2MvWWG8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=zoutao@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XIp0AED_1798436659;
Received: from localhost.localdomain(mailfrom:zoutao@linux.alibaba.com fp:SMTPD_---0XIp0AED_1798436659 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 13:44:20 +0800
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
Subject: [PATCH net v2 2/2] tcp_bbr: fix stale min_rtt_us after long idle
Date: Mon, 28 Dec 2026 13:44:15 +0800
Message-Id: <20261228134353.v2.3-zoutao@linux.alibaba.com>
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

BBR keeps min_rtt_us as the minimum RTT seen in the last
bbr_min_rtt_win_sec (10) seconds, so that the estimate can follow a
path whose RTT increases. bbr_update_min_rtt() decides whether that
window has expired by comparing tcp_jiffies32 against
bbr->min_rtt_stamp + bbr_min_rtt_win_sec * HZ with after().

min_rtt_stamp is refreshed only when min_rtt_us is updated or when
PROBE_RTT ends, so it goes stale while a connection is idle. If the
connection resumes more than 2^31 jiffies after the last refresh,
after() reports for up to 2^31 jiffies that the window has not expired.
During that time PROBE_RTT is not entered, and min_rtt_us keeps its
old value unless a sample lower than that value arrives. If the path
RTT grew while the connection was idle, cwnd is then sized with a
min_rtt_us that is too small for the path. We have not observed this
case; it comes from reading the code.

min_rtt_stamp is only ever set to the current tcp_jiffies32, so a value
that appears to be in the future cannot be a valid one. It is one left
over from before tcp_jiffies32 moved more than 2^31 jiffies, so treat
the filter window as expired in that case.

Fixes: 0f8782ea1497 ("tcp_bbr: add BBR congestion control")
Cc: stable@vger.kernel.org
Signed-off-by: Tao Zou <zoutao@linux.alibaba.com>
---
 net/ipv4/tcp_bbr.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_bbr.c b/net/ipv4/tcp_bbr.c
index 777dd0f1ece7..d1f2599833ca 100644
--- a/net/ipv4/tcp_bbr.c
+++ b/net/ipv4/tcp_bbr.c
@@ -959,8 +959,14 @@ static void bbr_update_min_rtt(struct sock *sk, const struct rate_sample *rs)
 	struct bbr *bbr = inet_csk_ca(sk);
 	bool filter_expired;
 
-	/* Track min RTT seen in the min_rtt_win_sec filter window: */
-	filter_expired = after(tcp_jiffies32,
+	/* Track min RTT seen in the min_rtt_win_sec filter window.
+	 * min_rtt_stamp is only ever set to the current tcp_jiffies32, so a
+	 * value that appears to be in the future cannot be a valid one. It is
+	 * one left over from before tcp_jiffies32 moved more than 2^31
+	 * jiffies, in which case the filter window has certainly expired.
+	 */
+	filter_expired = before(tcp_jiffies32, bbr->min_rtt_stamp) ||
+			 after(tcp_jiffies32,
 			       bbr->min_rtt_stamp + bbr_min_rtt_win_sec * HZ);
 	if (rs->rtt_us >= 0 &&
 	    (rs->rtt_us < bbr->min_rtt_us ||
-- 
2.39.5 (Apple Git-154)

