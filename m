Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477229;
	b=Lgz86DXgbixe8O8KDy/rYbD3OfwLiWw0n8Dv/cFeTAkN6OeCPc2asdLJgKUY1mM6xTqm
	 n1aKwvlApfGZkckQlbOiH+TF5JoO5Fk/lDClIfy12B2XwgrndRuFRA8aPbIufablZgIFM
	 9LXbcm1thO1atVA0BF4wlKRmKLbsZ72KfAPMcbyb5VWYM17vTUQ7HCovzsO+bZKTNyass
	 bB1h7N9NEhvh7m18h68JC9A8V+2bYTmu6Ibg1xnJoiu9hTarWFwTIIZ9wPhLmNM/mHjk2
	 5JuxzLUTwK6/G1G9m4N/5X5neZ2QzrfV6nSD2qxbOFwkYiUbMAdtR1jEQDmDDfX1o1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=n4sahP/WsXVw9s6ZrqGv8IYxYyTURijoJACxcJDdRzs=;
	b=qrEVkfdRJEWKRCDKbnEjeAWBt5kNVIqKcsZ1cKFlXjAJgspY9UDskkcWeKZBCEls5IGw
	 Elc61YQpy588YUMzBOs7BI8lvUUqHB9fw91n4DJOk2o06bcXoemOqsr4ybr3F7lI5P+9b
	 m9BiUnRLmU5mhE6FCMq2p5MHZj0GTgXfsC7/14dmIpp5+JbyyFjMrYH0znlU2IdM5Ivg3
	 jGcxm3x13ZJZPDBR3KhJlaYYOqfdhxOhU7wP2HSXb78XcBXK1tm9joNWThcdbilGrqePQ
	 0dnp5nhuS4+pKRGhscOwko6zqsc9L/mN03S0DIEYUlt9DsSyV1Ua8pGDdgi48HLjp1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INsnhbni;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F0E606A683
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F0E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INsnhbni
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so104868a91.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477228; x=1798082028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n4sahP/WsXVw9s6ZrqGv8IYxYyTURijoJACxcJDdRzs=;
        b=INsnhbniHMCIrs4psfr7ETPb/r9G59enoB4MoxO35ZOC0HVsZ5VdeQPU33z7NdAMt+
         k9La76VNnN8GqiwigCkRL+3FKmbYH4EzotaOIaSCpcuboKgLo8g/yndVMCBhX72mHsi6
         PmfCLHl7uxRqgNOVOHtwvEp+AMd5R9tV0nL6x7Je3cL1xX+J5e/eUbZ5PiZzlWWz6AS3
         R9aEdU2xyATBMBbme8HBQ8y1Eo36ni3205zju8LG3P40QOEHCn13M6pXirdeF5i5Et5c
         SgxTIhlbPm9MxNWyhRiYjmbes+rZzWWFw2UVWCIPe7H5KUUKhsVBdCaX/dJ2jCrfEYp7
         yQoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477228; x=1798082028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n4sahP/WsXVw9s6ZrqGv8IYxYyTURijoJACxcJDdRzs=;
        b=F3TAd4PV7/oepdlFTqd2ju007VXLvR12uXcB3yW48xzIam0bZRbbrQqv9j1W3uFGgF
         atLfFHtX0Tc5RLjQe7nR9IfRvSeFzO8kheS0W8Vfx0FDW/8zkov+Wpl1tTi+25G89JqN
         nHirlPCSI80aQmH4oWCUK3U9Nnvfsq85jYMQac2lmR1xU+61idxzQACY+HvwOfqINnkP
         iawbTYGjn+CafyVBzBwghRN+qGM9iGX4R5cq5h3UJ9IzOmfAXxYUe2C/wz7mnDL68Vbk
         /biYwEdKDjS8U2lB5rUqi7VxR59ljZVrrF94uKjo9ygEyMgp6RcVqEXXZUKAHs0OwN27
         zzQw==
X-Gm-Message-State: AB4q+uFkICDOTm5Nngxab1vpY23eJfLjzo+RLjll/KfyE2S17cjpgGqe
	MLMk4dYmsoqI4FvyqxkQyEEHDymDYr0baMcwUEQm5zyMSH/+HtjrrbsQJ8eVfi9rzw2wsw==
X-Gm-Gg: AZFdTZdxxMEIfBYGontKUJAoNe+y1Aa8WpkEmk4njC+dJTzbvPpn25tT8uBBamXKWqc
	GVBy5rtk/oLWNeJ8Fny1h1otBbksLjtFBoGQ2Dl9EPwUAji80zEwFZFvOLLTFzefE0To+dSMSv/
	nk2QTI3Btp7DaMK8AtnixgJT8F3VR5ZjkqrVmFN64x9da0Wh9u5JWa5vHC0gpecDlnhh3YhQp5Y
	D2VEQlmmFncBaRdin5XBJJ9e1z1ABMknvNR4eochh73dtWlyMVHvUa9VRHZHlYD32NK1PEwccBq
	zCtGVIDRNpDz+YDJvlXwfzzEGnINJ9XtJuWG9R2tsE9TtkD6pyDgJ/JGsIk+MhUN+XH4sW6MYZ0
	MK8zbZETxKKFyBjWWZeTfL08tJ8iNbQvhdo4aK9Iyp6SclYFiE4+o983RmwSKSWE5RJtSjeTXE7
	L9uUobLFaoeWWxh55Ktedoiusq0NqochKoOaLxdinHo6/Ua/GH/jfbRguOBlDcnCZd/Z5nFZtpe
	0tHHvimtglPlAeSIzMWzjAM3BZo2Bx8q/zUkQ6e6c3mqz4uhUoOObElyI+NORtMcC6a0XQokFNL
	casb3lce5dnUAtdSB/q0k31khhU7GmZqs2Gnwx+Bi47JThMajcU2X7Od92lSkLdMy/Je+nTCCwA
	dKoG3oZ/HjyHd73cvzQs9shPsLuRxZgHMSyPE8kZM7yCR2vPUXPnnAfkbfZSHIg==
