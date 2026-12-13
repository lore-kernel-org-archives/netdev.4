Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141186;
	b=V86Djlb9ochSKPDJEY71njRwmQC4REwcWWt1kAmuGbywT91pmOaGoD5TBNTgjdlozuXU
	 3x91cQ2u1Tr48F6S4fhJUEeZd8D9EM0g/GvXGNNjJvHR/lpty9tQ7k1wNKDowHS/HkcA3
	 z3QadMNqtHnjpCSZ8t4vGRaSqgxDyZPXArZ0TPwH2URFG+su2TAWPwMMwi3BVhc965Iru
	 vltuhjWIpKojtGUL7ElHviKJd1ve8himpm1ubN0iHqLlhbiWrsEWYSrbw/4w5x0G674ws
	 /l1dejnWAKQ5sOAYKJebXmdkyDOC94NEJklRPiCjeB9No5VVvJh0dTCdYIdpZmltbog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Bk5omBP3ZtRJilLg5qBgMGVytqonHTqyMQNJpIH85CA=;
	b=D+Coywy0TnZTowTq9qEm8VBTvTgsLJg/99JpLV/9Al7VfL/dLBmYi6hTpxyK6Id7lrYW
	 S/SSVm9CMnpdYAIt6xFYet90AML+CgpERhMraXbm6Qsz6jKfm3mcxvFcEAeWkCa4uLqZZ
	 p4m5U+720gYAeuwUuK9Ca1fg5Zg174TuSei8MVTKqVCT7yHfCGE8GrHMuNKnUB0gqaFnx
	 xxv59udrnWt7CsYTgt9jAVTJTgU/i060klkMV2SHEIB7NjlsPKQ4aaHp4UDvmQiEZJacH
	 wdhJ4cQCYc2705aMgVMmI3XKebDaGgYAf2rr5uIy56ByN0vn6oMJL8R1c07W9auFCZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2Evvh69;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB20606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 05:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2Evvh69
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386d1859e1cso1806375eec.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797141185; x=1797745985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bk5omBP3ZtRJilLg5qBgMGVytqonHTqyMQNJpIH85CA=;
        b=g2Evvh69rqDpIYo/OmsnLBkjKkwArRBAipa1h7/JubCkI1uuk+rs2GV+VbZhupU3SD
         7biXBeOm+P5/QbFoQMj05XjnQFdQBLYb3YrUSOSaOOJO63voS25nqIfk36ki8sxDbKso
         czpEwIO+W3Oc4oQwNek7XC5fLxnSJ2g15Bwpe/LanRIkcdrlE742Hude0T6UDJG7gj+3
         jewNSbdnKnaCYr4/Lo1oRC5vBNo5aBprAgRUJboOC+X1ZJuCOflcLg3w0f9CwXIUSs7w
         WVpIVF50voFj2wit0lNFHfKkOAKMc56ITQfJKLlSNdNk1jH0SmwZ5TnMJT1k4QLN7W8H
         XZQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797141185; x=1797745985;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bk5omBP3ZtRJilLg5qBgMGVytqonHTqyMQNJpIH85CA=;
        b=KzkzDks6hga83bLQw4rRtC3zko8g2RYp8qFockJMXLUrf74Fh5K3y6vSl2h2qgsCED
         9AUH6DtlLaiKDnl9A8yTOBpfFkNZ3kjcnepANJBlGeyecwKa9WZ8XaSETaGT37BFLNgA
         ujlOd+P9emvUSenjnIPq2QXCCGkp0hAP3esETPuc8wZ7vzboDiRK4pFypp4dDcsG1qrv
         UjGBhjP2hNDgPgdnUnWNTZbiHZ3bVf3V4TdTlIJBIq/lxMHejbcSR7FlV+dV3Xqr9lrw
         Av64GL22rT1em+z9e3JU44UT/ATFN78Whenm7tSJXN1vi85p8Zf1WUYn0QSegGARkci4
         fSwA==
X-Gm-Message-State: AB4q+uFmXaxoRvLmlU+4P2DHh/Oe4ixJ9EkrkF8hgSrXAKYlUJ4kWwyM
	6ADVxvKH5eW4/k7lDpM9RWJaEnZB1pQu92VHbUKiTqdGzz4/se668GJb
