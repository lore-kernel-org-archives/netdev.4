Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078935;
	b=3y+Z7VxR3Nv4Gizih0Jg/Kwx0ubwJSmyQs5wbrBgPjgJEAcC1ZEJM+BRQg11NG3zcfvE
	 aUn21GJ/TDAayENAgv9qSnguQCYlJLKXTgmvoNCVt1Vf22mmWKqh2UsudVpZTnDz6FYqK
	 Au6FxlvOhw/wtTXY0xuDdrt/ov7wZoY2PSoZnTIFw4zqUwh19STwDv+ylxBBPDlSy1rQJ
	 WEYfXZ/jA+DhvfoU/Qv5HtBuF8gsyXg112Gwr7+4jfluU1r9Klb7WWf3u23tJwCn63c/0
	 oYUZ/wWZEYd5R9P0tGFnWPA2+Dlf/faeaEz42waMg1QOS4Qpmm/tED5gthKTFFhkExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=j1HWdfFXDKcrXmCXveMOvO1TBiWBmYU90+Ij7QueLWg=;
	b=DcUuyl2TQl86DaCqB6i8yI9NzCd4M+sBkXfjg6mggyBNOQudkmNHH+8bw7LbtA/i301u
	 t9+SHm5JLHVsUAMTmKBk1+1LyzNG8Xpe3AlCXcmF9MqNQkSQTG1NEYb7YvgIS+ly845Xt
	 aDeNWJ4i7Ugs5nuPEZzGjwT9eRdunkltcmiWQPHuBmZl5yVtLO3bkjDaJmnTUTVsgP43E
	 ypUZL8BiEtXtEbag4atYdCWrd0tBubknjq7jv20Nmw+ZeeSbJOhRWL/pp/b4jYlTqIex7
	 1Pqm2y/pzq+EZJcxfFHL7x5qoeJ14kt+RFZoGfLQ/WbAK8YCbgdK+PjLsfO84S4jw/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyaLigCz;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17161606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 12:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17161606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iyaLigCz
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso941974a91.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 04:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078934; x=1797683734; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1HWdfFXDKcrXmCXveMOvO1TBiWBmYU90+Ij7QueLWg=;
        b=iyaLigCzaO1yWcMRkVUfHwgSnOaGr3PiQGS9Pj/5R4ifl3bAZIKyEr/aEALd+GH1wV
         p+uR7ika7Zii9PC7i69Xbw61V7eaMNO/VSQQrYD2FOhLA8eWpT+/mNCCU+pvanAuRUXw
         rA+VASHDVDJBYFkP/jWvhGZi4EYtggAIfJnb5Cz7m5lplFW4JNvyOYOA5zY/tusl5BJs
         yjxv+nnllLhDjX9KurJ8sQGZ2BIT3uZYVK6Q87LadlpLej4yUVIwekuu+JXXzKVv9rjK
         LiVsQAQ3X1uuwG3f3twI5jMlok3k+lcvi+7gnR6QDh5GPvAiM+95gA4eMUbz/4Qrs2Pz
         6vMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078934; x=1797683734;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j1HWdfFXDKcrXmCXveMOvO1TBiWBmYU90+Ij7QueLWg=;
        b=IKgDc88nvrapvi0sSAvjF6Rrj1iV9okRgLoo7L5L+T8Lz+i79GboQyTWJ8ET7Z/wxH
         kXG0Xk2HOgwx4UymJXq2UffvIcH5DPMS9jqYv8qXdMd1/KCPt7VzjwFzt540wBzlbFG0
         Uo5mNoPh75sxxU1msemDJrV6EUAcQ2AeTKNF/3CyPcy+bWnm5BDGseoCcTUArNOjx7oF
         2FOcTDJKohldjb3iBTC0lUC2V8pbZdTTH2qQbo4L+1ixSnlm8Hw3fdEaAxJTvFnkLXY2
         nPIBvR0ySmOboPe6k9vhKjmNN6YdZ48HBUuVgGS4VEnNa54QE2L0CWgB8rZPaIrUX0de
         z8JA==
X-Forwarded-Encrypted: i=1; AL+hErH4AGvu+T6bzk2axSnd+5P/2lKs7gS3qpbrdkh/KDgbarQRNarCZvb5AFPmlu9ON0eKcNBvqN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKynmporC4Cfs8+Ev7nvqrO94HLbUPz7LFyKGC9BXdqgs/Zkt+
	UZ+G9Jj9xLg5ZlIuxBxfEh8epDhdG5J0+6pvwF3k1dBzcKMbdhWcLH8b
