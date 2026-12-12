Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079295;
	b=EvLPiRv7A2RDrVJHGIK5wQ8NIUqPpIEh4cezV/v6UTTuOsbBCWw7+dIxgMNw0y0Tws3R
	 vJTcGTw62EVlchgfJRhGKHMSk49ncdLWis83/iJzv3KdEg213T2RZ3Ajh0lM2grl2zRVh
	 U4whOlCXOChQ6pEqJLX54w4BSReT8ynrMLisPFoRSyppN/Y5FcJmw6Llso2pEbLLcRKWl
	 2+4DLXfZ+GMBIyr7DwzhYIcbODh1sTCPYoEtHT4CxiZdfCkTJNidC5bw5+GUjwdQNPIdR
	 npok6guQGs4K/gUEl0ZfRIKiuh2oi4adrvHXMO7Tgz2tR1FCmTN2Mmg4xwBZOrBXUrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=gOgz9KN+eAYgfyaKbBcg2aQFnTKAlHslXk0qMS/HOzI=;
	b=uaIcuAC4pkDQuse2HQSr4Xq4j2QQa3F0BOKqz3t3KVE8VuZU5mxtY2yPom3YaHk8lomP
	 EyPCogcxPFH72Xi9T+pEsBEy9+Xd2k3awso9mQtqbrW3fMHk44RUXAaJGrQ7CouQnOKr3
	 YA4whTwx6XzHyg1MUCOuOQGkSluY4NQjWJlTwmTu3BPqwMa0/oJ71NmVI6iA6Ao84ys18
	 N+2lqxpup9YKmRVY1EXjMxlw5F6y8ft4fGTXvTDVbjhesoKFVMIXlUqFX3kKQ/cY7dlty
	 ALjuzZaOOVFPmdpevc+6rTA3RomYcK3rB8HNVvUOTIkSJN9K97FQOiGsKlV4SIWAlXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwIDLXYQ;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72A6606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 12:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E72A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwIDLXYQ
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1148377a91.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 04:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079294; x=1797684094; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gOgz9KN+eAYgfyaKbBcg2aQFnTKAlHslXk0qMS/HOzI=;
        b=TwIDLXYQg7Ijxb/eRFLzzLh+wbqmbi9HaaWJHhVmpevPyecr7esy0/ieavH+7bQCgl
         YQ6plBPjaysevTmjTf3qBT+v5JpeL8lmnGY3JH6RRaQHYFk7te3upDawWd/x19EKCzo9
         goWmGz3JB0WRwXjKOf4Z43+rfkRN9P00rsaOpvTWwuEL1JXyuOCy0kQ+leRAuYWuPPbj
         2gNpHUnVL1cPAeUy+Ab+hMF+S0yrS+7P3/gNMHDc0/6jThYavc0Ud+xt9FlBx6JxNm+B
         QQyM4x4shqCuRy0/SdZB1E4V6KuBarJt2Ft1svkQOwdXVv+NDipr26rlfBgaipH4wFgf
         7wSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079294; x=1797684094;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gOgz9KN+eAYgfyaKbBcg2aQFnTKAlHslXk0qMS/HOzI=;
        b=OGqkEh0lKqDs21MeyhWw+l3E6gdXE4yH3ed8B99kEu0JiSDdah/L/sqI2SHg+NQdBl
         t/2UZ96JgNCajaRVZvNnKydyiLaH0xYfjTncwtm/okymn8+OtbcO9xw+aylQZjSQ4KO/
         +QEm/68lwduqga+V0dgdVwqePGEcTiwD6VqRJ8c8IPwGWfuFFEEJ8QkrQeA4IoGe8cKE
         neuLZKifB2LtNJbjX+eRQ5OuD4x3FOG0ikgU2UPLHUNVaALVD6AS7LTn0tKXFrTQMjGp
         vnr26JHeJoCZscVugE47r3laHssPSoMZPZ9pwMF7Aj30iwXbih5/QqIfmscJ4QAO+CSB
         7H0w==
X-Forwarded-Encrypted: i=1; AL+hErHEBYPXZu+/nuHcQINiB7VvXOguN2X7Z7Hha2JJ52DeHSwZEYMizXZRtkNUeKfm7r0uplYii3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBXjcxn5Wdoa2kNtyG/5oE5IgdAxLXuXqqhFJ3E3FhSdf+tNvy
	zZAqOUUX16fEtACceKpk1IGyaEjvx8RxsGDwwkiYjx7XXvg30EDF4BQN
X-Gm-Gg: AZFdTZcVQcrbmOeXhEnJfR+QrO+GathEcgnv8nyLJr3QJ3MPmJ2OW60lqnRnM90KSw1
	/vcKpMj99ecPs328EYDdySlWhoi6SUyirBzFiY+rKLrRjFMszIZOOqnxW7R9ZpfCvxjaYjMd9rA
	G4z0HybLQxJeiezTznbEJ44Fq+UHk7aMNHkivF3I2K2sC+LjzQTQ3Vg8cxp8/64rduDc6ra+iKQ
	jX2DYm82fChUR2im9p97pmJnfegWXCT5kfUCePa959KV6rH+fmR4e9xySpdsazEFRwv7ag2m+bf
	v+eLV7onTWCXhY+WmnCm8cp3BriAXtf/DVh1si5SeN43y/I6z5WGiNRxOI3FB9n1SsaMExH14Vw
	3HIHcWugSCOT+b7W1u9CvYsnQ1aUE67axh/7gC5XyavMdaAODpeN6ZX9kN6BdE8ZkPur9SaHOFg
	m8P2+scolijVOfhGcejhyd0pjZknAjwSbGljMmXqu1GhAJAX5hRH9CN4pZGmIp+EuCsXi6bsXq2
	QneqnyXX+ZfGerQqf8Tw8ocC5NqoonYseMlbg8tNDMktOP+tKFupqGvVR722PZu2Z944Yy7AHJ2
	C4xDGLMYeDY4YK15ASwvQU5mzrmbnvq1gHK3caL/