X-Gm-Gg: AZFdTZc5RW1RG/qbNEf/dxPW5nXmGwP4ZO2oi+yA4dGaj6eXOX6XF+cbU+EXzzu2LOO
	1nIJUy0w11avV8XvUPYC3vQ6I7ud2hCIssJ4Jg1eixWxgMDTJ7bn9OePA/1aKewLPnBvpGht92X
	jz55JanE5EFi8aoRe1kyTCDCdutluwQIaDVfQBFVi0GQny4ySm/A1c7XBhb1R6HSZJcK/X3OPVu
	BwttyKz6U83QyP5JHR5/iFn9ygyZ1HykKb7hIT1ew9IYtalaIl5o3TGKoEvEVbZwvSaVNBdU+2s
	newP9XmX4KAKd7Vo4/6xsbl0I3YZsDOBQXs69XbcjKgUPORPINyx9wHYOolBK9Xa7fcYg1y3sn2
	T+6I+8kRQtIMNuriaorc0gNemcwokWaBeljj929/267YNgykEkYes/8xWLRMAopU9XK6kXW5Qad
	xhGefSBbDn6N4eEGdWwkwV7z3wlmb0q1hjtEMX3VXp9UuCAR/WsfpcezUSxEk8zxCua/fo7Vh4Y
	XTGnuoTX4BFhXSkw/YzqGRkfTkfh2NnLzLlM5e+Bm5Q5K1eJPbxtn8p/PAt2azTDV6Ksx9fKuTA
	Dbb8MqeFbZm6tmcHmQacMIWOe0FipaNCILbm7DSAcdyfJWbMe776ygkzEbwkX1Wv3RzTN3JKfKS
	XLkrgPB4yYWp1AppQSwP7ce3jQyKmGuDp7JPlGk2pIKPYfYVpUpg8mnOD/Fs2zFjMCXtsnrvC5N
	R04ZDg+CmorsnbFeZLHCGpT21AHb9N91i2wdTmi9xIGyppaJH6Ev4UrHpYViI=
X-Received: by 2002:a05:7300:f40c:b0:386:ab85:a011 with SMTP id 5a478bee46e88-389f49738cbmr3184678eec.27.1797141184867;
        Sat, 12 Dec 2026 21:53:04 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm21837777eec.15.2026.12.12.21.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:53:04 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jeff Garzik <jeff@garzik.org>,
	David Gibson <david@gibson.dropbear.id.au>
Cc: netdev@vger.kernel.org
Subject: 
Date: Sat, 12 Dec 2026 21:52:57 -0800
Message-ID: <20261213055259.3238452-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From f3d22f03dba84323e1e5cafd787ac2184e5a7462 Mon Sep 17 00:00:00 2001
From: Rosen Penev <rosenp@gmail.com>
Date: Sat, 12 Dec 2026 21:50:26 -0800
Subject: [PATCH net v2 0/2] net: ibm: emac: fix TX skb double frees

Two TX skb double frees in the EMAC driver. Both happen when the TX
ring is cleaned while MAL NAPI can still run emac_poll_tx() for the
EMAC, which treats a cleaned descriptor as completed.

Patch 1 cleans the ring under the TX lock in emac_full_tx_reset(), which
keeps the EMAC on the MAL poll list. Patch 2 fixes the emac_close()
path, where the EMAC is removed from the poll list first: it makes the
poll list RCU protected and has mal_poll_del() wait for running polls.
That also fixes mal_poll() following the next pointer that list_del()
poisons.

Tested on a Cisco Meraki MX60 (APM821xx, single CPU) on 6.18 with
forwarding iperf3 traffic in both directions: 300 s of MTU toggling
between 1502 and 2000 (6146 changes, each a full TX reset) and 30
ifdown/ifup cycles, with no splats. Without patch 1 the same test hit
list_del corruption within minutes. The emac_close() race needs SMP,
such as the dual-core 476GTR, so the MX60 can only regression-test
patch 2. Both patches are build-tested on next-20261211.

The analysis, patches and messages were written with Claude Code
(Claude Opus 5.5); I tested the fixes on hardware.

Changes in v2:
- patch 1: mention the emac_close() path and the patch that fixes it.
- new patch 2 for the emac_close() race, raised in the v1 review.

v1: https://lore.kernel.org/netdev/20261105231516.120321-1-rosenp@gmail.com/

Rosen Penev (2):
  net: ibm: emac: fix TX skb double free in emac_full_tx_reset()
  net: ibm: emac: mal: fix poll list races with NAPI

 drivers/net/ethernet/ibm/emac/core.c |  7 +++++++
 drivers/net/ethernet/ibm/emac/mal.c  | 27 ++++++++++++++-------------
 2 files changed, 21 insertions(+), 13 deletions(-)

-- 
2.56.1

