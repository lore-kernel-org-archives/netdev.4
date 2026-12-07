Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613314;
	b=mwsyyT5wFsjoHc3B/r8gBdX1HNLfgGLXhQRO475pDTp4JCtX16+98iuW8FUwHerxgESa
	 I5JSfZUuI0eC0pq03gsrFtvgY9N2ZHCbC0vllDuFv3GOhVf6v7JbIbMOaWGYOtX+MlX4B
	 km9eMxlFvP1nfCnG563xl6gfX+a5bMQkrO47mPkR1msMlXYast7lygpKosSopleM534Ga
	 9hPTOKNcumSxQP7Fsq4o0J8cV3ErQLJPjrnlvXGKiGnP9WgIkK4GGm3LzI4gKLZw04JcP
	 ERfJ9KvkuTaWBuXZM3TfV2pKKXi6l+XQODAbsHscYevUHMnYWvtwWjgSAD6fBiDPPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Nf1bYIgX4VopmYiVS/FOlpoIICOOxB0lEYyiLD3n05w=;
	b=QHqKCk9tNPxqE1d5UpGnUBr5qaTOmrNW2s32NF+H+HfBaE8j8dVCW6GNK+oQZQZj+oRl
	 fJUg27SVonfcoHyuWivjQi6sj1SwRsPAL0xmn9iIFygPsY139oekp0IqufRHT7y/KnYW+
	 ootul6wnIoLgGUOauTKtdw4LJJ3O5nnOtRzqKxgHgbpnqx8l1E7LiO3xBOIUSLide5RKh
	 hHmpj9ayBMM623I23YeA9IEeKLLqjq68xmvsoiLLm8gboLJr3e66GR62XpmZilJwD0lph
	 tITL7gOtll7Z6yvHDjMczeW31vj6MavhSZ2bm177iMCjauXOFxYfyg9wBqBKDqgQ5Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="DwuyC/kT";
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9AC606A68A
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E9AC606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DwuyC/kT
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so1586057a12.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796613313; x=1797218113; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nf1bYIgX4VopmYiVS/FOlpoIICOOxB0lEYyiLD3n05w=;
        b=DwuyC/kT9tGuSnSdONVtsb7ag3Gx4IfJ1b5DxUvZXq3IBFIkOdbNqM/BEDIq4rcQ9w
         g20wr76yabHVOw+zq3hNJB8duDb+z7uRBgyHLiJj99wX0/Q+8zfFbqjKDilnU8XBJcBv
         yYj/LEZGPU/9pfhSRf44iA4Kjg0LnUajkPNKds1/i/1mcUHTwQDpk/0+z2s9vlzyuwMP
         pluYQVOufj8yiBctP3xM/dvI6g3yRu62ixR6l6JURxGRFa6csUEUprY8nC8ATNMfBML+
         vjSoFFvkCCARPoFavZFVQQb2ZFl5uL4keau254Ic8e9h/5c79QmucgqJY4w0HIA6PF8q
         YfWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613313; x=1797218113;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nf1bYIgX4VopmYiVS/FOlpoIICOOxB0lEYyiLD3n05w=;
        b=e3smvBpGdm/fxfOiQCkO1xPs6lbJ0HDkPQlHGH6shSCKJouoyaAebNMARXV1jly+B4
         T8sC6WZOKV/rGGDtbGd9chd5+jPMGZ6M1WM7IvA96fz4B3uz6TFEd5TMxPe4YyWFbgeq
         DuEczOIdRsLYu9FoJsMgecp51R98LEzDXiSh1EYnsrFvM+siWM3OyMOHqluAaeqluVFf
         4WXGsiWNOUGKwmM47PaOMFCayI7zhsYPywoJeJR5npyajF6hQkzreMe/BsLSmgdTTl2p
         GXfhBLZaFAhva40jiDDJD0pCgfthpebPVTZvsx4YF9FU8gNZtOW0Nw1WmB+WW3HNq/gC
         guOA==
X-Forwarded-Encrypted: i=1; AL+hErHCaMZ1gl28RARVGzNqaU+VAT7johtJm64Snb4sp2IUscfonLi2ksQIRsWs0aVkXF2YTI5Ar1Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+U+ugwMKNUVKAReCqqlZ403Vb27soYj5gLbht+dpNKdAIOsYKK
	jFVE0iTBP3agbAgSqwP6oz7hx1EHCiZRWVO8zm4sOfF6Ytant1ZW47mQusfLE+c3KdhPH1sQBY9
	2Aom7IA==
X-Received: from pgckw4-n2.prod.google.com ([2002:a05:6a02:8d04:20b0:ce1:5480:6e30])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:9182:b0:3e2:8f64:e500
 with SMTP id adf61e73a8af0-4156261e873mr9034323637.62.1796613313371; Sun, 06
 Dec 2026 19:15:13 -0800 (PST)
Date: Mon,  7 Dec 2026 12:14:37 +0900
In-Reply-To: <20261207031505.1813000-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207031505.1813000-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207031505.1813000-10-kuniyu@google.com>
Subject: [PATCH v2 net-next 09/10] selftest: packetdrill: Add tests for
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
v2: Add --ip_version=ipv6
---
 .../net/packetdrill/tcp_plb_loss_rate.pkt     |  84 +++++++++
 .../packetdrill/tcp_plb_loss_rto_suspend.pkt  | 169 ++++++++++++++++++
 .../net/packetdrill/tcp_plb_loss_tlp.pkt      | 105 +++++++++++
 3 files changed, 358 insertions(+)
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
index 000000000000..1de36dcfc13f
--- /dev/null
+++ b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.pkt
@@ -0,0 +1,105 @@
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
+// Wait +.05 and receive DSACK. FLAG_DSACK_TLP skips tcp_plb_check_rehash_loss(),
+// so plb_loss_recoveries stays 4 and no rehash occurs.
+ +.05 < . 1:1(0) ack 5701 win 320 <sack 5601:5701,nop,nop>
+   +0 %{ assert tcpi_rehash == 0, tcpi_rehash }%
+
+// Part B: TLP Loss Recovery (after(ack, tp->tlp_high_seq)) calls
+// tcp_plb_check_rehash_loss(), incrementing plb_loss_recoveries to 5.
+// Write 2 segments (200B) so packets_out == 2 > 1:
+   +0 write(4, ..., 200) = 200
+   +0 > (flowlabel 0x1) P. 5701:5901(200) ack 1
+
+// With packets_out == 2 > 1 and srtt ~ 18ms, TLP probe fires at
+// 2 * srtt + 2ms ~ 38ms (tlp_high_seq = 5901):
++.028~+.055 > (flowlabel 0x1) P. 5801:5901(100) ack 1
+
+// Sender transmits new data while TLP is in flight (tlp_high_seq remains 5901):
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x1) P. 5901:6001(100) ack 1
+
+// Peer cumulatively ACKs 6001 (ack 6001 > tlp_high_seq 5901).
+// tcp_process_tlp_ack() runs before tcp_rate_gen(), sees
+// after(ack, tp->tlp_high_seq) on the 5th recovery, and triggers rehash!
+ +.01 < . 1:1(0) ack 6001 win 320
+   +0 %{ assert tcpi_rehash == 1, tcpi_rehash }%
+
+// Outbound packet now has flowlabel 0x2.
+   +0 write(4, ..., 100) = 100
+   +0 > (flowlabel 0x2) P. 6001:6101(100) ack 1
+ +.01 < . 1:1(0) ack 6101 win 320
-- 
2.56.1.915.g69d5ec7298-goog

