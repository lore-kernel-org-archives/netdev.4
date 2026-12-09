Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840962;
	b=jSb6CI1FV1QvO0LBdjoeUvmwGcZROZWPy2yyYwIrbvG/iAlEMqokEf6np3lb3mWD6gE6
	 R40U4Oxjuvj/iTM4aRODFY1olXpc/o1hFHhZg0Pr9cUfuUOfAOk3RVVtFkSVNAmE08Ukh
	 hvgm+2mDRb2hRB8uSsjppqrfH9fIJBgQTT8fgjQpIVvLoDCS7aFj7Q1YVW6v7YhB7qtKo
	 phWJ4rM7xcafxSXdu6LwG/e0GpSCQ7TsHnnTw+MzXnKigTYeS3hq8nmlUByl/0JB9nUAI
	 0y96xd5jY8idafIBQ/XXsDuqac/HeuEVHLUW/l422zDzMLgzpBINTBLGf9tQU7sfmhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FKF5EJt6ezJdrNKlaRQ2FkxvPGidd5BRXlBtlUF186E=;
	b=qkSRy6gi8Sq1FwckAbYJu0mpHvtIahi45HAwFYNskKlAjdG+BGOjt0lJDSwCFbs6rlUd
	 umOoE/gXD7HGk2NGrZD8ijIJ6Mix3rDrFdNElEZI4yfIV4QhFSNW2FiPvgJZgqJEtsahN
	 QEaeNMx9yeUAVjrJufXNx3oZp5KSke698SSxp/D0EqoqYKbVkZfeJyIhSqFL3XnGEImSY
	 oEzcq/yL2vfJgGNOo2reCuanAOADEUDYvfQ5VaQc6Gm1UHnsuUI2h/DkbIUH68tTQragQ
	 lzwyjQi3RIyUahAS3qSzzuoehCUtmTPVBybxoh6Cm9QUe3l5sKbWfewI7p1NNEtEgyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btlaRyku;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CAD606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btlaRyku
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso1852615eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840962; x=1797445762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKF5EJt6ezJdrNKlaRQ2FkxvPGidd5BRXlBtlUF186E=;
        b=btlaRykuqqr1YhFyYA/0TGBt3QaTHHCfDdGXF/RAjEc6Ic24Qdsj8kyl5EDoyt/q87
         9pBsOnC6IQ24zsapR76nyp9yESF2Vjnyxs6epP5EPlV95++y3p8p2/cWMg1QRCko5rH7
         2p+IZgMeMownjBfpOIQuBL1yflwASfA2jwFKNHsNLjY3VeFWO8XZhDpNgCgf0PLFcy8N
         +ZqEITY0CMtn4zspLDfByAOym9kZ4n4QiKFzXGQyeQayIfJUZQif/KqkUPwdSGh12PCj
         vGOm1BwuPQLoy1bsJqXuPbpi8QyOSNDv8i7Rf4JG0Y11LqBnCaNbwV0nCd8SpV2mM9AG
         UYTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840962; x=1797445762;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKF5EJt6ezJdrNKlaRQ2FkxvPGidd5BRXlBtlUF186E=;
        b=bcibl+rKn1QyVdxPkpdzcPjbg5MYQAbu8jNA3PrVIJeA/RsTU0Io+p+Yet/T7pz7Bk
         e7ojCYyZD/ivJDSjf/BXF1Vm9jAVQtoo+hk4bJ5lM1bWNJGgejFRhn0PuGiDug/r9Uyj
         WbcMW40uvbO9ifvihZaiX4l6NQSWddZ/z0lptj/0A4Yijlhnhxaob90T65Mwm3SFJ5Zr
         uSwOE9IUa4RYPC/bnQgYOO+BPZZ+XabEluTWcjqv7yEfmy9Q23pz+1TGngRwj577e2zy
         WkIYHSEEFO6rvyLrIX/TaBDIOWLSM6JhsS+T9fiRXIysGuR4ivslozuEf6H6qV9IePlc
         GKcw==
X-Gm-Message-State: AB4q+uE1RYO60KPhcFSyVOTwFuOl90Q8WwbaVGs2cujBvsC0HnTzqSXU
	JtnA+QraRjJJk+f2N88oMUPmwtJ7guvmuMuRTTgqOMLpK3etFx6LhsxaVwiCkA==
