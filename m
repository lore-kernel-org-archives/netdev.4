Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079041;
	b=tOhKcDkA7uc/XaAMBHhsDVLSFlw+MsJiJRj/pRFk6uIqxEwmB9VtptlSnhefBdcQhXUC
	 TxZF68HzJRIc+iMKcqylgFm+nSrHH3gQViKTbiS1U8o17uzo+ZVD3u6QXrs6gcdsRO0wI
	 SC1mHosLEIBBbxbo/pZx6xpGLLorKCu227roZ/pu7OAocVxIhTeNNOrPcgZpSIC00SBIK
	 aK1Qog1YQu965lEzSlaPJ/+5ZhhZiKlQjHkRoQgGtmBe6BYMKuF9e7GOIPIsOODzR91Wa
	 cMbhL90rxZOgFfQEmX7fpHYHtcUvpTVjhI97u0grX76Fd6hahkEXl/WrdGV2OHLyuHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=rR45X8jeJnvtpg42Z0SJzkKm+e4YdipTgWPdgrAqhHo=;
	b=LaziFcrIhJOOTaaz+DMtcfT0g8YeXV+l9Nh2XyI2JexkVl4Lwc6Tod5B8caXgXdvo1kh
	 fNoa3meOhi7lo/+cFGM0Br/0T1e/wMnKQ/Ah7lXdekbhRhb1Teb/ktABjTjRs4fgAcyIC
	 VRXmJXRK/vjrquS5QtqcnJVFudmzbWO9xexl5br5gjlbME/JiyCQp3V9Bs50eHGtk5V1V
	 fZiPCRQem22erPGiuJRc3n09TpDtsNPxaNhtppRCWMELQqSGSqwQ73lPfJ/x35I+AYw4l
	 M8wrgxglMafnSY20QYkhFjQ+WrWnlrpfT9KTmQAcBPWqWEuC2nofKF4uIsGE+wcw4Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuNxk2f4;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99053606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 12:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99053606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuNxk2f4
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f046b0adc0so11002965ad.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 04:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079040; x=1797683840; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rR45X8jeJnvtpg42Z0SJzkKm+e4YdipTgWPdgrAqhHo=;
        b=WuNxk2f4vqqC+4g9LygVy5pooINrhCjCxpKGTqlr65Hr+rqVLIkGb0lgKrgB8U7UR9
         AKOy/DUWjvZe1LmEPDFzXOk0Z6LpYcS6vXeDPxHIexXLs1d0VjQ2n2hzgKxJtS8s8z3d
         wfUx17pqHtEL+TK/guzjzuMpqcTftVRThsup2XLqfQE6nbJ/yBiz5LwtmEdEJgAdzLpx
         cI/ZcaBM9ehql2G3bjVOfUIyaRgREPvMprG8zZ8DAIA0sRrfw3hkS4XT7IldATvFpEuJ
         Y0DkTcch4yhMwhKAI7jFt6ZxdnCziVsv0JgqY1AW83l7jmGWzGUrrDwJ+uzhtnBrO6hO
         +BRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079040; x=1797683840;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rR45X8jeJnvtpg42Z0SJzkKm+e4YdipTgWPdgrAqhHo=;
        b=2ScsvMHQYQIg4h5RpMIQbNijaEDjBbBdcJLRYalw+RfcBOkodTrhqd7BNgc7T2P/vN
         BbfRjdNkX+rGkgzw95XHDuhfmhmssNEVe/oLzhaoRDnKPC5cczpLOQM2Q/1IR2ne/z1d
         ICu+CdJhNfE49gTTSGKWIRN0Y7fZa7/ZETpMvkxIdNyYdabMPo1CbOYqgrGjXPQuTBA6
         WS+Hl4pE8cA4lHExhGwGlAKsjyXYR8AL7U8wuVEmn7KgbcpTNLjCLpvDXHYvEuIC2lr6
         x9zQtw15JPnrcff7N5x0QHRePsrtP6Et/Xldmo+3LK0Wc9Ulz3xP0x+RvdLHTrPYnrwk
         Nyuw==
X-Forwarded-Encrypted: i=1; AL+hErFVy8TURp7ehQxOX3EB/duZgrJ0PUxFX1jNakAdkGoTZGTePiWSIQjMQyA0zag9Sz73ETsmDT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX1Xv02qOSJPYwKQOBNHfmthPMcUC6AMp+wVgWfa6FtT7lsR4Q
	rumY1/v9MrGVac3joN9T1H5ahrM3a7Bx6VnU6kCLMPG6JwjUC3YzpktG
