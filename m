Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871275;
	b=b2T8plUuTlUgAnMpJOi+dyZjNp6pVhhMnt/or4fxx61aQp3rvJHRW/DNGX12yp9rTMRQ
	 /DP8ho87W/QHRexpZiOmb984Se538sdxS8F/UZtTbQx3XtZxPv2EKTOZf4Wf9RmvpF7kq
	 tvlvf09pxmKoWyuLWSQ1Nxz1agRYDChiax16gRmCMW3CUQLnzUAC4tBE32FEpbGZnsewX
	 Xclm1NAK7AFqOHWi2VPaGoHazVeeArHiNlBSOTnv2HZQh+9HdQ3lGKeGc+DJ6T22lzSiM
	 gEmkKq6OOQIBm/AVuiCZolSUEVatAQJMyjf7HNkQ12yo9n624HZFv1KDi3VBjDBgIYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZluFg5ueu24cpMCYTsg8W3e9/Visz6pGwj5zGUwXp5M=;
	b=5mWYh0eco1tE0zwjYe7ZOYKOLMC0vBhYXba79H8/ZfZjEX3jG2Gxlp0TwuEHevgQKc38
	 a+26NE91dwk9qHEitcPz6HbkO61rGOaufU0RgUDWiopfBRc9zrAabti6xFIRT+Y8lMrAG
	 2die4DUfyEryzkrj18temcHL//K4RRZvXUUnunIrQq53LnogMAOkHJbCrV9w0k09pvRlu
	 GeAS59+bOhk+hL0mmVtTIyMOvOO8m3qsYcZ5iBFbLzIX4JIxAFT5eAvY/d06yUe9FyynR
	 lAq0bj9724DCVbwctULeWSvgTHnAKSDOfZNWscURXopvp6U35e61JiE+8dgf9U9f9gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkWk0cMj;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406DF606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 06:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkWk0cMj
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so4154668a91.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 22:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798871273; x=1799476073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZluFg5ueu24cpMCYTsg8W3e9/Visz6pGwj5zGUwXp5M=;
        b=rkWk0cMjrTwMcUcQ5kKqPWvmriz9/l6drQoPuqAAMIMacQZc9M1wn/bOLfSc5Ppw35
         yAfR/4hRIUmjR6+VUu8h8WnTORV8UEmZZl9CsnUbPF36dmzUTB8pZ/QexaSYxbH9QKOL
         +VM3IgmDXuyO2zE47x/FBPsWxnAHbBOvcoECUrgZEsNiowGWlBdf5IZ//Yt3XX7GLiaK
         OB/2ICvQ4vQna4lETu4Vyzee5GVLZxEm+ObF8TvxnpZhHd64wozEeVhww4Z/kwypPuyQ
         rl0tVBs/ZMYF3kMDPo1b58LXPPPXWZskNhVcaIdeR63UCo4kXxPkLIzG2APEY2xyb0eE
         GMRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798871273; x=1799476073;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZluFg5ueu24cpMCYTsg8W3e9/Visz6pGwj5zGUwXp5M=;
        b=o0eiUDqzQf9CY1iHlQnk66zd5yGhuGCdeyegyIujGeHjWnBGuPr3lzITFhN0qaP7Jv
         SzzKBl5+zR2gcwnZP++JLWQOfQBuiAAFnAXW853pHdEvrECzoyLj1qfbTgzf7YIvuDKw
         ksAKoK0+4j7P+Bru2tbcw9GRqovwJYw/sjC95NJYbMyGO4vGtd0PhH83gwOUFW0YbacE
         QxDsUOOww7qlgrNvDlNMnSDR5SGl36S9hw/8uqEzDpUrbbYUuraR/21lX+8Z7QwsrmTR
         fBc+YWKn11UtZWvGV3NfjrZwmpLcz9jPTwSDr34UE4kwuro+uNv/+x5D3hlNU1TcOYxI
         Y4FA==
X-Forwarded-Encrypted: i=1; AL+hErHj2LVCEShBP+w7B0XWJZ5PDNzanTbmfMnTKTfdSY2fAq0Y6yBJ69sqADgqRpWYNM9D9R/t93s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNT+8pQ8rVRkDunESvdLaUlNHoA8cCLeH5/tfW460cqtRcKBhe
	i1RKXNKt2hPyBqOZ3W21JEKh+v8FYmCNYtjtB4Jlgw6fdGjjday42R4d
