Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989652;
	b=2GywllOJiDkngBsuOFjjYWLkxrJk5ahywDz6VcmyZw888PpN2c5JpWkvCWcZxAMlYlPz
	 UHtuFhcOqGC6lM3TEGBVJp/2ptKWATxcOj5BEI3DFchwZA00h6b0hlz3V8t6vIld23Nan
	 4W8KdqjPL0BL35plSRtBSP5bP6UUlauMHUKwkAJMV4fwn+FIxxqGFu/iUPSE4lclzrCe2
	 kXTEiyBE6cTsGDSrGC+nur6Bw1ISGF6+VUJvyGSC1pXX0tM9qCdF9wxecKM0fpwfTB6nI
	 +Dsa66r/UvURvn6vKdwhQEgA+lo5dJw4x8p7nnJCQZeNymVmUeIBMmEyrvjMaM/Mlbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IgU9jiQzQbSbPnmcH5nlxBkm60exLTlCTD/8L5/b7DU=;
	b=RPRqDMd2DSRj+inYGDWcnSpfYu2MDEIsaVN8aFySw9strNXJcC1oXW8G0L+pQ1ErJ8mS
	 x53VGB5f308HLNpaGFCUvuszJzTlAzDm4yMYRtaR4G3mfZ39OgJvOcPkuWJyxPgscy0iL
	 wRFgmO/HG+sg87H33FkwkVwdXRv3sE8uN///KOChgfVU/7Q5hGv/kNz8CRetG/xX7Pl8e
	 PFVEbpkIOrMrbGFuiniOBYjacL+7eaH2BZ5q74D+ByrweMKfC3YdcTfG+F2dBGAtrGTUF
	 g+H5FqY/AMud/FTW7aCqUh6Lc+KzyUtOVoGxU7bz6cgAxcmTy529AR/vmZQVS0XW8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b="eO//n9Nl";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FFF606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 01:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96FFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=eO//n9Nl
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c566eb60272so228956366b.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1797989650; x=1798594450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IgU9jiQzQbSbPnmcH5nlxBkm60exLTlCTD/8L5/b7DU=;
        b=eO//n9NliA0SIp6a7+HvTzOXxIPLnf6zlLU7fwbTiKi0MvPnGmzYO9U/HWlJmzCIHn
         gUTV/bqG7zkVCUviGFwWst5svZJmidMpqUGe/mmrsHssqGo3/0nFtVuXi4PCP5+vaEtz
         BPBYw3oMHruSl6Ew2a2i0mMMXQZw8q3fNLDyw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797989650; x=1798594450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IgU9jiQzQbSbPnmcH5nlxBkm60exLTlCTD/8L5/b7DU=;
        b=CHgRm8z8JC9cBrAWDhXGZhCg3ocO1U+KNjrmmDisGfrUyelElBS93HwYDI0JHGHzmg
         s+IOcjQbTopNG+ehdr0gQsuR+go18gLeFLahBluKxNO2fzVVQqUeXTplwH4lc0I+3U4p
         af/0IA/O3/NWsN6qHneLa+LFP7manhtNXK9BZ8pFQmhtOWvXpHtT/kK5Yt5LHSB0V7MW
         um+BTH69V8lCuZYZWhIlPmcevIcKjbHUriWK4ps4Yvq6hk9ue3nTGmq9PO2dmDlRmnjn
         sMs9QxYiRwXB0FPAUNRzfaxjuAHeQOsF/3+iN7yTO9kbBHRT+XRuQ1a2w7qjbM7asHo5
         TW4g==
X-Forwarded-Encrypted: i=1; AL+hErEWl7elviJ0xijh1kh1Sevo9MQgF3iX+qgkMQ7p/c92o/8Gk1gVTkPupaRxock7BB6hGOhGtyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwhh8e1SA/rGVCUHkCoOGopleG8x/vHazDZCumhECPbiHeqZO/
	AMoSYnW96ds0dWzL581OBdpRzj/aZ6BvVtzoIC4tzj5i5gCfoFQsAK79fmp5EktdwA==
X-Gm-Gg: AZFdTZfeQQRSfEYVzX/hXP+1NkRxzeswT2DAxrUvqBExPBDakIhuRfKUSZQAw1EUX6p
	3hue0YzbNnOyLckZgr1NfCHfc6qtRx+kTXEo+8pnqe+V+VmmcwriNHvMfkZBST/xL9VpwNzj5NN
	W9oTJ+DEWVtEDAhKRHh6KOBXaS9WJd9q06vnwORjNZ5BX5fcZkswsadXQ4OmSHrjWmm27sqSGWV
	agJl3mzuejLLdp2TSu0j62SGphZdA/HfxX9x8eIwdzziU413xqdO11DuZPqNudJJKyi+WYqId0S
	keKBgNjCBr8krxOmOCTouCmcksqqdavnjWbnpPogJx/OxB9K9LOfOctRPbpdWHW3/+qmakD4qKg
	m09Ava8fjVGVF9Pr6H2OZcdIpfzTjVMcuVgcovrBXWcVRlb0YkSGgyE4FDPjWRYX1HlRgwycaL4
	DWCouxTVydqFgNwBLnZV9KDIgrNE3Ur8KG3z8ITMrZHwMoe+rBVNrz053pKvq9CnnSPONIN7ScC
	uqIyLjJMqd0ANPu/jg9SLX+XJIIB6Z7NSCB/Wg2DEx5xUiJ647MX99sxjR3qzyCyIY6x/u3FYJG
	7LrTQPNR3VOln/ARlHph3x0E3YJkxwgFCCtEyDQKM0fmvNZIiOprDuY0TZOVb9Atxb0L+2Jlizn
	RVJ4DOHzezntKlMD0iUSUgzFa0hliadFpZQwQvi6GXAGRdYvrZYketqO0P12ODBhsL7kCCXKYwV
	AXcQrLqLs/Ck77hrJAzHDakJgUApBMp3HrJcllMI3Y+exqKhkoLlROA4B1cDVz22tqVqyhmvPoV
	VoASVUk+nKhS3+zV6ERpBI77orR0uE=
