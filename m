Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239062;
	b=WS0tBJGJPXqrka1yk4m+OtkKAXreHKdt3Tdy2bdhzIZebpjTReKkAxn8ugy+eTsrvtP8
	 GtXRCYSCmA6FdbRsnZRugj1LxgKLGZ1/dH3zBHidYXc9mBgVEhhSvBkGRGYhqKNLIenqr
	 WykUQ6FHgBjOw+gPNlpyrm7M/EbUrKXaZicYVOGDf8naDqE7dI3i+uSE6Fr3GyFDGlg8b
	 4aLG9lvQWOfWLh7BtkOVnysIU7EAR00cA4+tUcjdv7R7HvOUAVr8LThFAgx8wAw9XZAWg
	 sq8Jt10cP5XqHVIWHYXEk9C1ncb+tf/Ovhw4bt8L3DQx5b56lO74kAgYHt8Hg3vGTkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oQUlCExo7BanCFBjCHHC75ZBwoicAWtg7dGRpCaVYCs=;
	b=QbIodcV0uCU2gEjZpqObm+s55zi0mVQxf7oRRjgu+P/W1kQ+ZMb1zjdF3oZfUOt71PDv
	 jCNscE3ROH6EZtCcR8BN1j+2qNe8NXf8qKPvoUAQ81Vig2EnwZJ7+/s35x+ptasvwu+9U
	 iRH+mo6M7ThpQhWU5/1Ebo6UnGICl0Az7NJNwClGMNDmq1x1eVcxKVAVDDqRwrS7UpqKV
	 jAdRxDjbTsvPrRKMdyPvboLtxbaV/+3e/+Jt9X9S62+wspezBK5g3OuTJJbk+J3YQsx59
	 KxLijBmFYoDiTMK7TuJta2SFbaYKtpMt1qpUK2O2mbYhKQkyBLWxHPB0cT92am3FwjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/FxM3Db";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9616606A338
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 22:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9616606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/FxM3Db
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so1395129a91.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 14:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798239061; x=1798843861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oQUlCExo7BanCFBjCHHC75ZBwoicAWtg7dGRpCaVYCs=;
        b=A/FxM3DbZR3ougXlzB27+niBT2cGp/Gyi8LLEoJucdtfgSlOD/BXY7Ufv+j6OHDEw7
         MgsZuX2/6zFjSnkroln1avQrOSnQ/eHinoDIiF/sFwxC/FQSffVRSgpjJH55j52LR03J
         ibL19xaPy2a6cx8SN/QR9OI9I3KW8mNJjnROkgpO/ClvAUaXF3UKXPAwZ113XpEgvCA7
         Afy/FCS3bkxlU/MmaHHRX+J+tOC3s0ZdShiLveo1J5UNJ/PC1GPJjYbY+r/aCKHyh5Uz
         HFyU/MUIy6cjLeuF2KO+1GPbWI+dc1Jenoqv+CCFGPKh8CLtY6Ud+MaTkHUtdsJ0UuPj
         Smhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798239061; x=1798843861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oQUlCExo7BanCFBjCHHC75ZBwoicAWtg7dGRpCaVYCs=;
        b=pmkhtFKhe87otti6VXCHMgxKgH8ca4UOK62MVqh82XKb8E4FYWWPL6kKwifhssG/f7
         GzUbpoGjOi09Uny/JRd3L0aKLgRKeLLMsISnSlWbwLU0RyOqM3CMuV+JAVJu1YwxFNXj
         UKRCb2atGgrvmNjKpkRChzhIyH0LnsUzIu4JQl1Q43+4zngHfBBILLFA5+Or8tuPukDj
         9PCPiHbYGvi8PVEbkxB/i/HmrT/YsTLLXr1LizLbiks007IW8UYwR5EVTCVg4YBMbyG7
         /SbjkfeogzNPNjluCT9zB5yu36HXfSgfc9Q5IlrbE0jO6fcVnsxow15jKPQmDJdWreha
         9DbQ==
X-Gm-Message-State: AB4q+uG88oWONoWYrraNKSWxX5KgW3gK1VF0CGlby4d9f7rXTVwiMTkc
	ek5nRIsVj19efRF0G5WS4idHt+w6hB/bXQzyRdOrPnQIAPGKjarGTl1Y
