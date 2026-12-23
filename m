Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008858;
	b=PLXSZ9rCsKfagxYQZs7V/QaAs67wTaNPufrmLkBt9/pBL2fmKFD2kMeT2I8wfaRCeZwJ
	 HmcR5/nevmyW71wkU8rJRy6Jhfb4Ruv/35kZV8kWX2UCeXURFaDTLEnzvTxlSg8+sXIS+
	 FqK4Mx1u6wnk+Sr6I7GaTdptt42qNUYmZ50KvVYLS8ZC6lnag6u9Zv+Fb8cA88hl9pZe3
	 sMmgE70Q24DhjKYgsX2AcMIvEtfkLIRfCz0ln+GWSY9ITi99UGLjYSPH1rUnzSfIUwIW7
	 bkke7L0GGtOHFHhmz8kL4Hf4gTJK5CPs045PqgkT8JW6jFita6FDutsybKkZfnYiMZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References;
	bh=FqCkEw6b1yoWhc9/j80jzcSwW4oGSlzMgmDLW000rkk=;
	b=TqwvG/TmvHnhDnulZzSJfC+m9AmhC8hpdzPdPQuo9WDrXs04g6olAty72vJbUvEoO/kZ
	 bOO8BpdfZ33PfFn4dIMctZS1UC13n3/90le6tL6XSDYU1jRxLx0Kg9yWcmZMf0bohjLPE
	 iTyFHWTV8y0WNWIJNKLRcgLv4EV5uqPD71um1UGHvANsqrIdKRtsCzqQcusmGa4dkTFJ2
	 79hPAxgecRe+qNUc7e+InxS1ZM2AuCiPvRif828q24Lbj9bdQmdS80/JlKpdS+JXyRhlu
	 nNNMRe41B2/+a4nKzPg1uIkc2/spuutOn1kpt3tyFTBJv4+057A37o3KfQhYH+bPHJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaTCSYUW;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDD4606A33C
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 06:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDD4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaTCSYUW
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d0f7f4e85so223409eec.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798008857; x=1798613657; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:cc:to:from:subject:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FqCkEw6b1yoWhc9/j80jzcSwW4oGSlzMgmDLW000rkk=;
        b=XaTCSYUWBXqMdacri1UUpWgkZjmrX/VgkGAwtZyG4rynkhzG9V7Yb55qAIx8wcbMLx
         IV+Xu7LQq+o85+5FQ/PoQ5NqdlfIQnXk+gXGL0uEKThSBdhrwWl//HlBVsaK9pWz9Mbp
         w0pnW8zxxxV/KwCdwBYkqn1x6YyGfqj3wMrgnXxO1sPn9ZEe6ISSxDvCtTmkjrL8e8GA
         hcCmzE48VsmG3ihNIhPBRX+ESYhsBugMjypqmwJ4TjLZCIM5oZUnR8+LseVu1EuepwJQ
         dCPae0cJillMS81zSu5QM1sTOuh1PAqe3FmHPEY7lbzp4tfDwf9ZwRyWnGhSc0VtAKsv
         jbTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008857; x=1798613657;
        h=references:in-reply-to:message-id:date:cc:to:from:subject:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqCkEw6b1yoWhc9/j80jzcSwW4oGSlzMgmDLW000rkk=;
        b=dJH/cAfNFzbfoTD3V9Rj1m+bUtPXnK/Fm7lU6K67mKJwZblD22on5+3sdmUrqLGN9C
         Z0foAvHw2EaxJLDDZtLrYUen9qjBNvD/z5iJ2hzBqCVU+3gSYtr1UZ3QjZyo/mhcaAE1
         TRaIy5BQezWgXFccZ4Gect5oQE9t3Sp5CeU8/mmD9xhOAR4ISVlfbDFHcoK01pwGcAFv
         j9cF+9nm4RkDE1C1vnW0w3k1RFwRWJXtFmbl5KK+Zv0bpKkN2IgVlqO2RPdyqKR2Cnkt
         7kFsUybI4Zyf1/aN0RJqeIXhLeDis3wRE8aSJsIBlhYyBUIe/oWEJwwwoytwPjohLdVO
         EFxQ==
X-Forwarded-Encrypted: i=1; AL+hErHOTqJb9cdMVG5wDlalU0/dmGaowUZlwEVy91IIK+eMWWQKmeQC79HWgXtxtsLEjiCSCInygUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGq+6BY5+xX9dmQf4f2gPbDKz+oDb0CilLJgx5AyXmWdneLs8h9
	VZmqHpAMAgiWSOaPaFf//yrY+2nzndUnn4q8rRhndGzQQdsphL1PQNgX