X-Gm-Gg: AZFdTZfwNS7a8tVc6mnDz8utplMD3O+iacsqog08WcQIi/909xd5mgWyo+l7w/e1HCW
	QsR+tsSjJDCy+Mw3DDrLsXcB7OTD2xW32DRv0bagsBSw9g1Q0F5azkrOmrDdGnHsFEBm+cs2GO2
	K8Jn5hjpUkWsooIIFWOp7Di++qHc1ywQMj3tsDCQyU2SP/+29D7XuUHCq2qvb0Y2ZOWG065wQOi
	wPpB0SXnQqoabELB9A6S9Wy9IaKEZghckqt4GrgZ8sfjk5VyBzR23f8a3ZkdKAi0eOOJS3RP9CD
	Tn9Dsn1NqGYzC+LnYjwcLpLPmvBHNqo529NLhTnuBqwBF23GQvz/Iv1BwmRB76rEFFQdxTIFCkD
	Q0Qu67vrLFFpACYXbc2rcUjiHV+lrdu7xzjC3h5OtF3kV73BxFdEekngf9+CqBnh7NSCL5iSiCA
	ohh7ZoQaLi83CmZGMQsenDjHR9/pfRN/R7x12hU1AtwH/6fdRm4PowE1XKTCCk6V9VJTjOg/gcX
	BeqoBd2Z306R1TFvYG/1nNwnBeuNzjPFgkHwQo3NwoDMwJhxz24/LX2QkWdALlZFQrFlGhidg3g
	Zu//q6hbbPseHaRVWbYPf/vMUjFCuamhLU7IeVTSfkmi5+fbWMXZQbin2yyqwbc=
X-Received: by 2002:a17:90b:37c3:b0:3ac:b2e6:3181 with SMTP id 98e67ed59e1d1-3b8ea02ca6emr548445a91.37.1797078934397;
        Sat, 12 Dec 2026 04:35:34 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc43a4b3sm4716242a91.4.2026.12.12.04.35.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:35:34 -0800 (PST)
Subject: [PATCH net] net: dsa: netc: Hide multicast entries from FDB dump
From: Alex Guo <alexguo1023@gmail.com>
To: Wei Fang <wei.fang@nxp.com>, Clark Wang <xiaoning.wang@nxp.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:35:28 +0000
Message-ID: <179707892888.2591688.1855358136182186576@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

The NETC switch keeps FDB and MDB entries in the same hardware FDB
table: netc_port_mdb_add() simply calls netc_port_fdb_add().
netc_port_fdb_dump() walks the table for the port and reports every
entry it finds to the DSA dump callback, so groups added with "bridge
mdb add" (or by snooping) show up in "bridge fdb show" as static FDB
entries of the port.

Skip multicast addresses in the dump, as done for sja1105 and in commit
d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").
The skipped entries still count against the loop limit.

Fixes: 46d6407692c8 ("net: dsa: netc: add FDB, STP, MTU, port setup and host flooding support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    - "bridge fdb show" -> dsa_user_fdb_dump() net/dsa/user.c:560 ->
      .port_fdb_dump (drivers/net/dsa/netc/netc_main.c:2412) ->
      netc_port_fdb_dump() :1642 -> ntmp_fdbt_search_port_entry() :1665 ->
      cb() :1676 for every hit, with no address class check.
    - "bridge mdb add" -> .port_mdb_add netc_port_mdb_add() :1693-1697 ->
      netc_port_fdb_add() -> netc_port_set_fdb_entry() stores the group in the
      same table with port bitmap BIT(port) (:644, :693-694).
    - The search matches the port bitmap (drivers/net/ethernet/freescale/enetc/
      ntmp.c:790-792), so a group with this port as member is returned and
      reported. Normal user (CAP_NET_ADMIN) action, wrong output.
    - The check is written as "if (!multicast) { cb(); }" instead of
      "continue" so the loop guard counter (++cnt) still runs for every entry.
    
    Similar fixes:
    - 02c652f54650 net: dsa: sja1105: hide all multicast addresses from "bridge
      fdb show" - the seed; same shared FDB/MDB table, same fix.
    - d42bce414d1c net: dsa: b53: skip multicast entries for fdb_dump() - same
      fix with is_multicast_ether_addr() before the callback.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/dsa/netc/netc_main.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 1225ff8153d4..6097a6ec2193 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -1673,9 +1673,14 @@ static int netc_port_fdb_dump(struct dsa_switch *ds, int port,
 		if (vid >= NETC_VLAN_UNAWARE_PVID(ds->max_num_bridges))
 			vid = 0;
 
-		err = cb(keye->mac_addr, vid, is_static, data);
-		if (err)
-			break;
+		/* The FDB table is shared by FDB and MDB entries, but
+		 * "bridge fdb show" only wants to see unicast addresses.
+		 */
+		if (!is_multicast_ether_addr(keye->mac_addr)) {
+			err = cb(keye->mac_addr, vid, is_static, data);
+			if (err)
+				break;
+		}
 
 		/* To prevent hardware malfunctions from causing an
 		 * infinite loop.
-- 
2.43.0