X-Gm-Gg: AZFdTZd6k6xDxAp7nhvHt5A28aBXrTBK3/uaKQt7X2U4otfBExPXuhe1/nkAiiaj4NU
	v+QY8agS1MQ1YrbEEjWeUFJmhWV2weC2sF4+8kgKkueaPhtBjjgtZLELuPUCM5gNrRTrwz2tmNy
	H3sbdZOrphibvQDhY/Sh3Z5RXIj/UPXj482TWSjca7+PcyX8afscWcI8W3fIWUAs/SYn2ri7FSX
	ksgSsmBvsYUAac9b6Y/2nAQ2QlABLga/Wa38MClBvshOrNvycXBEiYBi9VgdOERbluceMc0/L9D
	NicymzVE5HOkxoocnGhmMRsYkri9eA6w69N2KcUpDTd/gJm3wMh0k2ueEgHv6jg8/dx/Ny+6jM6
	XB2jGJcW89gRUIUDOcsOX9Pll+1hqT5vnGZEHmL6Uq4u+hVfLiveDEXeCHcVGwzayTnmc4GUSGm
	L5aF1kR+W5us4NUiXrii2KS1xSTL+0qeRGpAnvfRrFKu1ZpubyUaVz30o6m+ltnUiPISFPrPJGP
	76JYgPLD2a7I73L5g369GlY+rQE15hGP/Yjyj/v8PBkYuO3G8IaLZSA2+21yzYxK7NFUUfF/Vjx
	OQa98frv2HQk8WGLDkPjFFn573s6qd9cfeY7FHme
X-Received: by 2002:a17:903:2c10:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f49f518fe9mr12357665ad.14.1797079039937;
        Sat, 12 Dec 2026 04:37:19 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f6esm2453705ad.24.2026.12.12.04.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:37:19 -0800 (PST)
Subject: [PATCH net] net: dsa: lan9303: do not dump multicast ALR entries as
 FDB entries
From: Alex Guo <alexguo1023@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Egil Hjelmeland <privat@egil-hjelmeland.no>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:37:13 +0000
Message-ID: <179707903351.2593024.11443888274533735821@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

alr_loop_cb_fdb_port_dump() backs lan9303_port_fdb_dump() and reports
every ALR entry whose port map contains the port. The ALR table is shared
with static multicast entries written by lan9303_port_mdb_add() and with
the STP address 01:80:c2:00:00:00 added by lan9303_bridge_ports(), so
those are passed to the FDB callback as well.

Users then see multicast group and STP addresses in 'bridge fdb show', and
may try to delete them as FDB entries.

Skip multicast addresses in the dump callback. This is what other DSA
drivers do for the same problem, e.g. commit d42bce414d1c ("net: dsa: b53:
skip multicast entries for fdb_dump()").

Fixes: 0620427ea0d6 ("net: dsa: lan9303: Add fdb/mdb manipulation")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    lan9303_port_fdb_dump() (lan9303-core.c:1247) -> lan9303_alr_loop() -> alr_loop_cb_fdb_port_dump() (line 668), which only checks BIT(port) & portmap. lan9303_port_mdb_add() (line 1280) and lan9303_bridge_ports() (line 835) add multicast static ALR entries to the same table.
    
    Similar fixes:
    - d42bce414d1c net: dsa: b53: skip multicast entries for fdb_dump() (same defect: multicast entries leaking into the FDB dump)
    - The seed commit for this case (sja1105: hide all multicast addresses from 'bridge fdb show') uses the same is_multicast_ether_addr() filter
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/dsa/lan9303-core.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/dsa/lan9303-core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/dsa/lan9303-core.c b/drivers/net/dsa/lan9303-core.c
index 8eeb8953ff24..367cc484b0d2 100644
--- a/drivers/net/dsa/lan9303-core.c
+++ b/drivers/net/dsa/lan9303-core.c
@@ -664,6 +664,11 @@ static int alr_loop_cb_fdb_port_dump(struct lan9303 *chip, u32 dat0,
 		return 0;
 
 	alr_reg_to_mac(dat0, dat1, mac);
+
+	/* Multicast entries come from the MDB or the STP address, not the FDB */
+	if (is_multicast_ether_addr(mac))
+		return 0;
+
 	is_static = !!(dat1 & LAN9303_ALR_DAT1_STATIC);
 	return dump_ctx->cb(mac, 0, is_static, dump_ctx->data);
 }
-- 
2.43.0

