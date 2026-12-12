Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797049140;
	b=iMY1sDkB6KzU8lsTqNKUltQl9HniGY+VfJe6OnBsnjDF4Z4grH66dQ1i41TBy/7TP2L/
	 MiUh0uDTaKUNGMqqH1bUEB1b0liaMOtwQYzeYUi/qGA+kT4I4onxmHAcmBJikEh4TaoR+
	 QrKeK0/XjPgsLaaBrylUFE8FxB2qEHjE6Nh66MGRJgDUYrTPnRxkOWq3JXdaETuuCF4i+
	 I+/8aBtUj82Ef3YtPbw+CpY6Ya430N3KmQCO9v/ztDopASmwTA3yoLOT7RGQXNOq2+XRV
	 YmDzWJAomk7VVw4dtpXzFne/WYAI3+ifo2jD+jEWie5SfiO5gvGhzX4Dg7kn1mBgTxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049140;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0BSxeWR6kvl/qiI0eQgc9uSSgu01MtUKE1HXV4DnWSo=;
	b=vGzSRIxuYxnWS4Fc1OkAHi1e5Mpwo7mBwxLZ63VlWWTBglL0cTx12su+9dKVCzOnulab
	 qryL+mVlU5cqMmiOqx4emDtlG+ROnuljv6SSf7THEZfrK0L/nm2z+E1l040x8f15QeQFp
	 uhzfrFm1Xo9Dbz1E9/JK+rpGmFrt4rkQfcCkoiDwXzMa64ZGNszd2Epm51JAS76PS2eyQ
	 V8+F2Zi/CrFO5zt3SpCUvKARoX+LjhSILQH9PkRdy53jvDclnAPivqs8nDudcebi0guGt
	 kE7HgvQXg0dQu2QIwuA8XgzfDCuh5LkkczIpSiG1yJJVeP3n0pLL5SkqYFS5bPCMGAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5ztLDoB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65456606A682
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 04:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5ztLDoB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797049139;
	b=EskAW/1Rfy3xQIpfxUTh5q+QlsbZXxJ1hbMkh5o3n1zbEifXwcsUK0qSdv/V21C0QnZg
	 S1+Cha5MD0c4avd5baEScHvTlGE15rUASsYcB02HHpHqFyIyecFGRbB0NH8hSbvU8M6PW
	 LkV+FF/aZHexz8XDCceKXlmvQyCoviRxP+O+HEhR4CM6triYR0ufm5yASZv9GlBqYKj31
	 CJpViI2DlAkBs8sRoGLLAUgwKqF8g74Nc/yrhydDL64cOxpkAkUm7strA0+QG4+arMSVk
	 CjnHZnDz7E8GZ3W0hW27jYv+tgfensNXPZpFzDSfJaH+ghw08sYbvTZEZp5Kvjl8dPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797049139;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0BSxeWR6kvl/qiI0eQgc9uSSgu01MtUKE1HXV4DnWSo=;
	b=iZ4uukLGXEY0sGEblbcy3F3s6b2LW/AqAicJ+6tGbEMEKbpXMPxVpaqt4nfU3ySIkFwO
	 ZsPV5gxSn6ur3bjtGPYBRDK+/dQ5+HeqxrKuNGZjJFZScZ3ZWjeB4lQ1lj2plYqmvHQwB
	 RITjDO3jJFQMZeNgPIsssPUQKluMuDcsyqgjOZtGc6wxFB3yo/WPU6v/m1Y97vUlEeRlW
	 CeVrjgmjllw4H0a5LiERoJLaWdwJnOvWgX3XKQhgA6TRAoqrKpv7zLEHTveJy5RUkv5ND
	 GEkC5OlHZWB9Dt83ea96Q3m6f0o5wxiFZyDJV+Il/F0nIz9i4ifZVjuS1/VCR4kLJxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 371121F01565;
	Sat, 12 Dec 2026 04:18:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797049139;
	bh=0BSxeWR6kvl/qiI0eQgc9uSSgu01MtUKE1HXV4DnWSo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=f5ztLDoBeNvAi2IneAPuPvLLT9uymbew8KtdGhk6eW1PWIN/xAbv5rKHXbDxcxQSf
	 EJAtAAbRMgmUTnFlTQ9mzeoeJgmyfQv6orhoTM8Z5whVgCoBMnZAeTzRqnMidvucmC
	 C0n4gjtoPm4s/5sRs1ZncUv8N2vqbMCgvlOCU5lowpueOyUx7JWfzJg28a7FaEfa8U
	 tFV1WiP/oXIuZXCLKhUrOIjEzIRfznz0cXsi9TZ5del65YEzv1w5e/mflBT2MwouRa
	 xyur+upOkZ0WuziOWfT9jO2N5UAjQSJSAfaLkjZL6+swkBdJEwFulVX/rjKPndjnPY
	 KG5fvkmZcEKjg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9041B52C65;
	Sat, 12 Dec 2026 04:18:58 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 11:18:58 +0700
