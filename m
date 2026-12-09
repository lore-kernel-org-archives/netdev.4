Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785676;
	b=Sh2ubL8a5FI+sT/HiecQsULNd327tijDClBnP1BogCYRI6cWy+HYLDr19qSoEYaVk7Sy
	 9SWzmJ/KUV65qVTKaN5pTiOB9qtiKvDt644nsWqDnOKFXXgAlUDslNq0v4bB3DA/6NOU1
	 QeMrMZAZh7GXu+LDhf+KszhBK/gBKZCOlqz3zdbqc+CyYdNxf/iElu/l4BBYumoxqCoNz
	 0s659vAop55OntG+1n6HZ8obBevFvtJ+3KPQrHOALI7SfI0O0bZVyQP0Uhlh4l6A/GPBZ
	 rzOC5sf8lldUsQgd/21ibsvV/mgDKG+niplMX1H1IQ/AG82fAMZlOE0qpIvRCH4fF3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=63g3N+iAESVCgd51UusaIFawHE8UWeI7NeTSWqqulS4=;
	b=VNseEcrewIrE65nzcr5NdBQJWeEQwFCOqJnSM7b0jdEKw32N95iSGJAVmkQ8e4W382ga
	 b1H/pVkRThkTEU43OAMWqDXReikbp8HqTy2bkbOtF1SoyYQvjgdTz5xIk4C0ap7iySE02
	 XbJ82qxcUF4J9pEo70nHuW2gRdBVbnTjRV0jB73dLTUsxEfQ7HubyouMil73Mrn11zJmF
	 b9UpoXW4ZhNu/w6JQyoN495K/E4I7RePg1mX8y24gvOqCdSl/E/gJtkf5J6EaXLFhL3+F
	 Ev7e+N/5c/PhW4lu8T4EDU+uIq9bdJTKMFLyarcVmtX8TRPi2atCy9lBciEZBgYPwDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Q/0C0qrp";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BE9606A685
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BE9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q/0C0qrp
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so620504eec.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785674; x=1797390474; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=63g3N+iAESVCgd51UusaIFawHE8UWeI7NeTSWqqulS4=;
        b=Q/0C0qrpYz2PW1Kzd7IH8WGqufjvtlc2Lf3kH9q1kru6vuv0vqnOOdpZ9Bh33vydJx
         e4yPX1B2Ly76tV83ow0E7L/lBTpMxfDYr0tVs4UJTh/tCJwU+Hc2n92CZV2VloY3KgPk
         rKeUD9feBIWMgYVtqfBB15DBS0Vg4ojrzCUW7/nnwWxh0sysgHShCuoC2JAaN6XTr9RS
         LKndNs/wtJKBVOdVtsAYYEIMRzn9U5etBCjJS/+NiwxUFXrL/MVx7+OTUfG6a2CkWhRn
         Up1AFv9deYQXeVt7OZGMF+kN1oDBBq+qUgLRRBXDYsKTSAYApfdGqA2FsY+DzjBcQCI0
         N6Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785674; x=1797390474;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=63g3N+iAESVCgd51UusaIFawHE8UWeI7NeTSWqqulS4=;
        b=Ey8wwHWpw8LGAIsZU2ZpMjO6pcHgkLod/Tz5m5lYYZieBM48AJcarldJ90C0LB/xWQ
         R5Ju9uOW1sCJpazkYgvYolBXzc9zVGTAt7nrHUKZgJs9MVDIhStUdHmws2onx/S4nKF/
         IXfs7A+EIHmZ1zXDiczyhIH9NT6MFc5okUh8uRbAzNSmnaT8KW/JzI1TUsJKM4SyT58y
         kGltFc4CfwdCYwXYdnKXowemAUY10WCbwxiad9OfVcS5VqrJd1jsA0t7N586M86GSnkz
         1jg6oI8bQz7brASBpebe/BbEtS7rKMSyF7aLIUSPKOtp/UC5FFQpZtqLXhRhRzkdxv61
         mefQ==
X-Forwarded-Encrypted: i=1; AL+hErFk/54dxzkFCslmmzauK3VRJ/cio4nC3N3sQ2i8XWVr12XKwUN58bHzAEP8KWxrc8XZqQrQt3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiAMZYT/Lo0eEFI/3yMPSvq9NTCrlq5Y1/MKt4HOFXn/1TXodS
	INZOV66thT1/DDcJ1fz9VOCV/z8etnlzeGJYp1UiSe8nrkFIFZ0eVezpXbBsEY8U+frygls9cuP
	O4Plqdg==
