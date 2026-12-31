Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731414;
	b=3chsocODDpuGxHEyr/RA6cQVV4Ol+DkgBFwmt5z/tLvgmp1BtJD3nLDnttaeuJ2Yemw5
	 dQJbLl9HlBSYu0zcQ264lAuIx2YvU7WtoX5VaMfZ30REWiOCs2sRHcuHA4rIiOn/VXeV6
	 2jFOcF0cME7Fr7zewcOm/mBnTtfgdgAVTemyACNOJeaasvb4XQxog7zeBVovItCAHnb/3
	 H7+ZD9iwVUKlmxZ5YJiyMB9+jv2zkq35sFnt7kz6MCoIgO6heuT6SQ2TeMZyr4GdIdHzW
	 n67DNAQHRKhOf/0ohJjBognz84tMgDb2o8asMKtrkENofIHa9Z5PLmQUEC15FgOB9Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iUi8k1sRaeCFstTzBP78BcKbSIXRpxOGRTaUnAAVkOw=;
	b=d5awIBPuBJ/jmSSN8Dzwu8QNLpx49Tt4nDDn3PBMhjIGVrta03loxIvdtkOHeLUYtuIv
	 JbvRWmj+O4292fdI6y/d7Tpuo7mpXTZo68T1DuCrfteWv5fIO/gZKwEuQ2pr5JSggCiU8
	 wo/yW/+rXWbZs/8KwN3pYwDYElbKxdyCscFHSdPRD4PTtCUEmqlWM2HbCLKKsBC8uxe03
	 qJrBKrkfqqgyQMMzzT4vU0R3eNwgaV60DZWFrL3beAd+bvV0jES8/2r5ai0l0UPJX57uT
	 e5Op/yYTbVva0RkKBDHgaI431Dxa9D4ztpZCphuLSK0JUKN5Nnjwe0nqnk5xXiZKnPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msp0xzMX;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97791606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 15:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97791606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msp0xzMX
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9248b332c86so79111856d6.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798731412; x=1799336212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iUi8k1sRaeCFstTzBP78BcKbSIXRpxOGRTaUnAAVkOw=;
        b=msp0xzMX8rSnGGQ70PqFnHRID0jtpNGhXX6SSX34zS5e1g6JDUHXUgeV7uJwEdqFTE
         7T2WJ+saGU0LO1JJGwT4guCy8V7aEQNeH1Xx+m8KxsLSCgSMG74jxNuXqcocabYydV7z
         HWHq9JkOXxgVpIFOJZ1P5TFHHB+OvBexMNoY/vlmfGMnr/F8d6xSVVrHmn17KqIbTbe5
         wv5RS/BR53Ip7QfLqiNpdUAWI3cqe9JxDJ8hL6ORV4mtww07FMspFuqYoM59CT4Ng4X2
         5yV2ViEfXu0rYc7QX/uU9jUxpd51KpgQ3Z4vtqizS8ObScsN4mvYXJj+96Dp6AsSG0LE
         aF5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798731412; x=1799336212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iUi8k1sRaeCFstTzBP78BcKbSIXRpxOGRTaUnAAVkOw=;
        b=Z0R3L3yv5r/6iQOTva5HYPQ8x5LyDHKof6adgTOIwjPkeuUxs8WxY3gkQPtAPKhXbV
         bNjrMb3q0rASrgMqtIpzf0TOIJj6UdNChvdFyzCMtkAT/tmhXIVvZrzfuSVF7tzIZ5+m
         pqDAKqMszMpvOX4DO0aaeS7Ibh+itPezheb3tRDuVBpSJ9VP+Ab+KmSVBdnF7znwRPY0
         Oof7cpb47ckIrd4HeK1FtlAXS//ITGfUxKUbmVUYjuNmNsQDcUVv1TWunQQ5XodaF+p9
         i0XRLL6KYCu01fcy3r8rL3aWJCDMVZBrQF0Vy1IegoynYWQohprCI0CBctCEEUkZeZxL
         wo9w==
X-Forwarded-Encrypted: i=1; AL+hErHt7K8q4osay8OejHx/zNPSBxnQCOZNFtj4Xw76QmhOeYHJyXhr50lpOdC1pUyXx8M2t/ZGyH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOfQNL7ay33dkFTJRkKeXTYNoUeGUAj524mX05o1ghyHXNyHa0
	jT42Wgji1EvhxfGH3oNgTds95wtvsb1GzVQBDcsmfa8iHFtBmHTaEvDq