X-Received: by 2002:a17:90b:2f4e:b0:3b8:b73b:7334 with SMTP id 98e67ed59e1d1-3b8ea02f40amr499836a91.62.1797079294255;
        Sat, 12 Dec 2026 04:41:34 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b328fsm2454235ad.32.2026.12.12.04.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:41:33 -0800 (PST)
Subject: [PATCH net] net: mscc: ocelot: hide IP multicast entries from FDB
 dump
From: Alex Guo <alexguo1023@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>, UNGLinuxDriver@microchip.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:41:27 +0000
Message-ID: <179707928761.2594662.8419723664523340250@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

ocelot_fdb_dump() walks the whole MAC table and reports every valid
entry whose DEST_IDX matches the port. The MAC table is shared with the
MDB: ocelot_port_mdb_add() installs IPv4 and IPv6 multicast groups as
ENTRYTYPE_MACv4/MACv6 entries with the destination port mask encoded in
the upper bytes of the address and a dummy DEST_IDX of 0.

As a result, "bridge fdb show dev <port 0>" lists every IP multicast
group added with "bridge mdb add" (or by IGMP/MLD snooping) as an FDB
entry, with a mangled address whose first bytes are the port mask. This
affects both felix_fdb_dump() and the ocelot switchdev ndo_fdb_dump.

In addition, ocelot_mact_read() never fills in entry->type, so the
is_static flag computed from it in ocelot_fdb_dump() is based on
uninitialized stack memory.

Read the entry type from ANA_TABLES_MACACCESS and skip IPv4/IPv6
multicast entries, similar to commit d42bce414d1c ("net: dsa: b53: skip
multicast entries for fdb_dump()").

Fixes: a556c76adc05 ("net: mscc: Add initial Ocelot switch support")
Fixes: 531ee1a6a325 ("net: mscc: ocelot: break out fdb operations into abstract implementations")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    - "bridge fdb show" -> dsa_user_fdb_dump() net/dsa/user.c:560
      -> felix_fdb_dump() drivers/net/dsa/ocelot/felix.c:864
      (or ndo_fdb_dump ocelot_port_fdb_dump() drivers/net/ethernet/mscc/ocelot_net.c:854)
      -> ocelot_fdb_dump() drivers/net/ethernet/mscc/ocelot.c:1607
      -> ocelot_mact_read() :1523, only filters VALID and DEST_IDX == port
      -> cb(entry.mac, entry.vid, is_static, data) :1641
    - "bridge mdb add dev swpN port swpN grp 239.1.1.1" (or IGMP/MLD snooping)
      -> ocelot_port_mdb_add() :2130 -> ocelot_classify_mdb() returns
      ENTRYTYPE_MACv4/MACv6 :2035-2041 -> ocelot_mdb_get_pgid() returns the
      dummy PGID index 0 :2081-2083 -> ocelot_encode_ports_to_mdb() puts the
      port mask into addr[0.2]/addr[0.1] :2113-2126 ->
      ocelot_mact_learn(ocelot, 0, .) :2180. So DEST_IDX == 0 and the entry
      passes the dst == port filter when port 0 is dumped.
    - Port 0 is a user port on felix, seville and VSC7514, so a normal MDB
      configuration shows up in the FDB dump; is_static is read from
      entry.type, which ocelot_mact_read() never sets (:1633).
    
    Similar fixes:
    - d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()"):
      same bug, shared ARL table walk reports MDB entries as FDB entries.
    - 02c652f54650 ("net: dsa: sja1105: hide all multicast addresses from "bridge fdb show""):
      same bug in another DSA driver (seed fix).
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/mscc/ocelot.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/mscc/ocelot.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
index 9dfddad1aaea..90d57eb6e419 100644
--- a/drivers/net/ethernet/mscc/ocelot.c
+++ b/drivers/net/ethernet/mscc/ocelot.c
@@ -1543,6 +1543,15 @@ static int ocelot_mact_read(struct ocelot *ocelot, int port, int row, int col,
 	if (!(val & ANA_TABLES_MACACCESS_VALID))
 		return -EINVAL;
 
+	entry->type = ANA_TABLES_MACACCESS_ENTRYTYPE_X(val);
+
+	/* IPv4 and IPv6 multicast entries encode the destination ports in
+	 * the MAC address and use a dummy DEST_IDX of 0. They belong to the
+	 * MDB, do not report them as FDB entries.
+	 */
+	if (entry->type == ENTRYTYPE_MACv4 || entry->type == ENTRYTYPE_MACv6)
+		return -EINVAL;
+
 	/* If the entry read has another port configured as its destination,
 	 * do not report it.
 	 */
-- 
2.43.0