X-Received: from dycqw11-n1.prod.google.com ([2002:a05:7300:c00b:10b0:386:ce6a:b261])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:8202:b0:386:b08e:4b7b
 with SMTP id 5a478bee46e88-389bc393a52mr1440233eec.29.1796785674095; Tue, 08
 Dec 2026 19:07:54 -0800 (PST)
Date: Wed,  9 Dec 2026 12:07:24 +0900
In-Reply-To: <20261209030745.2198852-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209030745.2198852-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209030745.2198852-10-kuniyu@google.com>
Subject: [PATCH v3 net-next 09/10] selftest: packetdrill: Add tests for
 Generic PLB.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

tcp_plb_loss_rate.pkt verifies that rehash happens when
cur_rate drops sharply.

tcp_plb_loss_rto_suspend.pkt verifies Generic PLB is also
suspended for net.ipv4.tcp_plb_suspend_rto_sec seconds.

tcp_plb_loss_tlp.pkt verifies spurious TLP does not rehash
but TLP loss rehashes the flow.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v3: Send new data before DSACK in tcp_plb_loss_tlp.pkt so
     ack > tlp_high_seq
v2: Add --ip_version=ipv6
---
 .../net/packetdrill/tcp_plb_loss_rate.pkt     |  84 +++++++++
 .../packetdrill/tcp_plb_loss_rto_suspend.pkt  | 169 ++++++++++++++++++
 .../net/packetdrill/tcp_plb_loss_tlp.pkt      | 112 ++++++++++++
 3 files changed, 365 insertions(+)
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_plb_loss_rto_suspend.pkt
 create mode 100644 tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.pkt