X-Gm-Gg: AZFdTZdsNSYcIeCTGXbsutbVkUBGuwsZE7tWpUVeQexdWV7GPayKQSE+wu5ekhLTNNY
	LSc3byoCqzcurSv8bCZLuEv86rnmQ//hvavXcQMVzYLxNt4ctslYRWO44Cfy+zfx8eQatITHPfe
	+9DYorU9maVdEcsjL+JxyjPuba4Pal/1eB55q636g8RVfMBq73Aywq0IWiMy11lx4EsXkqjJXZG
	KfpJRCVZ23CiOez+lyJGewX094JTw+QHcFYfvOmXZgjszXoNWIeYoDwKz1uPQrAux88E4ANE8bn
	43t8/LlrCF0nXSBl17GR/tCsz7/cbXSLIcGCbaLj4gp0D1a4GJ6iX8h4sxeX4SToMyY+M2xjqPr
	FQQ0gHkmp7I6IMhAPnjmZGbNq1O0MsBtCKN9h/eJ/9wQ1xHwl0u8tXO++JAMMMBVSz8tD+2ImIS
	73Y2VX0jPN8ieixShbYawbV5kyii17Ei5Jh437vtwPEMf0r1VwNlmAYjFUWazGaDpYq+D5TG6pq
	noEDQF0e7MoOyJ7nkjYzEbHGR2dsfvhLQZE/4Rx/L4q5bLF+/VERO8TuV/0Vcjp9TUuk8Ow2m13
	5u5dqRV2arMFR6tTXCWKbrLbByM5/VsXucCfdKhicDb/fDyIzFgstObt6qwI3g==
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr1118641eec.3.1798008856702;
        Tue, 22 Dec 2026 22:54:16 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm43233436c88.8.2026.12.22.22.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:54:16 -0800 (PST)
Subject: [PATCH net v2 2/2] net: mscc: ocelot: hide IP multicast entries from
 "bridge fdb show"
From: Alex Guo <alexguo1023@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>, UNGLinuxDriver@microchip.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:53:34 +0000
Message-ID: <179800881489.3073250.1422136417813565207@gmail.com>
In-Reply-To: <179800881488.3073250.1300029679272127517@gmail.com>
References: <179800881488.3073250.1300029679272127517@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

The MAC table is shared between the FDB and the MDB. For IPv4 and IPv6
multicast groups, ocelot_port_mdb_add() installs ENTRYTYPE_MACv4 and
ENTRYTYPE_MACv6 entries. These hold the destination port mask in the
upper bytes of the MAC address, and their DEST_IDX is always 0.

ocelot_fdb_dump() reports every valid entry whose DEST_IDX matches the
port, so all IP multicast groups show up as FDB entries of port 0,
whichever ports they are really for, and with a mangled address.

Vladimir Oltean reproduced this on an LS1028A-RDB, with swp0 in br0:

  # bridge mdb add dev br0 port swp0 grp 239.1.1.1
  # bridge fdb
  [...]
  00:40:ff:8a:f8:57 dev swp0 self
  00:40:ff:05:f6:28 dev swp0 self
  00:00:40:00:00:01 dev swp0 self
  00:40:00:00:00:6a dev swp0 self
  00:40:00:00:00:01 dev swp0 self
  00:00:01:01:01:01 dev swp0 self

The last entry is 239.1.1.1 (01:00:5e:01:01:01) with a port mask of 0x1.
The others are groups such as ff02::1:ff8a:f857 and ff02::6a with a port
mask of 0x40. None of them are FDB entries.

Skip the IP multicast entries in ocelot_fdb_dump(). This has to look at
the entry type, because the mangled addresses no longer look like
multicast addresses. Other multicast entries use a DEST_IDX above the
port range and are already skipped.

This fixes the dump for both the felix DSA driver and the ocelot
switchdev driver.

Fixes: a556c76adc05 ("net: mscc: Add initial Ocelot switch support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Skip the entries in ocelot_fdb_dump() instead of returning an error
      from ocelot_mact_read() (Vladimir Oltean).
    - Move setting entry->type to a separate patch (Vladimir Oltean).
    - Rewrite the commit message around the output from a real board
      (Vladimir Oltean).
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    The bug was reproduced by Vladimir on v1, which he also tested. This
    version has only been compile-tested (x86_64 allmodconfig).
    
    Similar fixes:
    - d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()")
    - 02c652f54650 ("net: dsa: sja1105: hide all multicast addresses from "bridge fdb show"")

 drivers/net/ethernet/mscc/ocelot.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
index c6d5d1883d87..2760e425c3e3 100644
--- a/drivers/net/ethernet/mscc/ocelot.c
+++ b/drivers/net/ethernet/mscc/ocelot.c
@@ -1631,6 +1631,14 @@ int ocelot_fdb_dump(struct ocelot *ocelot, int port,
 			else if (err)
 				break;
 
+			/* IP multicast entries belong to the MDB. They encode
+			 * the destination ports in the MAC address and have a
+			 * DEST_IDX of 0, which is not a reference to port 0.
+			 */
+			if (entry.type == ENTRYTYPE_MACv4 ||
+			    entry.type == ENTRYTYPE_MACv6)
+				continue;
+
 			is_static = (entry.type == ENTRYTYPE_LOCKED);
 
 			/* Hide the reserved VLANs used for
-- 
2.43.0

