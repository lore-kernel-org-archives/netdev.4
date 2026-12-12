Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079188;
	b=Qxxjg/OVQRlEasVN9jB/wTHtTlVZoq7nwf7VDzL4KdZ2Y0/IDAoa+ZFF6xPdpoSJetxJ
	 b/1fGQQobAJDw0y9fcSHodK1DhRL63WnvUC2wx3hOEF+KB7Yw8DkAetjSktXl39+1m3+R
	 Eo1I5JBHAiETu684QAUwTDHoo3MeQDqwCY7rNQmHtv91R7EzjqAXVVu9XfW8GdTGH5kln
	 ETWIdvfTO/cgcp566AVjibSgmGf8PX5+AvEFK1n0m7gHFMHiNCmLbdq1usMCRuStQe5BQ
	 bqFg03CgI9/sC0QyD4GGNGOXW0qdovw7f67cbL1LFP26PkpRRY+7KhqdXPtjdt38JXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=a6chK31zP6aYqTFufQzMbNxQVtimzAmgKA/DvaAZlKg=;
	b=YGr3VHnelZIFnQUzBGgbMWk3/2mpoj3LkwLvFgtsa8QMb6z7w47L98QemiO4AvnM53k8
	 ZyhYQGRyyurqz7zzwZiaU1vqeie7745eQ7U0uVKu5JcT9zhhFP8IXN6KCbXLVhuRr4W4n
	 f6ztj4xP7/49itFCaRL3zeOAJ6Itkf/OzlX9qifSROOejG+Rj1fLgOmii5V7DqRT8/UhV
	 cHqnlhd8w0TLzosLALFk2KH/WoRGwvo2as1bWSgGzkATpNwF0FVCdIZH/XkQXkiRTvzfg
	 MFgJkEjPW4qqJ04qjRVS5X7MubJh/+aXqkTbAQCF/Bxx4geVN6gih9DwkMNJu5bPooA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/ehJsrp";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45FE606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 12:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A45FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/ehJsrp
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1985375a91.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 04:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079187; x=1797683987; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6chK31zP6aYqTFufQzMbNxQVtimzAmgKA/DvaAZlKg=;
        b=v/ehJsrpExO7jO5nD/UNotqXMI1KHvzq2qOUadE9HGOPTVWeWhZq4g6zD15Yui/LFT
         ZzJrDeHc0xTOH+53+Re/IdIZG9A+E/sgT8CM3kNPuzTAbbOAjF9iH5QtWFCTpgGbUNws
         lhsXo6iXyPBfuxP+L1JvaLeDgxWS3TLM+zAedkZC+U9liZy9FgTWexYFUcbhQoRcEsWR
         LDUKiesNdfXhxjG77Qrn8MbsQIApnIKQnjZGtcjWjYDGvXSLzIlvjepvYzJpDVJK38cp
         aQcpFxMqsfp//1orFR1N7jnqZjlzeH5VPLbGl40TE7FEW2BFimc69/ciiz1gnzQOCpOD
         1T5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079187; x=1797683987;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6chK31zP6aYqTFufQzMbNxQVtimzAmgKA/DvaAZlKg=;
        b=k4knr5ntbh8iuXiY3BqcmlOLefKHPnWjfRCNDUmMKGZeiHH0hf7N/ipUbyh/zuz1Kn
         eZ2LyMY6u5tQ5nky6wavBRuzjYoTsPy6hojt82PSCGSoR6WEmsFSHOfaeHU0VgSYuV9+
         vyP2j3XcoD8zTHGHE5iJsba8udYWiKcwWFsVv7rjB+IqjV3KAEy2BAVviokGqqjqdfM6
         QnbeMrE1xQk12sfhePWP1emwUpeTKSWz7+QUKtCsON7mQoT1cpT7l1mNwQ+IPDeu/k7I
         VfCU/n4PwxfqG2OsoiRO0perA4hR4+Qi2RhXd8ETr989I1T19BqmIVRFK816q9dY5T4F
         H13g==
X-Forwarded-Encrypted: i=1; AL+hErFzzLQ9ddfIq8JyOuLSc/pVp8nx8sBs51WR5ySvj6jaGNWzq/Yek+ncIWu4lUhaTU7jV7gBABs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY6eFHPLH7pHBgKPcNTLTjKDCsabDu7BDLQawH6GGEm+S/NUht
	77zmMuisxNha0+2kh7siVmYFF9decEDa4TdzQygJSU18JK8Ia0zSFjaAe9vjRnWh
X-Gm-Gg: AZFdTZdFjUE5l/5c47MyGz5cp1Cq5/GEWRGsW976njE5gyVuO+my3lEgCevyhP+RG2F
	32o+vXtmG6/rTj2ez6yKUVBym4sD6gYLp37zeAJHrrAVLBTE48auI5FcqJUtojbMtdj0mXhqdUd
	xMh7yG+3JwZk8GlLYgw3I4YSUw8HvshmzC2ykjb+mBzCe4dVg7F99/UfdE/44yTp2SjdCdTOK3q
	iMVE1NYbOF4ujchoiN2Z7GyzLKpEOnVit5DB6g3cOYsJoxVG2UW/wur11S13UusOhfkKDoDDaJg
	XQ5fKv+BPd5hmFFCOmwVYGUJLtSs7rfcREs1dG77eokKaqKjhLhcNU4Ks6SH790/8EMD0u8L3//
	YlgpvGrWGcwgs9ueaRsLbTco8dkm/yA3OzZns53HLRzubC+tbD+VYTBfxwTYmYgzXeVaExrEDX8
	4ngbwOSyRuzXikbmhakYxZPaghxnf9sj4Btb0+ROV9IRqA6qgNGZNEWo+HsjwDCnm3VUSMgZRfk
	Y4THt8a/PpADSSUHSSMUTz2B4gwExAM/p8tJQaEgRZi780qvPqFg7H9Wvb+oIpXqIf/zpOjqtd/
	yuo+V5qXNVnpItXpZD/SA5A/eMYwtX5DUoqXjAQXNFKnLpLgbAFa3gJfwb8SXQ==
X-Received: by 2002:a17:90b:5487:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b8dd5e5045mr1065438a91.6.1797079187051;
        Sat, 12 Dec 2026 04:39:47 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm8266746a91.14.2026.12.12.04.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:39:46 -0800 (PST)
Subject: [PATCH net] net: dsa: lan9303: do not dump multicast ALR entries as
 FDB entries
From: Alex Guo <alexguo1023@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Egil Hjelmeland <privat@egil-hjelmeland.no>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:39:42 +0000
Message-ID: <179707918233.2593909.11728866358269906155@gmail.com>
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