X-Gm-Gg: AZFdTZccWBfspc0ej7K8GLL6G5pwqtjuqUY+nbVoYm+Ysk5J8qJOgHGqLDhvZXMUrbQ
	BFnZgT0Wfq63iSuSYROJa8F/AiUsbcOJ1zpmI+V++LYht6bVnrdycjp0Q1BO7Q+ZVm7B8sp2lwK
	Tle5JH7XeSe7Xmsn/zZexlD8idm6WTSgsr6P6LAueTIDdvdLUeO8xjqQqgXfxb0vvmd5Gbn5XXQ
	bJzNqHJ1IWShOn9fD0Co1VemD/FTnp+WysM0Ld2xG8o1TgRjGiQRWH2YdrAIAJQwbHzBbFKtrA7
	b6mjt4T8Xt3UcCXPqg9n6VmSHqns7Bva5KgnyV6y9S7Ig6qSByFBFvymUcSkyMrKqO6DK9zGVA5
	IP18TzOsLq/ww+iki5X70/nRC5HUuqO+AwXFfw2ntk/eC9gKrWUwG6bI8WEfZxOfqCL0gKGLkpK
	xKjfZggdYQOvTHwTyZBEGnC9a1sJd/gLd49PHQ72FBwLnJ90OBFToVS4emmIAGArCNzj5MB0j3L
	1ZJe8YfSkWSfQu0zV1uCduVTkB9KFkggAnOmU4t774Md9EeBOzc2uxsrcGx2Uf7iwXYJm3PsEVS
	Ffq/6b7Hv0lcNMdUFbfjCjf9pfRcpWiER/aBFYxBpJoTJp8+wLAysnW+a9AyZAmXKox5TrHnx7A
	reM9OfRFVzoBXMI2PW/q49ThHJooRr0ID3ltzmyf+Xzhhhw==
X-Received: by 2002:a05:7300:5610:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-389bc4075a5mr3170333eec.38.1796840961407;
        Wed, 09 Dec 2026 10:29:21 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm9480738eec.8.2026.12.09.10.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:29:20 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	bridge@lists.linux.dev
Subject: [PATCH iproute2-next v2] bridge: fdb: do not truncate the brport ifindex on flush
Date: Wed,  9 Dec 2026 10:29:19 -0800
Message-ID: <20261209182919.3045778-1-dave.seddon.ca@gmail.com>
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

bridge fdb flush keeps the brport ifindex in a short, so an ifindex
above 32767 is not sent correctly. The kernel hands out ifindexes in
increasing order, so a host that creates many interfaces gets there.
With pa at ifindex 32768

  # ip link add br0 type bridge
  # ip link add pa index 32768 master br0 type dummy
  # ip link add pb index 100 master br0 type dummy
  # bridge fdb add 02:00:00:00:00:0b dev pb master static
  # bridge fdb flush dev br0 brport pa static

leaves the port out of the request and flushes every port, including
pb; with 65636 it flushes pb instead of pa.

Keep the ifindex unsigned, as ll_name_to_index() returns it, and send
it whenever brport is given. Reject a value above INT_MAX, which only
an "ifN" name can produce.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
v2: keep the declarations in reverse xmas tree order. Thank you,
    Nikolay, for the review.

Tested in a new netns per row, with one static entry on each of pa and
pb, then "bridge fdb flush dev br0 brport pa static". Entries left:

  ifindex of pa   before          after
  32767           pb              pb
  32768           none            pb
  65536           pa pb (error)   pb
  65636           pa              pb
  2147483647      none            pb

"brport if4294967295" flushed every port before and is refused now.

 bridge/fdb.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/bridge/fdb.c b/bridge/fdb.c
index 05f093b5..ef8f1535 100644
--- a/bridge/fdb.c
+++ b/bridge/fdb.c
@@ -758,8 +758,8 @@ static int fdb_flush(int argc, char **argv)
 	};
 	unsigned short ndm_state_mask = 0;
 	unsigned short ndm_flags_mask = 0;
-	short vid = -1, brport_ifidx = -1;
 	char *d = NULL, *brport = NULL;
+	unsigned int brport_ifidx = 0;
 	unsigned short ndm_flags = 0;
 	unsigned short ndm_state = 0;
 	unsigned long src_vni = ~0;
@@ -767,6 +767,7 @@ static int fdb_flush(int argc, char **argv)
 	unsigned long port = 0;
 	inet_prefix dst;
 	int dst_ok = 0;
+	short vid = -1;
 	__u32 nhid = 0;
 	char *endptr;
 
@@ -894,7 +895,7 @@ static int fdb_flush(int argc, char **argv)
 
 	if (brport) {
 		brport_ifidx = ll_name_to_index(brport);
-		if (brport_ifidx == 0) {
+		if (brport_ifidx == 0 || brport_ifidx > INT_MAX) {
 			fprintf(stderr, "Cannot find bridge port device \"%s\"\n",
 				brport);
 			return -1;
@@ -912,7 +913,7 @@ static int fdb_flush(int argc, char **argv)
 
 	req.ndm.ndm_flags = ndm_flags;
 	req.ndm.ndm_state = ndm_state;
-	if (brport_ifidx > -1)
+	if (brport)
 		addattr32(&req.n, sizeof(req), NDA_IFINDEX, brport_ifidx);
 	if (vid > -1)
 		addattr16(&req.n, sizeof(req), NDA_VLAN, vid);
-- 
2.56.0