X-Received: by 2002:a17:90b:3b8a:b0:3b3:be94:8ddc with SMTP id 98e67ed59e1d1-3b96fe5ea41mr351084a91.12.1797477228159;
        Wed, 16 Dec 2026 19:13:48 -0800 (PST)
Received: from localhost.localdomain ([128.14.112.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm15803245a91.9.2026.12.16.19.13.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:47 -0800 (PST)
From: a879650736@gmail.com
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	stable@vger.kernel.org,
	steffen.klassert@secunet.com,
	alice.kernel@fastmail.im,
	SiyunaSun <a879650736@gmail.com>
Subject: [PATCH net v3] udp: gso: preserve outer pseudo-header checksum for non-partial GSO segments
Date: Thu, 17 Dec 2026 11:13:39 +0800
Message-ID: <20261217031339.68080-1-a879650736@gmail.com>
X-Mailer: git-send-email 2.50.1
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

From: SiyunaSun <a879650736@gmail.com>

Cross-host TCP performance tests over Geneve showed low throughput.
In the test setup, a veth pair connected the gateway network namespace
to the host routing stack. The receiver dropped packets with UDP_CSUM.
Packet captures showed that their inner TCP checksums were valid and
their outer UDP checksums were incorrect. Tracing on the sender showed
that the outer checksum was already wrong when the second round of
software segmentation returned on the bond slave, before the driver
received the packet.

Software segmentation of a UDP tunnel packet with a frag_list can
return segments that are still GSO without setting SKB_GSO_PARTIAL. If
an inner segment uses CHECKSUM_PARTIAL, __skb_udp_tunnel_segment() sets
encapsulation and calls gso_make_checksum() for the outer UDP header.
This overwrites the pseudo-header sum that a second round of software
segmentation needs to adjust for the new segment length.

In the software checksum path, keep the pseudo-header sum when the
segment remains GSO without SKB_GSO_PARTIAL. Continue to initialize the
outer CHECKSUM_PARTIAL metadata when the device can offload the outer
checksum and the inner checksum does not require encapsulation. This
also covers remote checksum offload, which clears ip_summed after inner
segmentation.

On a veth/bond/Geneve setup, receiver-side verification found 1643 bad
outer UDP checksums in 1997 packets on the unpatched kernel. All 1997
passed on the updated kernel. A separate in-kernel test with a
controlled inner segmentation callback confirmed that a non-partial GSO
child with remote checksum offload retained the pseudo-header sum and
had csum_start and csum_offset set for outer UDP. An IPv4 VXLAN remote
checksum offload transfer also delivered 1 MiB intact.

On the d712527-based kernel used for testing, all 1995 packets checked
in a repeat Geneve run had valid outer checksums. The udpgso.sh,
udpgro_frglist.sh and udpgro_fwd.sh networking selftests passed on the
same kernel.

With GCC 16.2.1 on x86-64, W=1 C=1 allmodconfig and allyesconfig builds
completed successfully on both the d712527 parent and patched trees
using identical configs. The patch introduced no new diagnostics in
either configuration. In allmodconfig, five existing sparse diagnostics
moved with the changed lines. These builds and runtime tests were
completed before rebasing onto 035e85510185, and have not yet been rerun
on the updated net tree.

Codex assisted with analysis, patch drafting, and test execution.

Fixes: 07b26c9454a2 ("gso: Support partial splitting at the frag_list pointer")
Cc: stable@vger.kernel.org
Cc: steffen.klassert@secunet.com
Cc: alice.kernel@fastmail.im
Signed-off-by: SiyunaSun <a879650736@gmail.com>

---
Changes in v3:
- Preserve patch whitespace when sending through email.
---
 net/ipv4/udp_offload.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 8c77f6f95..9f6d4cffb 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -295,7 +295,9 @@ static struct sk_buff *__skb_udp_tunnel_segment(struct sk_buff *skb,
 				       (__force __wsum)htonl(len)));
 
 		if (skb->encapsulation || !offload_csum) {
-			uh->check = gso_make_checksum(skb, ~uh->check);
+			/* Keep the pseudo-header sum for the next segmentation. */
+			if (!skb_is_gso(skb) || gso_partial)
+				uh->check = gso_make_checksum(skb, ~uh->check);
 			if (uh->check == 0)
 				uh->check = CSUM_MANGLED_0;
 		} else {

base-commit: c4d02c5edb1218ccb97c886b0ba2034689c677dc
-- 
2.50.1 (Apple Git-155)