X-Received: by 2002:a17:907:1611:b0:c35:babe:ab44 with SMTP id a640c23a62f3a-c59ea4a0363mr281233366b.0.1797989649986;
        Tue, 22 Dec 2026 17:34:09 -0800 (PST)
Received: from localhost.localdomain ([89.174.254.11])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3368sm291633466b.38.2026.12.22.17.34.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 17:34:09 -0800 (PST)
From: Marcin Kowalczyk <m.kowalczyk@ieee.org>
To: intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: [PATCH iwl-net] e1000: avoid counting linear payload multiple times in TSO
Date: Wed, 23 Dec 2026 02:33:41 +0100
Message-ID: <20261223013341.12978-1-m.kowalczyk@ieee.org>
X-Mailer: git-send-email 2.54.0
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

e1000_tx_map() accounts for each extra TSO segment by adding
skb_headlen(skb). When a forwarded GRO skb carries payload in its
linear head, those payload bytes get counted once per segment instead
of once per skb, inflating tx_bytes and the byte count used for
dynamic interrupt moderation.

skb->len already includes all payload and one set of headers. Pass the
header length already computed via skb_tcp_all_headers() in
e1000_xmit_frame() to e1000_tx_map() so each extra segment adds only
its headers. Leave DMA mappings, offload setup, and packet counts
unchanged.

This discrepancy showed up during a TCP download through a MIPS router
guest. To reproduce it, forward TCP/IPv4 bursts between lwIP peers
with GRO, GSO, and TSO enabled on both e1000 ports, then compare the
egress tx_bytes delta with the sum of ingress Ethernet frame lengths
(including padding and excluding the FCS). No driver instrumentation or
fault injection was needed.

On Linux 6.1.195 under QEMU 6.2.0 (MIPS Malta, emulated e1000), one
batch of 480 segments carrying 1440 bytes each plus 16 SYN-ACKs (140
skbs at the FORWARD hook for 496 frames) counted 1230720 bytes
instead of 718080, an excess of (496 - 140) * 1440 = 512640 bytes.
With the fix, tx_bytes matched the reference across all 15 batches on
four egress ports, accounting separately for QEMU's extra empty TCP
frames.

The overcount was also reproduced on the net tree under x86-64 QEMU.
With the fix, tx_bytes matched the reference for TCP bursts ending in
full or short segments as well as small TCP and UDP packets. The
net_core KUnit suite and stats.py procfs_hammer kselftest passed, and
x86-64 W=1 builds (allyesconfig and allmodconfig) completed without
e1000 warnings. All testing used emulated NICs; no physical hardware
was tested.

Codex helped diagnose the counter discrepancy and cross-check the
patch and test harness.

Fixes: 7753b171c4e7 ("e1000: tune our dynamic itr transmit packet accounting")
Cc: stable@vger.kernel.org
Signed-off-by: Marcin Kowalczyk <m.kowalczyk@ieee.org>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index d7e279b739b8..e2f8de8b0db2 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -2824,7 +2824,7 @@ static int e1000_tx_map(struct e1000_adapter *adapter,
 			struct e1000_tx_ring *tx_ring,
 			struct sk_buff *skb, unsigned int first,
 			unsigned int max_per_txd, unsigned int nr_frags,
-			unsigned int mss)
+			unsigned int mss, u8 hdr_len)
 {
 	struct e1000_hw *hw = &adapter->hw;
 	struct pci_dev *pdev = adapter->pdev;
@@ -2940,8 +2940,8 @@ static int e1000_tx_map(struct e1000_adapter *adapter,
 	}
 
 	segs = skb_shinfo(skb)->gso_segs ?: 1;
-	/* multiply data chunks by size of headers */
-	bytecount = ((segs - 1) * skb_headlen(skb)) + skb->len;
+	/* TSO repeats only the headers. The linear head can include data. */
+	bytecount = skb->len + (segs - 1) * hdr_len;
 
 	tx_ring->buffer_info[i].skb = skb;
 	tx_ring->buffer_info[i].segs = segs;
@@ -3107,6 +3107,7 @@ static netdev_tx_t e1000_xmit_frame(struct sk_buff *skb,
 	unsigned int len = skb_headlen(skb);
 	unsigned int nr_frags;
 	unsigned int mss;
+	u8 hdr_len = 0;
 	int count = 0;
 	int tso;
 	unsigned int f;
@@ -3135,7 +3136,6 @@ static netdev_tx_t e1000_xmit_frame(struct sk_buff *skb,
 	 * drops.
 	 */
 	if (mss) {
-		u8 hdr_len;
 		max_per_txd = min(mss << 2, max_per_txd);
 		max_txd_pwr = fls(max_per_txd) - 1;
 
@@ -3242,7 +3242,7 @@ static netdev_tx_t e1000_xmit_frame(struct sk_buff *skb,
 		tx_flags |= E1000_TX_FLAGS_NO_FCS;
 
 	count = e1000_tx_map(adapter, tx_ring, skb, first, max_per_txd,
-			     nr_frags, mss);
+			     nr_frags, mss, hdr_len);
 
 	if (count) {
 		/* The descriptors needed is higher than other Intel drivers
-- 
2.34.1