X-Gm-Gg: AZFdTZe84eKuHPw01X44aR3ZrIM/jesDuvDbDhAJ6poVM8O3pWhRPG7etxZe7y+KTn9
	EybUviMtgOrFI7RZnxgTTsZhWQ2n4JPP313pmkqAcWv2aXtCqRUaE0uNadNJKyggXGrUTgkgfw4
	3XPZwGuVBjL7h3KH/53b4vZi4rJ26VDSAgQTi7W/uTbODuy65Hxm9aVz/Qgjd87+BjcMZ+/NUI6
	jS39zHRUP/6iePXnVfc6VVA/rwZoxsUyp/cP5A0xeTguiUxpE9yQegn/mdzYEOPswbj8FyBJNO/
	TY0K/KbL4TJ5/gRjJUIntjoiziSHr+3Vn6Aylc+Lqh9JH+0djG/yrnzDSaCpDKDuucVlJGfmHIT
	AY0tdYp7fL4JVfnXLPK1jGFc3vd57CISOG4ByrauuxozQtmaAziW9FuEp08h+NLmJ1l2oiObOgf
	X1RKcy7PUWpbcQYxZLFLOkG4UQcYtrqSRJXw+Lwlejg81wwCY+9TNoeSDaOEMa3SYfrURFSJfd1
	EdaeeYB7qSCOS28CCZCuqlaMvagEhTlvKaLVAdKSYqYxEcgZPFBkXLxaJIoVRY3bv81pyKqpD35
	CH/DLGbhF93tTXuyCiXTJZdzAo+1so4fVe4SNxPDY/DSsVrkMYjpGyLGvB8fCzNgYzPn7FOm/EZ
	L3d7NW/j8QCsmttbCySukU4b0FU9WCha3YqyQV16ffneCiRsIMGpCI4bh5e5raW32f60fjEtp22
	kErUdn+rFiNCL+87g3D4+FOQARK831OxOAu1OajSdKGxog2Gqo6s8POiNfaiazRUKkow9JRVPV1
	6i0UeyW
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr9169301a91.62.1798239061308;
        Fri, 25 Dec 2026 14:51:01 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm18517192a91.13.2026.12.25.14.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:51:00 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vivien Didelot <vivien.didelot@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net 2/3] net: dsa: mv88e6xxx: only let user ports reach their own CPU port
Date: Fri, 25 Dec 2026 14:50:29 -0800
Message-ID: <20261225225030.435296-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225225030.435296-1-rosenp@gmail.com>
References: <20261225225030.435296-1-rosenp@gmail.com>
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

The port based VLAN map of a bridged user port includes every local
CPU port. With several CPU ports whose conduits are up, a broadcast,
multicast or unknown unicast frame received on a bridged port is then
flooded to all of them. DSA attaches its receive handler to every
conduit and finds the user port from the tag alone, so the same frame
is delivered to the user netdev once per conduit.

The driver has long included every CPU port in the map. That did no harm
while DSA only set up the conduit of a single CPU port, as nothing
received the second copy. The commit in the Fixes tag made DSA set up
the conduits of all CPU ports, and so made the duplicates visible.

Restrict the map of a local user port to the CPU port it is assigned
to, and use that CPU port for standalone user ports as well, rather
than the switch wide upstream port. They are the same for now, but will
differ once user ports can change their conduit. Frames from other
switches and from DSA links keep reaching every local CPU port. Nothing
changes with a single CPU port.

Found while adding support for a second conduit on the Linksys
WRT3200ACM (88E6352, CPU ports 5 and 6), and reproduced there on 6.18
with this driver change backported. All user ports use the conduit of
port 5. 50 broadcast and 50 multicast frames are sent to a bridged port,
and counted with tcpdump on its netdev:

  conduit of port 6    before       after
  down                 50 + 50      50 + 50
  up                   100 + 100    50 + 50

Fixes: 0cfec588ec21 ("net: dsa: use ports list to setup multiple master devices")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/dsa/mv88e6xxx/chip.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index d7c645723114..2a6ada147c80 100644
--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -1527,7 +1527,9 @@ static u16 mv88e6xxx_port_vlan(struct mv88e6xxx_chip *chip, int dev, int port)
 	struct dsa_switch *ds = chip->ds;
 	struct dsa_switch_tree *dst = ds->dst;
 	struct dsa_port *dp, *other_dp;
+	unsigned int upstream_port;
 	bool found = false;
+	bool local_user;
 	u16 pvlan;
 
 	/* dev is a physical switch */
@@ -1568,18 +1570,30 @@ static u16 mv88e6xxx_port_vlan(struct mv88e6xxx_chip *chip, int dev, int port)
 
 	pvlan = 0;
 
+	/* A local user port only reaches the CPU port it is assigned to.
+	 * Other ports use the switch's upstream port.
+	 */
+	local_user = dev == ds->index && dsa_port_is_user(dp);
+	if (local_user)
+		upstream_port = dsa_upstream_port(ds, dp->index);
+	else
+		upstream_port = dsa_switch_upstream_port(ds);
+
 	/* Frames from standalone user ports can only egress on the
 	 * upstream port.
 	 */
 	if (!dsa_port_bridge_dev_get(dp))
-		return BIT(dsa_switch_upstream_port(ds));
+		return BIT(upstream_port);
 
-	/* Frames from bridged user ports can egress any local DSA
-	 * links and CPU ports, as well as any local member of their
-	 * bridge group.
+	/* Frames from bridged user ports can egress any local DSA links,
+	 * as well as any local member of their bridge group. Frames from
+	 * local user ports can only egress on their own CPU port, or
+	 * flooded frames would be received once per conduit. Frames from
+	 * other ports can egress any local CPU port.
 	 */
 	dsa_switch_for_each_port(other_dp, ds)
-		if (other_dp->type == DSA_PORT_TYPE_CPU ||
+		if ((dsa_port_is_cpu(other_dp) &&
+		     (!local_user || other_dp->index == upstream_port)) ||
 		    other_dp->type == DSA_PORT_TYPE_DSA ||
 		    dsa_port_bridge_same(dp, other_dp))
 			pvlan |= BIT(other_dp->index);
-- 
2.98.0

