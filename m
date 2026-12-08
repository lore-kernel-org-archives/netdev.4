Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763328;
	b=WwKNV1VW0ls8bXBDQ+m3z5oJH1Q6Vc8lLnRyPGdKlKoEyJuMcAXoUt7bZ1sK9pBXPsXG
	 9jdRf4FPRbGJutMv7OmiwYjPZeXaL4XPukBu1wHyxcF20UwfFjyYe+yRud1k77lloiZkM
	 Kzu6lFy23yuFEUYm9yMc6o4yzY6Jt40D80o8zfL90177jKmzRtBYX9uaAwGkjLVWyVx05
	 JIZaNukWny82WzD2XBH2/mpL9N+0naahDcZz5RCaUWSlCdVBAN2PS2pYNYLJQH60TH2Vf
	 WWL7rgZ0lPczC7vGBYtUb9aMcCL3FrP8IET1UBIXIKvIAhMSemnT4ceycTGSqDlyW1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kFkq6MJTmmhZ6jenDAeIlyDlAu3m2tmYU3q71yF3KTk=;
	b=mpK/+QchjF5D7Yof14E26XPK/LKlKLFB/8Xq6kdHhGdaCOn3KSIlXgwfbozf8sVw8Pgy
	 DzlJKN+zqVjggGo7RWCGz9qaGwtyppLtxXND+laH9pc03aze7DEV35xQo6FAcp12kUUpo
	 dpTZ3XsykMPAW3df8abaDfDj8DlhIZe4s5+PhK749o6RKhIkK3qjM90LWWTTNVBFJ4A4C
	 5YvAtdvMZyNKtYvBDTbdBu1/qHcuDhVYquIpYTMie5siRuLliEjYnaHFgPHroAFSSpHJy
	 aTDWThjkVLgq0En7ImSLFqlNTlfpuEuSDa7OMMDLK1dLKzUYwiLmEs2IA6avKDAw1Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eKAqfIO7;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE90606A33B
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 20:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE90606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eKAqfIO7
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f066274caeso376495ad.2
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 12:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763327; x=1797368127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFkq6MJTmmhZ6jenDAeIlyDlAu3m2tmYU3q71yF3KTk=;
        b=eKAqfIO7aIBEzHAT0qQZXI664z+x+0qVaw3fQo6zJ98oMy3uAe5nYdpgdWboeb7xSN
         OQgUxS+aI/nrxO8qp78TIogr16/kv6LoDilygGd6ysr39XmSs2r66JVzG3hbcdgNdC9H
         KeGhEgcG/wbWRhIGEwZzm/C+FvOxFHQ7hPN62Fle1kA+6Idsq95kO/g/5XbvCpiv4c9J
         h9delLYPdua0QDNd+3n9nkjkGhZm3ijttOG8hhlYuGYAEw+lrMotP7kK5GFzHF9zFMV8
         okwvawlnWTVz3oDspZ6/OnDWtLpyjhfoeuZiKsR62PMgJ6b0VyK1sxqktX+4GmY8USjb
         iwEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763327; x=1797368127;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFkq6MJTmmhZ6jenDAeIlyDlAu3m2tmYU3q71yF3KTk=;
        b=L4eS5jcTQpxjCPbi68aY+U+fPS9dbwSGlYCUzi0hp4CVw2yC+Us/DMlweRytv9isBM
         LjLGi4MYu+8V/m48jLJMfkE4CkWD/OoxTMeBByPB6rjUud27lFtLyDGWvlTl9XRYff2b
         CNnS967aWYZEHeZnq1gs6FsV0Jmd4u3nX8XEZOlVNnP3PMIn4Bmx2RFqeuk6jDy5G8Bu
         PQXvWSvuCp1112CzKTqoqavgbZc3sZcloGhfsn4KqKIu5h3h867wvhn+HwI9CFzIAb59
         oN1wui72N/1wXpUnSQQPgdhZEoxPEocNXz8kNICEIpcYKoq0WL4A6K+c6MN9XQxR5Fwo
         npdQ==
X-Gm-Message-State: AB4q+uGVLgTQTGwO0ONjv30Hr1qcWBc3Ro+DKI9xHJJseT+dVglkONjj
	Da4Nd4DCnqp+cvDgJeOjREC7sNUDgfApVfhDPm02gK7IAD816qslhuDg
X-Gm-Gg: AZFdTZc6AQibZmrIqGMvHc1Styhp9bh02xvTwfwdLY8rmoIY0Ew0NWdXotmveQulMrm
	tkFeprgx7wFkfQ+b7+eq/GqIH5pXqh7gidn/i3mxbPbU80j4f/R6iW1d08vRf7JT8PU5DQCdsYu
	OBXYnS6DG8NONRd50Xmk6Jn7Xs7WrT40BfhzM90rX15zZ/U7C8pza/pR/SWre6F+EgUfrFsngyz
	ewtnfWru8j6e1Lgp1o+RzlNGdE2mTMvzscwkPfp5bj9iyiR498CpLMoLIyqNx4ni5/UBe0Kq48j
	lim6QoKgBfzes2Ov/SAyR17rNfhiLKHD/byQHP956wL1dmyBQs6i+Y8qs0GI1M015nH12Ybj+5O
	fyk/8iRyaNxTc4lETiuikkemNP8E1VkagTsC3EyI+CMQD/J7ztjG4k1FVPqFnWOdHAPuVETX7/w
	2SUwYx04OHtwFbIrv3o5wT1lmJ9mEt1K5AczUErNimfMfHa6X4Zu+IBl4A8D4o1LLodK0yGVvaT
	HnwwGuumo+A6ZFAlwvlWJIy2ZfC28p2Zwr9ZM/iuI6TLjjTEFWijCGQ7SAuRW+/pmPVgfJJxNTm
	N273TF1z++Cb46vSsljSlhKEBInOKpasAQ==