diff --git a/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt
new file mode 100644
index 000000000000..3b32807a528f
--- /dev/null
+++ b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt
@@ -0,0 +1,84 @@
+// SPDX-License-Identifier: GPL-2.0
+//
+// Test TCP Generic PLB: rate-drop triggered PLB rehash in Fast Recovery.
+//   - Phase 1: 4 Fast Recovery rounds (< 5) -> no rehash.
+//   - Phase 2: Drop cur_rate upon entering the 5th Fast Recovery -> rehash.
+
+--ip_version=ipv6
+
+`./defaults.sh
+sysctl -q net.ipv4.tcp_early_retrans=0
+sysctl -q net.ipv4.tcp_plb_loss_rehash_prob=255`
+
+    0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
+   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
+   +0 bind(3, ..., ...) = 0
+   +0 listen(3, 1) = 0
+
+// Use 10ms handshake RTT (srtt ~ 10ms, RTO ~ 210ms > 50ms rate-drop wait).
+ +.01 < S 0:0(0) win 32792 <mss 100,sackOK,nop,nop,nop,wscale 7>
+   +0 > S. 0:0(0) ack 1 <mss 1460,nop,nop,sackOK,nop,wscale 8>
+ +.01 < . 1:1(0) ack 1 win 320
+   +0 accept(3, ..., ...) = 4
+
+// Grow cwnd to 40 in Slow Start and record high plb_max_rate (~1125B / 10ms).
+   +0 write(4, ..., 3000) = 3000
+   +0 > (flowlabel 0x1) P. 1:1001(1000) ack 1
+ +.01 < . 1:1(0) ack 1001 win 320
+   +0 > (flowlabel 0x1) P. 1001:3001(2000) ack 1
+ +.01 < . 1:1(0) ack 3001 win 320
+
+// Phase 1: 4 Fast Recovery rounds (plb_loss_recoveries = 1..4 < 5 -> no rehash).
+   +0 write(4, ..., 400) = 400
+   +0 > (flowlabel 0x1) P. 3001:3401(400) ack 1
+ +.01 < . 1:1(0) ack 3001 win 320 <sack 3101:3401,nop,nop>
+   +0 > (flowlabel 0x1) . 3001:3101(100) ack 1
+   +0 %{ assert tcpi_rehash == 0, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 3401 win 320
+
+   +0 write(4, ..., 400) = 400
+   +0 > (flowlabel 0x1) P. 3401:3801(400) ack 1
+ +.01 < . 1:1(0) ack 3401 win 320 <sack 3501:3801,nop,nop>
+   +0 > (flowlabel 0x1) . 3401:3501(100) ack 1
+   +0 %{ assert tcpi_rehash == 0, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 3801 win 320
+
+   +0 write(4, ..., 400) = 400
+   +0 > (flowlabel 0x1) P. 3801:4201(400) ack 1
+ +.01 < . 1:1(0) ack 3801 win 320 <sack 3901:4201,nop,nop>
+   +0 > (flowlabel 0x1) . 3801:3901(100) ack 1
+   +0 %{ assert tcpi_rehash == 0, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 4201 win 320
+
+   +0 write(4, ..., 400) = 400
+   +0 > (flowlabel 0x1) P. 4201:4601(400) ack 1
+ +.01 < . 1:1(0) ack 4201 win 320 <sack 4301:4601,nop,nop>
+   +0 > (flowlabel 0x1) . 4201:4301(100) ack 1
+   +0 %{ assert tcpi_rehash == 0, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 4601 win 320
+   +0 %{ assert tcpi_ca_state == TCP_CA_Open, tcpi_ca_state }%
+
+// Phase 2 (5th recovery with delivery rate drop -> rehash): cwnd == 9.
+// Write 9 + 4 = 13 segments (1300B).
+// Batch 1 (900B) is sent with is_app_limited = 1.
+ +.01 write(4, ..., 1300) = 1300
+   +0 > (flowlabel 0x1) . 4601:5501(900) ack 1
+
+// ACK Batch 1 at +.01: clears app_limited and clocks out Batch 2 (400B)
+// with is_app_limited = 0.
+ +.01 < . 1:1(0) ack 5501 win 320
+   +0 > (flowlabel 0x1) P. 5501:5901(400) ack 1
+
+// Lose 5501:5601.
+// 1st SACK at +.05 updates rate sample to 1 segment / 50ms with is_app_limited = 0.
+// 2nd SACK makes sacked_out == 3 and enters Fast Recovery on the 5th recovery.
+ +.05 < . 1:1(0) ack 5501 win 320 <sack 5601:5701,nop,nop>
+   +0 < . 1:1(0) ack 5501 win 320 <sack 5601:5901,nop,nop>
+
+// Rate-drop on 5th recovery triggers rehash:
+// Fast retransmit has flowlabel 0x2 and tcpi_rehash == 1.
+   +0 > (flowlabel 0x2) . 5501:5601(100) ack 1
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+
+// Clean finish.
+ +.01 < . 1:1(0) ack 5901 win 320
diff --git a/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rto_suspend.pkt b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rto_suspend.pkt
new file mode 100644
index 000000000000..25207b6e459a
--- /dev/null
+++ b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rto_suspend.pkt
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0
+//
+// Test TCP Generic PLB: RTO reset of plb_loss_recoveries and RTO suspension.
+//   - Pre-RTO: 1 Fast Recovery sets plb_loss_recoveries = 1.
+//   - RTO    : rehashes the socket, sets plb_pause_until to [1.0s, 2.0s),
+//              and resets plb_loss_recoveries to 0.
+//
+//   - Phase 1: 5 Fast Recoveries within < 1.0s reach plb_loss_recoveries == 5
+//              with rate_prob == 255, but rehash is suppressed by plb_pause_until.
+//   - Phase 2: After > 2.0s, 4 Fast Recoveries (< 5) do not rehash, and the
+//              5th Fast Recovery clears plb_pause_until and triggers PLB rehash.
+
+--ip_version=ipv6
+
+`./defaults.sh
+sysctl -q net.ipv4.tcp_early_retrans=0
+sysctl -q net.ipv4.tcp_plb_loss_rehash_prob=255
+sysctl -q net.ipv4.tcp_plb_suspend_rto_sec=1`
+
+    0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
+   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
+   +0 bind(3, ..., ...) = 0
+   +0 listen(3, 1) = 0
+
+// Use 10ms handshake RTT.
+ +.01 < S 0:0(0) win 32792 <mss 100,sackOK,nop,nop,nop,wscale 7>
+   +0 > S. 0:0(0) ack 1 <mss 1460,nop,nop,sackOK,nop,wscale 8>
+ +.01 < . 1:1(0) ack 1 win 320
+   +0 accept(3, ..., ...) = 4
+
+// Grow cwnd to 40 in Slow Start and record high plb_max_rate (~1125B / 10ms).
+   +0 write(4, ..., 3000) = 3000
+   +0 > (flowlabel 0x1) P. 1:1001(1000) ack 1
+ +.01 < . 1:1(0) ack 1001 win 320
+   +0 > (flowlabel 0x1) P. 1001:3001(2000) ack 1
+ +.01 < . 1:1(0) ack 3001 win 320
+
+// Pre-RTO Fast Recovery: plb_loss_recoveries becomes 1.
+   +0 write(4, ..., 400) = 400
+   +0 > (flowlabel 0x1) P. 3001:3401(400) ack 1
+ +.01 < . 1:1(0) ack 3001 win 320 <sack 3101:3401,nop,nop>
+   +0 > (flowlabel 0x1) . 3001:3101(100) ack 1
+   +0 %{ assert tcpi_rehash == 0, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 3401 win 320
+
+// RTO: rehashes flowlabel to 0x2 (tcpi_rehash == 1), sets pause_until to [1s, 2s),
+// and resets plb_loss_recoveries from 1 to 0.
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x1) P. 3401:3501(100) ack 1
++.19~+.27 > (flowlabel 0x2) P. 3401:3501(100) ack 1
+ +.01 < . 1:1(0) ack 3501 win 320
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+
+// Phase 1: 5 Fast Recoveries within < 1.0s since RTO.
+// Recovery 1 (plb_loss_recoveries == 1):
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 3501:3601(100) ack 1
+ +.02 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 3601:3701(100) ack 1
+ +.01 < . 1:1(0) ack 3501 win 320 <sack 3601:3701,nop,nop>
+   +0 > (flowlabel 0x2) P. 3501:3601(100) ack 1
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 3701 win 320
+
+// Recovery 2 (plb_loss_recoveries == 2):
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 3701:3801(100) ack 1
+ +.02 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 3801:3901(100) ack 1
+ +.01 < . 1:1(0) ack 3701 win 320 <sack 3801:3901,nop,nop>
+   +0 > (flowlabel 0x2) P. 3701:3801(100) ack 1
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 3901 win 320
+
+// Recovery 3 (plb_loss_recoveries == 3):
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 3901:4001(100) ack 1
+ +.02 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 4001:4101(100) ack 1
+ +.01 < . 1:1(0) ack 3901 win 320 <sack 4001:4101,nop,nop>
+   +0 > (flowlabel 0x2) P. 3901:4001(100) ack 1
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 4101 win 320
+
+// Recovery 4 (plb_loss_recoveries == 4):
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 4101:4201(100) ack 1
+ +.02 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 4201:4301(100) ack 1
+ +.01 < . 1:1(0) ack 4101 win 320 <sack 4201:4301,nop,nop>
+   +0 > (flowlabel 0x2) P. 4101:4201(100) ack 1
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 4301 win 320
+
+// Deliver non-app-limited data and wait 50ms to establish low rate sample
+// (rate_prob == 255) before Recovery 5 in Phase 1:
+   +0 write(4, ..., 300) = 300
+   +0 > (flowlabel 0x2) . 4301:4501(200) ack 1
+ +.01 < . 1:1(0) ack 4501 win 320
+   +0 > (flowlabel 0x2) P. 4501:4601(100) ack 1
+ +.05 < . 1:1(0) ack 4601 win 320
+
+// Recovery 5 (plb_loss_recoveries reaches 5 and resets to 0; suppressed by pause_until):
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 4601:4701(100) ack 1
+ +.02 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 4701:4801(100) ack 1
+ +.01 < . 1:1(0) ack 4601 win 320 <sack 4701:4801,nop,nop>
+   +0 > (flowlabel 0x2) P. 4601:4701(100) ack 1
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 4801 win 320
+
+// Phase 2: Wait 2.5s (> 2.0s max suspension window).
+// Recovery 1 in Phase 2 (plb_loss_recoveries == 1):
+ +2.5 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 4801:4901(100) ack 1
+ +.02 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 4901:5001(100) ack 1
+ +.01 < . 1:1(0) ack 4801 win 320 <sack 4901:5001,nop,nop>
+   +0 > (flowlabel 0x2) P. 4801:4901(100) ack 1
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 5001 win 320
+
+// Recovery 2 in Phase 2 (plb_loss_recoveries == 2):
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 5001:5101(100) ack 1
+ +.02 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 5101:5201(100) ack 1
+ +.01 < . 1:1(0) ack 5001 win 320 <sack 5101:5201,nop,nop>
+   +0 > (flowlabel 0x2) P. 5001:5101(100) ack 1
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 5201 win 320
+
+// Recovery 3 in Phase 2 (plb_loss_recoveries == 3):
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 5201:5301(100) ack 1
+ +.02 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 5301:5401(100) ack 1
+ +.01 < . 1:1(0) ack 5201 win 320 <sack 5301:5401,nop,nop>
+   +0 > (flowlabel 0x2) P. 5201:5301(100) ack 1
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 5401 win 320
+
+// Recovery 4 in Phase 2 (plb_loss_recoveries == 4):
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 5401:5501(100) ack 1
+ +.02 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 5501:5601(100) ack 1
+ +.01 < . 1:1(0) ack 5401 win 320 <sack 5501:5601,nop,nop>
+   +0 > (flowlabel 0x2) P. 5401:5501(100) ack 1
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 5601 win 320
+
+// Deliver non-app-limited data and wait 50ms to establish low rate sample:
+   +0 write(4, ..., 300) = 300
+   +0 > (flowlabel 0x2) . 5601:5801(200) ack 1
+ +.01 < . 1:1(0) ack 5801 win 320
+   +0 > (flowlabel 0x2) P. 5801:5901(100) ack 1
+ +.05 < . 1:1(0) ack 5901 win 320
+
+// Recovery 5 in Phase 2 (plb_loss_recoveries reaches 5 -> clears pause_until and rehashes):
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 5901:6001(100) ack 1
+ +.02 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 6001:6101(100) ack 1
+ +.01 < . 1:1(0) ack 5901 win 320 <sack 6001:6101,nop,nop>
+   +0 > (flowlabel 0x3) P. 5901:6001(100) ack 1
+   +0 %{ assert tcpi_rehash == 2, tcpi_rehash }%
+ +.01 < . 1:1(0) ack 6101 win 320
diff --git a/tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.pkt b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.pkt
new file mode 100644
index 000000000000..c6e14c0006a9
--- /dev/null
+++ b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.pkt
@@ -0,0 +1,112 @@
+// SPDX-License-Identifier: GPL-2.0
+//
+// Test TCP Generic PLB: TLP loss probe triggered PLB rehash.
+//   - Setup: Establish high plb_max_rate and 4 Fast Recoveries
+//            so plb_loss_recoveries == 4.
+//
+//   - Part A: Spurious TLP acked by DSACK does not call
+//             tcp_plb_check_rehash_loss() -> no rehash.
+//   - Part B: Real tail loss detected by TLP (after(ack, tp->tlp_high_seq))
+//             increments plb_loss_recoveries to 5 and triggers PLB rehash.
+
+--ip_version=ipv6
+
+`./defaults.sh
+sysctl -q net.ipv4.tcp_plb_loss_rehash_prob=255`
+
+    0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
+   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
+   +0 bind(3, ..., ...) = 0
+   +0 listen(3, 1) = 0
+
+// Use 10ms handshake RTT.
+ +.01 < S 0:0(0) win 32792 <mss 100,sackOK,nop,nop,nop,wscale 7>
+   +0 > S. 0:0(0) ack 1 <mss 1460,nop,nop,sackOK,nop,wscale 8>
+ +.01 < . 1:1(0) ack 1 win 320
+   +0 accept(3, ..., ...) = 4
+
+// Grow cwnd to 40 in Slow Start and record high plb_max_rate (~1125B / 10ms).
+   +0 write(4, ..., 3000) = 3000
+   +0 > (flowlabel 0x1) P. 1:1001(1000) ack 1
+ +.01 < . 1:1(0) ack 1001 win 320
+   +0 > (flowlabel 0x1) P. 1001:3001(2000) ack 1
+ +.01 < . 1:1(0) ack 3001 win 320
+
+// Trigger 4 Fast Recovery rounds so plb_loss_recoveries == 4 (< 5).
+   +0 write(4, ..., 400) = 400
+   +0 > (flowlabel 0x1) P. 3001:3401(400) ack 1
+ +.01 < . 1:1(0) ack 3001 win 320 <sack 3101:3401,nop,nop>
+   +0 > (flowlabel 0x1) . 3001:3101(100) ack 1
+ +.01 < . 1:1(0) ack 3401 win 320
+
+   +0 write(4, ..., 400) = 400
+   +0 > (flowlabel 0x1) P. 3401:3801(400) ack 1
+ +.01 < . 1:1(0) ack 3401 win 320 <sack 3501:3801,nop,nop>
+   +0 > (flowlabel 0x1) . 3401:3501(100) ack 1
+ +.01 < . 1:1(0) ack 3801 win 320
+
+   +0 write(4, ..., 400) = 400
+   +0 > (flowlabel 0x1) P. 3801:4201(400) ack 1
+ +.01 < . 1:1(0) ack 3801 win 320 <sack 3901:4201,nop,nop>
+   +0 > (flowlabel 0x1) . 3801:3901(100) ack 1
+ +.01 < . 1:1(0) ack 4201 win 320
+
+   +0 write(4, ..., 400) = 400
+   +0 > (flowlabel 0x1) P. 4201:4601(400) ack 1
+ +.01 < . 1:1(0) ack 4201 win 320 <sack 4301:4601,nop,nop>
+   +0 > (flowlabel 0x1) . 4201:4301(100) ack 1
+ +.01 < . 1:1(0) ack 4601 win 320
+   +0 %{ assert tcpi_rehash == 0, tcpi_rehash }%
+
+// Part A: DSACK TLP (no actual loss) must NOT call tcp_plb_check_rehash_loss().
+// cwnd == 9. Write 9 + 2 = 11 segments (1100B) so Batch 2 (5501:5701, 200B)
+// is clocked out with is_app_limited = 0.
+   +0 write(4, ..., 1100) = 1100
+   +0 > (flowlabel 0x1) . 4601:5501(900) ack 1
+ +.01 < . 1:1(0) ack 5501 win 320
+   +0 > (flowlabel 0x1) P. 5501:5701(200) ack 1
+
+// With packets_out == 2 > 1 and srtt == 10ms, TLP probe fires
+// at 2 * srtt + 2ms = 22ms:
++.018~+.040 > (flowlabel 0x1) P. 5601:5701(100) ack 1
+
+// Wait +.05 (< 210ms RTO) and ACK 5601 (1 segment / ~72ms with is_app_limited = 0),
+// rearming RTO while keeping tlp_high_seq == 5701.
+ +.05 < . 1:1(0) ack 5601 win 320
+
+// Send new data while TLP is in flight (tlp_high_seq remains 5701) so the
+// DSACK arrives with a cumulative ACK beyond tlp_high_seq (ack 5801 > 5701).
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x1) P. 5701:5801(100) ack 1
+
+// Wait +.05 and receive DSACK with ack 5801 > tlp_high_seq (5701).
+// FLAG_DSACK_TLP takes precedence over after(ack, tp->tlp_high_seq) and
+// skips tcp_plb_check_rehash_loss(), so plb_loss_recoveries stays 4 and
+// no rehash occurs.
+ +.05 < . 1:1(0) ack 5801 win 320 <sack 5601:5701,nop,nop>
+   +0 %{ assert tcpi_rehash == 0, tcpi_rehash }%
+
+// Part B: TLP Loss Recovery (after(ack, tp->tlp_high_seq)) calls
+// tcp_plb_check_rehash_loss(), incrementing plb_loss_recoveries to 5.
+// Write 2 segments (200B) so packets_out == 2 > 1:
+   +0 write(4, ..., 200) = 200
+   +0 > (flowlabel 0x1) P. 5801:6001(200) ack 1
+
+// With packets_out == 2 > 1 and srtt ~ 18ms, TLP probe fires at
+// 2 * srtt + 2ms ~ 38ms (tlp_high_seq = 6001):
++.028~+.055 > (flowlabel 0x1) P. 5901:6001(100) ack 1
+
+// Sender transmits new data while TLP is in flight (tlp_high_seq remains 6001):
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x1) P. 6001:6101(100) ack 1
+
+// Peer cumulatively ACKs 6101 (ack 6101 > tlp_high_seq 6001).
+// tcp_process_tlp_ack() runs before tcp_rate_gen(), sees
+// after(ack, tp->tlp_high_seq) on the 5th recovery, and triggers rehash!
+ +.01 < . 1:1(0) ack 6101 win 320
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+
+// Outbound packet now has flowlabel 0x2.
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 6101:6201(100) ack 1
+ +.01 < . 1:1(0) ack 6201 win 320
-- 
2.56.1.987.g2ec0ab4260-goog

