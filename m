Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422658;
	b=lIaSs8dcZfeSJYP4GmahNT4RC1BnCvfOUlijekXJTe45oHIg2p0UU9oQ6Lah0CEKm/Qe
	 4XkySOXg87S+6o/b9iC235ZP6H/ZuafCasBLnnw8VKXhxJ1d8cNs1BYEXw99pAINf0PLz
	 ZY9tiTFW6lem9eWzrX5yWvJGL1fgcbFsSPh/pm+uFG7Lo7+ME25EnfN+t0oAMq4CYR8Bi
	 xxLeEcla27t2uacDEiQWl+1FBmXu1NL1TZ4A6PYSOzaXd9bngulFx3TEZmhezvb/0lJM9
	 n6698Q0zrbi7X11MPa8FvodvN4ED1ml/4TVfo1If9FDwfjzKcbDHBEMYiia4b3JqYCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uyrWjoCf+cvREiaMbs2DDSFWX2wBMuqALWq1oMsAgEU=;
	b=SLVog26oypMBkq07cZ9TvDag5gLSSM5i7BG8Z2z92lB6K2DBuwzdiMK+oOhYm/7bmzbr
	 lgo8gZ6Z/C9LpHqm0OgVv+QkuV55o7TLSpB24mjrzkIMRqGtcUDER0lB6x75CfF7BI/K0
	 fY2XLTRvP6cAtv/IPU08PW8PDNq6S4YfboyW5rgeQDjRWysX4RX4YLt9ElJA0AtnXjYC+
	 WTkYunpE6KT2wJMq3PUIo/1p0zKnPfoV6PutkBNw3uieyPILB8JzmksUvRgMEpPhYsPAq
	 aOI/TlBluTOpUd7thXthtX6KtoAyu7liKoFV1Dx6O50QAsU1a5OI+2vnx3UbNgklBKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kljBaUo7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCAE606A332
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kljBaUo7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 413ED1F00936;
	Wed, 16 Dec 2026 12:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422658;
	bh=uyrWjoCf+cvREiaMbs2DDSFWX2wBMuqALWq1oMsAgEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kljBaUo7ARJRbqQca8TpNVqorXwHLE63cicvZh3YjiKM0ZqXyqFU+vGWqsLdsO+Zg
	 8Ja1/R/V7qgoF5GvxSU90KLJEkp+D99cOXPtB82KkbMiUxGEu6GzONAQgA+Za8MKlp
	 QSCfio8+c6n4aqKvSXTZlFInONLh+c0Avc9xocm/ardM4v2D0S6LWCNQAUAFgNkmSi
	 laMIgCENt48i4qZf4WMjKtQAvOdB8gc7MsuLa9KpKddzkvhIzgUzMuw9VQF2wx7oO5
	 SUGuJ34X/Y21J4tKZemzzUhNE3CXHXpPY0YbH5fQSVp2Qw0uuhqaMZUnbAfzNwJ6tQ
	 DWj5gFhgb0yUA==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>
Subject: [PATCH net 2/2] selftests: net: packetdrill: check sk_forward_alloc after ooo replace
Date: Wed, 16 Dec 2026 13:04:04 +0100
Message-ID: <20261216120404.199298-3-edumazet@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216120404.199298-1-edumazet@kernel.org>
References: <20261216120404.199298-1-edumazet@kernel.org>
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

Add a packetdrill test for the issue fixed in the previous patch
("tcp: do not let tcp_data_queue_ofo() drive sk_forward_alloc negative").

A small skb is placed in the out of order queue, then a bigger skb
covering it is received. This is done twice, to exercise both places
where tcp_data_queue_ofo() frees covered skbs: the replacement of an skb
with the same starting sequence, and the removal of following skbs.

SK_MEMINFO_FWD_ALLOC is checked after each step, and again after
the holes are filled and all data has been read.

The test passes on a kernel with the fix, and fails without it:

tcp_ooo_replace_fwd_alloc.pkt:32: error in Python code
    assert 0 <= SK_MEMINFO_FWD_ALLOC < 2**31, SK_MEMINFO_FWD_ALLOC
AssertionError: 4294946560

Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
 .../packetdrill/tcp_ooo_replace_fwd_alloc.pkt | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_ooo_replace_fwd_alloc.pkt

diff --git a/tools/testing/selftests/net/packetdrill/tcp_ooo_replace_fwd_alloc.pkt b/tools/testing/selftests/net/packetdrill/tcp_ooo_replace_fwd_alloc.pkt
new file mode 100644
index 0000000000000000000000000000000000000000..343195de411797c8a9a491f482df789363c54cdd
--- /dev/null
+++ b/tools/testing/selftests/net/packetdrill/tcp_ooo_replace_fwd_alloc.pkt
@@ -0,0 +1,53 @@
+// SPDX-License-Identifier: GPL-2.0
+// Test that sk_forward_alloc does not become negative when an incoming
+// skb replaces smaller skbs in the out of order queue.
+//
+// tcp_data_queue_ofo() schedules memory for the new skb, then frees
+// the skbs it covers, then charges the new skb. Freeing the covered skbs
+// can reclaim the memory that was scheduled for the new skb.
+
+--mss=1000
+
+`./defaults.sh`
+
+   +0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
+   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
+   +0 bind(3, ..., ...) = 0
+   +0 listen(3, 1) = 0
+
+   +0 < S 0:0(0) win 65535 <mss 1000,nop,nop,sackOK,nop,wscale 7>
+   +0 > S. 0:0(0) ack 1 <...>
+  +.1 < . 1:1(0) ack 1 win 257
+
+   +0 accept(3, ..., ...) = 4
+
+// Small out of order skb.
+   +0 < . 2001:2101(100) ack 1 win 257
+   +0 > . 1:1(0) ack 1 <nop,nop,sack 2001:2101>
+
+// Bigger skb with the same starting sequence: it replaces the small one.
+   +0 < . 2001:22001(20000) ack 1 win 257
+   +0 > . 1:1(0) ack 1 <nop,nop,sack 2001:2101 2001:22001>
+
+   +0 %{ assert 0 <= SK_MEMINFO_FWD_ALLOC < 2**31, SK_MEMINFO_FWD_ALLOC }%
+
+// Another small out of order skb.
+   +0 < . 31001:31101(100) ack 1 win 257
+   +0 > . 1:1(0) ack 1 <nop,nop,sack 31001:31101 2001:22001>
+
+// Bigger skb with a lower starting sequence: the small one is covered
+// and removed.
+   +0 < . 30001:50001(20000) ack 1 win 257
+   +0 > . 1:1(0) ack 1 <nop,nop,sack 31001:31101 30001:50001 2001:22001>
+
+   +0 %{ assert 0 <= SK_MEMINFO_FWD_ALLOC < 2**31, SK_MEMINFO_FWD_ALLOC }%
+
+// Fill the holes, everything must be delivered.
+   +0 < . 1:2001(2000) ack 1 win 257
+   +0 > . 1:1(0) ack 22001 <nop,nop,sack 30001:50001>
+   +0 < . 22001:30001(8000) ack 1 win 257
+   +0 > . 1:1(0) ack 50001
+
+   +0 read(4, ..., 100000) = 50000
+
+   +0 %{ assert 0 <= SK_MEMINFO_FWD_ALLOC < 2**31, SK_MEMINFO_FWD_ALLOC }%
-- 
2.53.0