X-Gm-Gg: AZFdTZczRwOLG4zedQqhvzv5TRnP0as2udAOa+IJtsCqGPq5xvVyuMKRZwAu/x12itF
	0TOGuTQdZEfjY9FuqRVc6PTgmQAgbtDUpixAQldgILxppaw3HwwR7Par7sSBB85LQjbpCk9q086
	2JRLx4cFjHlham3CSV18ebKx6QKeZn/VLpzUAVvQNjUwMQOjixFuDaGOJ6EcPyIL0hVmv5yEaJn
	pvUQzQ1sQaCGuNnKMvNurKvHXZDPYRU6GxXgL7CaDnjfm4dygHOEplSfxq74mT21pCRVe9vX0JL
	u+h8mauk/jX6cFsmm3bxdfWHjf4hXsNdZTRFdBlya0y/D4i8M6ZM223ugBtDBXxoIGoJlH0pGZf
	KvxjT2KuvUaTUap3vbA5ETqwfJplkyjeGcUMJAuHXg44woy4vJTbGfLpol6nsWKTeTB/lRAvYpC
	Fly+PLEW5Rec13ltleqNs/w6wmhpA0iZEYglmC7koMYko9oinFl5l/X7a5Ly2U0P/5gICUmQb90
	ogPj7myVnk2XgBTXVWiL4tDx9CXj19lCm6+9GQj0onkA9BxdfghYyll/BmWPBQUyjTU/A2FEuSl
	HT2bxz4DA0e+1lJ8LnwNnAqNXT57+CQMijY4J1B/4uI/MjQRfzR5OQ==
X-Received: by 2002:a05:6214:19cb:b0:924:954b:a0a8 with SMTP id 6a1803df08f44-9249fd058f8mr556094886d6.47.1798731412071;
        Thu, 31 Dec 2026 07:36:52 -0800 (PST)
Received: from mac.lan ([154.22.168.166])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm234758486d6.31.2026.12.31.07.36.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 07:36:51 -0800 (PST)
From: Isaac Gounton <igounton@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: keep only per cpu states in the input state cache
Date: Thu, 31 Dec 2026 10:36:27 -0500
Message-ID: <20261231153627.53601-1-igounton@gmail.com>
X-Mailer: git-send-email 2.56.0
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

xfrm_input_state_lookup() walks a per cpu list of cached states before
it looks into the hash table. The list was added for per cpu SAs, but
every state that receives a packet is put on it and stays there until
it is deleted. With many SAs in use, each received packet walks a list
of all the states that its cpu has seen.

A Wi-Fi calling gateway (ePDG) under a load test with 9000 simulated
phones, six SAs each, and 3000 calls lost 3.5% of the voice packets on
7.4.0-rc4, before they reached the stack. Two of 16 cpus were at 100%
in softirq, the others were not. On a 7.0 distribution kernel, which
fails the same way, perf shows about 90% of the time of these two in
xfrm_input_state_lookup(). The same load on 6.1 lost nothing.

To reproduce, add N transport mode SAs from 127.0.0.1 to 127.0.0.1 and
time a raw socket that sends one ESP packet to each SPI in turn. The
packets fail the ICV check, after the lookup. Time for each packet on
7.4.0-rc4, x86, median of 3 to 5 runs:

      SAs      before       after
        1     1465 ns     1469 ns
      100     1545 ns     1549 ns
     1000     4017 ns     2152 ns
    10000   173229 ns     1645 ns
    50000   912791 ns     1875 ns

Only cache states that are bound to a cpu. All others go straight to
the hash table, as they did before the cache was added, and no longer
take xfrm_state_lock when their packets move to another cpu. A host
with many per cpu SAs still walks a long list.

Found in a load test and confirmed with the test above, both on an
unmodified kernel. With this patch the load test loses nothing, in 18000
call records, and iperf3 over a single SA is
unchanged, at 4.2 to 4.4 Gbit/s. A single SA with pcpu-num set still
works. selftests/net/xfrm_policy.sh passes.

An AI assistant (Claude) analysed the problem, wrote the patch and this
text, and ran the tests.

Fixes: 81a331a0e72d ("xfrm: Add an inbound percpu state cache.")
Cc: stable@vger.kernel.org
Signed-off-by: Isaac Gounton <igounton@gmail.com>
---
 net/xfrm/xfrm_state.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index d7b00be32..7b271aebd 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -1274,7 +1274,11 @@ struct xfrm_state *xfrm_input_state_lookup(struct net *net, u32 mark,
 	xfrm_hash_ptrs_get(net, &state_ptrs);
 
 	x = __xfrm_state_lookup(&state_ptrs, mark, 0, false, daddr, spi, proto, family);
-	if (x) {
+	/*
+	 * The cache is a plain list: keep it to per cpu states. All others
+	 * are found faster in the hash table once there are many.
+	 */
+	if (x && x->pcpu_num != UINT_MAX) {
 		spin_lock(&net->xfrm.xfrm_state_lock);
 		if (x->km.state != XFRM_STATE_VALID) {
 			/*

base-commit: 40f7f119586979589eaa2d7943ada386cee8f16e
-- 
2.43.0