X-Gm-Gg: AZFdTZeQjXFhErE81t9z0eDvneTeolCsGGimMPaLblpI19D25FpZUlys0uAHTlvOxFn
	y3/pUoOEw6psPSWOr4RHgNtso+/secj9P5jld7blMuIJiBlNcF2MAthQRtbKQHcVd+1Dl0Uw3L0
	AmgnbPAMPBha3nmVyf1VcjOqBOKI8qjLlmopHqK6yPuU3ws43vt2dL2SN0rCCYrYwvLmr+UIMH3
	7UrN4++yt3+pZziV8NRwfs8m95inb1ofJPsCGzet7RhWp4zmpOWxdn77AUEiMnToYOKb9uv4VWc
	BFFBskDEcBE9tRPGHUFZZVI/jeriuCpZ2UNiBm5unirOXYorjt3UzdqTDxtP7N5+qqIOcenDwOK
	I9X6xOWWyxEonCUvMiEWwa27ur3gAfwI9ICj8b84Iyz/IUwfSuR0rcbruSiX9hjOVqpxJmtbG9n
	BV8uUHs9bt/PrOeOqAr2CbiG9E+yjBT1kGyBf82WGbiHOiuMwBVo6OaXc9BYwi3tTjzQfgZxW/7
	Sp5KVomm7Ab8BGk2Hmw1BFI30HgQo0nhg6d5NQ5wWtg0JLJFgBBduuiBw+TXn/VtiaLrW9x9DPC
	6YQsQtTPXxFl5mdb+s+3rvpxKmJuSQfNe+McF6adDCOZZylICToFZ+/z3Dl9KZK0sA3Zi41QC2v
	WXIWLOPUGHbY=
X-Received: by 2002:a17:90b:5548:b0:3bc:631d:27a8 with SMTP id 98e67ed59e1d1-3bc631d291amr15949816a91.29.1798871273446;
        Fri, 01 Jan 2027 22:27:53 -0800 (PST)
Received: from abs.sf.dndws.com ([50.47.235.37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm28947799a91.12.2027.01.01.22.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:27:52 -0800 (PST)
From: Tao Gong <gongtao0607@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH net] net: bridge: reschedule FDB GC work on STP topology change
Date: Sat,  2 Jan 2027 06:27:52 +0000
Message-ID: <20270102062752.62114-1-gongtao0607@gmail.com>
X-Mailer: git-send-email 2.98.0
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

When kernel STP enters topology change, hold_time() drops from
br->ageing_time (default 300s) to br->forward_delay, but br->gc_work
stays scheduled according to the old hold time. Stale FDB entries may
therefore not be purged during the topology change window, and become
valid again once it ends.

Since commit f7cdee8a79a1 ("bridge: move to workqueue gc") FDB lookups
do not check for expiry either, so traffic also keeps following the
stale entries during the window.

Schedule br->gc_work immediately when topology_change goes from 0 to 1.

Observed on real hardware: after an STP failover, a unidirectional flow
to a silent receiver stayed blackholed after STP converged. With this
change it recovers along with bidirectional flows.

The issue can be reproduced on an unmodified kernel. The last command
must not find the entry:

  ip link add br0 up type bridge stp_state 1 forward_delay 200 max_age 600
  ip link add p1 master br0 type veth peer name h1
  ip link add p2 master br0 type veth peer name h2
  ip link set h1 up; ip link set p1 up; sleep 15
  bridge fdb add 02:00:00:00:00:aa dev p1 master dynamic
  ip link set h2 up; ip link set p2 up; sleep 15
  bridge fdb show br br0 | grep 02:00:00:00:00:aa

Tested on net (UML) with the reproducer, which fails before and passes
after this change, and with the bridge_stp_mode.sh, bridge_vlan_dump.sh,
vlan_bridge_binding.sh and fdb_flush.sh selftests.

Fixes: 25442e06d20a ("bridge: fdb cleanup runs too often")
Fixes: f7cdee8a79a1 ("bridge: move to workqueue gc")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Tao Gong <gongtao0607@gmail.com>
---
 net/bridge/br_stp.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/bridge/br_stp.c b/net/bridge/br_stp.c
index c7e7e924f155..dfc661bb2881 100644
--- a/net/bridge/br_stp.c
+++ b/net/bridge/br_stp.c
@@ -696,7 +696,11 @@ void __br_set_topology_change(struct net_bridge *br, unsigned char val)
 			br->ageing_time = t;
 	}
 
-	br->topology_change = val;
+	if (br->topology_change != val) {
+		br->topology_change = val;
+		if (val)
+			mod_delayed_work(system_long_wq, &br->gc_work, 0);
+	}
 }
 
 void __br_set_forward_delay(struct net_bridge *br, unsigned long t)

base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
-- 
2.98.0