X-Received: by 2002:a17:90b:52d0:b0:3b5:1840:8e4 with SMTP id 98e67ed59e1d1-3b86f6b904emr866716a91.14.1796763327481;
        Tue, 08 Dec 2026 12:55:27 -0800 (PST)
Received: from localhost ([2a03:2880:7ff:8::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcfb4sm397903b3a.6.2026.12.08.12.55.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:55:27 -0800 (PST)
From: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
To: "David S. Miller" <davem@davemloft.net>
Cc: netdev@vger.kernel.org,
	Alexander Duyck <alexanderduyck@fb.com>,
	Jakub Kicinski <kuba@kernel.org>,
	kernel-team@meta.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Mina Almasry <almasrymina@google.com>,
	Dimitri Daskalakis <daskald@meta.com>,
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Subject: [PATCH net RESEND 4/4] eth: fbnic: wait for both TWQs of a Tx queue to go idle
Date: Tue,  8 Dec 2026 12:55:20 -0800
Message-ID: <20261208205520.309882-5-dimitri.daskalakis1@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com>
References: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com>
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

From: Dimitri Daskalakis <daskald@meta.com>

TWQ_IDLE, TQS_IDLE and TDE_IDLE have a bit per Tx work queue. Bit 2q
is for TWQ0, and bit 2q+1 is for TWQ1. fbnic_wait_queue_idle() only
tests bit q, which belongs to queue q/2. Thus, the wait covers a TWQ
of the wrong queue (except when q = 0).

Test both of the queue's TWQ bits in those registers.

This bug was found by AI and verified in QEMU.

Forced TWQ1 of Tx queue 3 to never read idle in QEMU, with rx 2 tx 2
(queue 3 is the XDP Tx queue of rxq 1's vector), and bound devmem to
rxq 1:
  before: bind succeeds
  after:  bind fails with ETIMEDOUT:
    wait for queue Tx3 idle failed 0x0800(0): ffffff7f (mask: 000000c0)

Fixes: da43127a8edc ("eth: fbnic: support queue ops / zero-copy Rx")
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
---
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c | 32 ++++++++++++--------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
index 62b67940c13e..fe769c33b117 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
@@ -2532,36 +2532,44 @@ int fbnic_wait_all_queues_idle(struct fbnic_dev *fbd, bool may_fail)
 	return err;
 }
 
+struct fbnic_queue_idle_reg {
+	u32 reg;
+	u8 bits_per_q;
+};
+
 static int
 fbnic_wait_queue_idle(struct fbnic_net *fbn, bool rx, unsigned int idx)
 {
-	static const unsigned int tx_regs[] = {
-		FBNIC_QM_TWQ_IDLE(0), FBNIC_QM_TQS_IDLE(0),
-		FBNIC_QM_TDE_IDLE(0), FBNIC_QM_TCQ_IDLE(0),
+	static const struct fbnic_queue_idle_reg tx_regs[] = {
+		{ FBNIC_QM_TWQ_IDLE(0), 2 }, { FBNIC_QM_TQS_IDLE(0), 2 },
+		{ FBNIC_QM_TDE_IDLE(0), 2 }, { FBNIC_QM_TCQ_IDLE(0), 1 },
 	}, rx_regs[] = {
-		FBNIC_QM_HPQ_IDLE(0), FBNIC_QM_PPQ_IDLE(0),
-		FBNIC_QM_RCQ_IDLE(0),
+		{ FBNIC_QM_HPQ_IDLE(0), 1 }, { FBNIC_QM_PPQ_IDLE(0), 1 },
+		{ FBNIC_QM_RCQ_IDLE(0), 1 },
 	};
+	const struct fbnic_queue_idle_reg *regs;
 	struct fbnic_dev *fbd = fbn->fbd;
 	unsigned int val, mask, off;
-	const unsigned int *regs;
 	unsigned int reg_cnt;
 	int i, err;
 
 	regs = rx ? rx_regs : tx_regs;
 	reg_cnt = rx ? ARRAY_SIZE(rx_regs) : ARRAY_SIZE(tx_regs);
 
-	off = idx / 32;
-	mask = BIT(idx % 32);
-
 	for (i = 0; i < reg_cnt; i++) {
-		err = read_poll_timeout_atomic(fbnic_rd32, val, val & mask,
+		unsigned int bit = idx * regs[i].bits_per_q;
+
+		off = bit / 32;
+		mask = GENMASK(regs[i].bits_per_q - 1, 0) << (bit % 32);
+
+		err = read_poll_timeout_atomic(fbnic_rd32, val,
+					       (val & mask) == mask,
 					       2, 500000, false,
-					       fbd, regs[i] + off);
+					       fbd, regs[i].reg + off);
 		if (err) {
 			netdev_err(fbd->netdev,
 				   "wait for queue %s%d idle failed 0x%04x(%d): %08x (mask: %08x)\n",
-				   rx ? "Rx" : "Tx", idx, regs[i] + off, i,
+				   rx ? "Rx" : "Tx", idx, regs[i].reg + off, i,
 				   val, mask);
 			return err;
 		}
-- 
2.52.1