Subject: [PATCH net] net: pktgen: fix overflow of pps and IMIX bps in
 show_results()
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
Message-Id: <20261212-kbug-l1941-v1-1-95ef3442ce5e@gmail.com>
X-B4-Tracking: v=1; b=H4sIADHLHGsC/yWMwQqDMBAFf0Xe2UB3iRb7K+Kh6sZulVQSLYL47
 8b2OAMzO6IElYhHtiPIV6N+fALKM3Svpx/EaJ8YfOOSmNiM7TqYiSpL5m5dYXtyXHGJFMxBnG6
 /WQ0vC5q/jGv7lm65NjiOE6L+SdBzAAAA
X-Change-ID: 20261212-kbug-l1941-74f54d1f2926
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Stephen Hemminger <stephen@networkplumber.org>, 
 Nick Richardson <richardsonnick@google.com>, netdev@vger.kernel.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797049137; l=3350;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=YveqjRBlNa3FswEh80VjRnskflhIEsTOJxWIAc8J114=;
 b=/Ud1+2C6Hp/wFOHLI8T99nXKCi5xAuidedgU2EX1XHg02Ope+WJrSCNVlHHxF7zahI2TUDE2T
 SEuciFvXr+xBLdEYSzw5CKusjWI9A9CN71Xb4REsgoS4SjOnMzGw5jO
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

show_results() multiplies by NSEC_PER_SEC in 64 bits before dividing by
the elapsed time. The IMIX bps product wraps after about 2.3 GB, so
nearly every IMIX run prints a wrong Mb/sec and bps. The pps product
wraps after about 1.8e10 packets.

Use mul_u64_u64_div_u64() for both. Also clear the IMIX packet counts
with the other counters at start. They were never cleared, so the IMIX
bps included bytes from earlier runs. On x86-64, mul_u64_u64_div_u64()
raises a divide error when the quotient does not fit in 64 bits. Counts
left from earlier runs divided by a short elapsed time could hit that.
With the counts cleared, the quotient is bounded by the real rate of
the run.

Confirmed and tested in an x86_64 KVM guest with pktgen on a dummy
device, by comparing the printed rates with the packet count,
imix_size_counts and elapsed time that pktgen prints. Before the
patch, an IMIX run of 20000000 packets, 6986297640 bytes in 12.97 s,
printed 42Mb/sec instead of about 4309. A count 0 run stopped after
20018514599 packets in 2040.6 s printed 770261pps instead of
about 9810275. With the patch, the same runs print matching rates and
imix_size_counts resets to zero at each start.

Found by a static analysis tool.

Fixes: fd29cf726210 ("pktgen: convert to use ktime_t")
Fixes: 769afb3fda06 ("pktgen: Add output for imix results")
Cc: Stephen Hemminger <stephen@networkplumber.org>
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): net/core/pktgen.o; no
  new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 net/core/pktgen.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/net/core/pktgen.c b/net/core/pktgen.c
index d63eeadddfcc..58ed2b149045 100644
--- a/net/core/pktgen.c
+++ b/net/core/pktgen.c
@@ -3194,11 +3194,15 @@ static struct sk_buff *fill_packet(struct net_device *odev,
 
 static void pktgen_clear_counters(struct pktgen_dev *pkt_dev)
 {
+	int i;
+
 	pkt_dev->seq_num = 1;
 	pkt_dev->idle_acc = 0;
 	pkt_dev->sofar = 0;
 	pkt_dev->tx_bytes = 0;
 	pkt_dev->errors = 0;
+	for (i = 0; i < MAX_IMIX_ENTRIES; i++)
+		pkt_dev->imix_entries[i].count_so_far = 0;
 }
 
 /* Set up structure for sending pkts, clear counters */
@@ -3354,8 +3358,8 @@ static void show_results(struct pktgen_dev *pkt_dev, int nr_frags)
 		     (unsigned long long)pkt_dev->sofar,
 		     pkt_dev->cur_pkt_size, nr_frags);
 
-	pps = div64_u64(pkt_dev->sofar * NSEC_PER_SEC,
-			ktime_to_ns(elapsed));
+	pps = mul_u64_u64_div_u64(pkt_dev->sofar, NSEC_PER_SEC,
+				  ktime_to_ns(elapsed));
 
 	if (pkt_dev->n_imix_entries > 0) {
 		int i;
@@ -3366,7 +3370,8 @@ static void show_results(struct pktgen_dev *pkt_dev, int nr_frags)
 			entry = &pkt_dev->imix_entries[i];
 			bps += entry->size * entry->count_so_far;
 		}
-		bps = div64_u64(bps * 8 * NSEC_PER_SEC, ktime_to_ns(elapsed));
+		bps = mul_u64_u64_div_u64(bps * 8, NSEC_PER_SEC,
+					  ktime_to_ns(elapsed));
 	} else {
 		bps = pps * 8 * pkt_dev->cur_pkt_size;
 	}

---
base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
change-id: 20261212-kbug-l1941-74f54d1f2926

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


