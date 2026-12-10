Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863355;
	b=tE8WfVGYHZTJ58sbDFAEOKlluRZ/0doOZlyd/A4Lu6pyQWw8S/0YtDO5HtTc5eVhgvpg
	 Yo4eBvWgOJqZwQDEkLN0NbGWr10SigMWHXd3z7iQKbS56b3borohVIT6xMXqE51M7AQbI
	 /JN5i0LR5yi0aOxB7NUxQWUMAVveOVW7Si3xc8J/+5nn4iS/Vy/DALS8BVViM9qG7oMFL
	 YtRu8tDtBukU68pr4GpCKL/VbEmysUdCaQaWIG+Q2CJ7jsEc51G7bkkBR9PP7fbPTK/k6
	 4PouaEwTh6OkpwxWfhCwNcysZXlEp3jVOJ9lxWs0BQjjQVkXo53nXliU77ORT7ux2GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2BxkLMTv/XjyWMekQ1slX2M7flcFF7EVQWNA54Rtm94=;
	b=A7QBz/62FDwu2xffx4y8TCqS/QqnEXAUMe1CeLs14vHMiDT9a5m/usfhY+0ajk8sxGVb
	 7vGD0zh7gIYbi6EJ23u/MMoZvxacI8dEqxb8RAU8dTH8gNnsuR6DAg8h4cS8x7eltOoCk
	 Ynd9I/bwS+Ee5Yl3H97bOLW/9JA6ElBo7x7wxK26MYJcNFI9HjFMrYAe3jUekfl0Nmc1K
	 F82idZROjZR5PdNcPfG1CFV8Wl7cqtO0bHj8abAIJbdhWLw0mCNo558VwPWql83igqghE
	 /gsP4/mHeOOdaIXr6WSrDLJ3XWd0qZZ9XuTJdGVb0C4ZKJQuaa8RPrUW3HlmnsZpSGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRU6PD47;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697DE606A33B
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 697DE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRU6PD47
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3277915eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796863354; x=1797468154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2BxkLMTv/XjyWMekQ1slX2M7flcFF7EVQWNA54Rtm94=;
        b=ZRU6PD47TAaOhbY+9XEyQaZeQzgcSusxc+MamxSk37Ev7JOfB39oprNglQ6ZGVn9p5
         +9IkA4mTT9WzQ2n5xyllEVLIhoVTMF6oiJbbGZ0EaNY1SOx9j0f60buJN32RX/CxkOja
         ceqmKG5lJQ1BDGDBV4UOKh1JdnOoJ30AEOrxXUwCFjJNpp6FSFKtz9GAaZJNnUhfqKxm
         WKPPykfqNI++r25N+U8cKuMIyOLTLmQhhUps+aqcGo5vCDj4xSA04SsW8R0vN7i0IogE
         T0cxFInL38bufqI9C8ldt4LOy/G8Yq4UJth8H1XOPHCmgEgjSB2+rYITf5sTT4W6UHnB
         9Piw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863354; x=1797468154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2BxkLMTv/XjyWMekQ1slX2M7flcFF7EVQWNA54Rtm94=;
        b=qjH9tw0bYD+O0G47z43/QnlgK65mMEAFL+ZZ/TBk8qenkiiKFi/nM0FiORZ3GevR4Q
         L4yN+fnwa/FB9tK/xF47GaEhOZbMlL7vsg+3DaSrwgQ0+kXde8uBn1b/NQoQY75d692E
         MUXpe7t1nh6nCP6G8XxLiu6HNoBrE4/1gy4CyO5CwZPZpNGqgXadeAPBU/vqqHyzifvx
         Lje80vx43KzkR7fnN2TBkEoI/wWJMX54jHjOrON00+7Lbvavm06DyhCwZdbLRDAwzjkK
         s6xcD6lA2inZWwNXXh4sBfOTzdpmv/nqzJ+YGXL00+Ko41xx9pcwBkQ7U7pAZ8a7mmFj
         2/ow==
X-Gm-Message-State: AB4q+uG+l1zICWWhc4ev54VA+BZC2sj/ItYUEXqH4N5WGX5QpJj/VgVi
	pzQHmOwv6mF5w0115VaQu8YKJLnALzeYP6fLgWQnUeQMhOivM/2y+kKCMqb0ug==
X-Gm-Gg: AZFdTZeJhWvcabD38X02vLEcsWR0Oa9bzg0AUE0mk9nkPyEknhJ9m5RweH3Uhenkuk7
	MprQOYrDhkOHQeoKENcRPrmBGnDwrTobU4HydI5FTE8FDH19/1tcdoQEiELmZ0g+P3mcrdh9aqD
	gZFIgk/Pv2aHEwOznyWcxEk4JEIG7oVKAcBQtKTuwoSxWD0Lq7k61G/IDbR8UrEKcitbUB04Q1m
	O0j5hCLAQFAZ/+PY2BsZI6mS37dSVRDczgtJ0s+UHFhOltMX/G8XX2uTij8wUlVCGoqLhkGQrxV
	/wT74sLSbcxFaCoM3eW1cg58p9ACje2cLeuBY2cxpd3Y59sfkglw2GeFF58mavVBxsL9I18+Oot
	Slrl1BPg3C6xfWcQf7WclOn/OEtjK8M+1j/TWdMHRr4uTibIeaboNr69v2fXBwXz//nrgO7zgRV
	DMU4AD3zuCVpkm053CsettiLIcT6l/3vD/ChD8JWp97sJNpz6DXSTBIBUYrkmCg/J1KUC05Ac31
	oXcDXlog03sXVZL9hNML9MI9G0oI7PyhoUyQ0K68Z9ALc8s17burh69TyWNRfFp2RG/cRwTsipn
	/StlQSxZMmZv0eXjK1AGJqajfxN62k+1DNkMUHe4/Y/c4bSCqPVM6tU+MlovVxFcXk5UFtemg6q
	ubGSSTXQ/WR/6BoNc3MBFNH13RqBRQbfidx0J8nT+vaCftQ==
X-Received: by 2002:a05:693c:69dc:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-389bc548511mr4351613eec.12.1796863354279;
        Wed, 09 Dec 2026 16:42:34 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:938c:785e:de19:4304])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2683fsm13741808eec.9.2026.12.09.16.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:42:33 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	bridge@lists.linux.dev
Subject: [PATCH iproute2-next v3 2/2] bridge: fdb: do not truncate the brport ifindex on flush
Date: Wed,  9 Dec 2026 16:42:30 -0800
Message-ID: <20261210004230.600248-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210004230.600248-1-dave.seddon.ca@gmail.com>
References: <20261210004230.600248-1-dave.seddon.ca@gmail.com>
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
it whenever brport is given.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
v3: the check for a value above INT_MAX is now in patch 1.
v2: keep the declarations in reverse xmas tree order (Nikolay).

Tested in a new netns per row, with one static entry on each of pa and
pb, then "bridge fdb flush dev br0 brport pa static". Entries left:

  ifindex of pa   before          after
  32767           pb              pb
  32768           none            pb
  65536           pa pb (error)   pb
  65636           pa              pb
  2147483647      none            pb

 bridge/fdb.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/bridge/fdb.c b/bridge/fdb.c
index 05f093b5..b6019c5d 100644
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

