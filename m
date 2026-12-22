Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943380;
	b=jSz+sEFeTqXXKlU2uQmLk276abhkhjAuAzK5x9yd/4WDoPZ57UCPy8r8Q4Uz5CsHXpvm
	 Bla0tjS+spUh0l6jWwFRIJAHLohiRZ6AlTy//NKcZbTFdx1tpOdt6yayII8MmIa/z+5lA
	 FfrTBlyXmhd+UHiDab3GbNgaJLmVhjVBDaQQ9Qxkt0z4HtSCd/B/9LulVSgsTeQc7ULxJ
	 Rrj1ec2hu2X4NJ+CQ8GszbgI1iW2kwinMX+mTh3m0Wfh7cg2XD5+sjq7dtgO55Vt6IfMd
	 M4rneSpEdlGcl3eUMWx7dLh78ajlVVJOqMIPzPW281Pr0Z6xIMfpoQZVDD1y5MkQThQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mJp2oWEBl8GLVbCX+yvEdCm+dvm9W6aowTbHk5uRbWI=;
	b=1wVliTKCCZpusVBZiWARrfGlsvm+mwj2jC58cen2v0T7Vdhla0GXN+HQdbc54JzzAIjh
	 zD2mDOnpRpweLU2DFhcBopgUFrZQpK/c5GkI8YR68d1I1Xu79+tIDjDe1bmHTtXPEhhlv
	 PIFd9KVHpmiaZMdf2Oys6b+E5EhTiKrHdkIVHzas2525tK5ifKSy/CLeRC7nhlPNY0onH
	 DbUScDLEXKYKQE5y2zjjN+Klu7JI2oyaK8VgbqcJo8H5ItJs03iCnH3jD37x5WZBOvnCU
	 zdut4f+HdY5/nrpz/dkN6LUmSkWhvHXL1URWjA5BRmTaqN5hfx4hnvcu4Wnx1k/OJGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTWlNtbi;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D17606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTWlNtbi
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so953308a12.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943379; x=1798548179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mJp2oWEBl8GLVbCX+yvEdCm+dvm9W6aowTbHk5uRbWI=;
        b=nTWlNtbie1HKFb7srzcUenUtZXpjMQA89O15J6JJtLC0XaUOYtv3G/uYLWbg+nEE7r
         NXAqTJj4ngbZlZJrDgeeh+vApI0KEBwNEiSxVthLKuZqZmhaQEPjy3nJVyw0t2aYFIjG
         df1vSo10WUj7D5Rcp4PKLne640n2Ra6grhD4BNgtQIfQsdLzU1VaGVz5SEZy6+YwGT1k
         XiEIza/FODgK7wXwCOj+VPy2lU7PFOePQ2FbiJL5PHILWjln9YA9DhidBxU/BtUbY6Bt
         p2oablRnN5FlxWi+wAPQsODElKDBiiW6RCtd36nT2c70NgB7/ZxKkus9S0VtZ7cQpF1G
         lOxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943379; x=1798548179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJp2oWEBl8GLVbCX+yvEdCm+dvm9W6aowTbHk5uRbWI=;
        b=Kf3YYlyNPcy/a1LWV3++Z1luxA3JkOeH0ALADxcY844wtWPpmQxQcyX4LXIVfkPEXP
         b4IIp6TdHKY+LTQvXgsuGyinwd09wQ51NrT0qgxLM0HzjZrEam/suPgnIPVjAA1i2fRn
         vjUSBd++GVJi88AZL9MAqj8OHO5xtyQrTYRK9xosgipLV4kzGMn0+ftKnNw7AAqTg/VM
         UhnAMFK+GIoW+H3Ruy1cSJ+yVrIpZu8q/HHMZMbmnStxdO6tLXDYN6mkKxSfDhWhjiSv
         d9MfWeh1cgFzw2t6G3xLNEoRJyU0/XX09I6zUfLAknPMeCV01SPiifK8NSL0DMDTBtv3
         6b2w==
X-Gm-Message-State: AB4q+uFcRLQxbe59D10OCUvlmJM3HhcSqpMO+rxwT5m4Z/Ee2tBb4fBF
	Eux5ljz6DaoTS0gUoHMpPXAQTaEpeiIk1QMTOeQ9EmQ5kL+SUgM6Ghfqqit88NzaV44=
X-Gm-Gg: AZFdTZc9tDciR/lkFS4GvKqVaIr2MrOEskezHklmumnM32uFdr4e5cQRX42/VMBwmkl
	ABQDiMJiVj3MMpnv/VDBAtUKsTubkkvuZSKyVIlQMGt1T9d4eJI8euz442154DDP+DQ5xzK9CJd
	wA5oaxRRON5jWlqLAAVaoL8ZEp/IJmfX+sbZCbTBWRpnnPobvB8ePnoW1M34rZzEE+jWwSZIlQY
	8iUj9zvIeBf8lZt7VQN8sCPcPbUeZZFi5/IEYBqjxoc246Fv0V2SeY1v1R3bRwXh/Zyq5eG5P98
	1r7OZImBJlaF9awODJS5pprEulThGjCOUvM3shh8iKaZeqN3yfbRya4eElvV8ofWW1gqm+Z4Gg5
	gZ+0ou+HI0gLOyBVbkIT3D5oxrkEquVXdvXq/N1bu8L3qVM9qdhq4Ec9yxfFLmPeC5zVAiXwC5f
	PglYdDjzeIBBSwQd9jq8EVXvfAceyLJOmx7F5IRVWJki8qD9nya5zaqibMVZ8JBG4sixAyKdaws
	hDH4hfdSy88H96DtT83k3bgGosv0VgsWCoImzDCezxJJ30fXImQKItCRs37z5XZOTAtbo9wQLnJ
	rInZOGbCWyQpU461kAfLHC86c6ftkHqC2rCJuHaDM16msiKgOGHK/nWpApJWxFXHPBdMs23zbPL
	5
X-Received: by 2002:a05:6402:1ece:b0:6d0:b84e:2dd2 with SMTP id 4fb4d7f45d1cf-6d2fff908a4mr1357701a12.33.1797943378647;
        Tue, 22 Dec 2026 04:42:58 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce448267e3sm2835066a12.22.2026.12.22.04.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:42:58 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: dsa: bcm_sf2: enable assisted learning on the CPU port
Date: Tue, 22 Dec 2026 13:42:54 +0100
Message-ID: <20261222124254.362678-1-kudzo51@gmail.com>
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

The switch does not learn addresses from the frames that the CPU sends.
Their Broadcom tag has opcode 1, which names the port to send them out
of, and such frames bypass the address table.

So when a station moves from a LAN port to an interface of the same
bridge that is outside the switch, for the switch it stays behind that
port, as long as the link of the port stays up. This is what happens to
a client that roams from an access point behind a LAN port to the Wi-Fi
of the router itself: the bridge knows where it is now, but frames from
the LAN do not reach it until the old entry ages out, which takes five
minutes by default. Commit d5f19486cee7 ("net: dsa: listen for
SWITCHDEV_{FDB,DEL}_ADD_TO_DEVICE on foreign bridge neighbors")
describes the same case.

Let DSA put the addresses that the bridge learns on such interfaces into
the address table, as static entries towards the CPU port. DSA removes
such an entry when the bridge sees the station on a LAN port again. This
also stops the switch from flooding the frames for Wi-Fi clients to all
LAN ports, which it did because it did not know their addresses.

Tested on a TP-Link Archer AX6000 v1 (BCM4908) with a station that moves
from a LAN port to the 2.4 GHz Wi-Fi of the router, with the same MAC
address, and is then pinged from the LAN port it left. Without this
patch none of 20 pings was answered, with it all 20 were. With it the
station also answers all 20 pings from another LAN port, on Wi-Fi as
well as after it has moved back to the first port. With a TAP interface
in the bridge in place of the Wi-Fi, and without this patch, the first
answer came about five minutes after the move.

Fixes: 12f460f23423 ("net: dsa: bcm_sf2: add HW bridging support")
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---

Notes:
    Florian explained the opcode in 2020:
    https://lore.kernel.org/netdev/6a86a756-51c8-51a1-b782-5dee7baf9b77@gmail.com/
    So enabling learning on the CPU port does not help: with bit 8 of the
    Disable Learning register cleared by hand, the switch still floods the
    frames for a station behind the CPU port.
    
    This sets the flag for all the switches of the driver. The BCM7278 and
    the BCM7445 get the same tag, but I could test only the BCM4908.
    
    About the questions that came up for the same change in lantiq_gswip:
    b53_arl_read() keeps the entries of different VIDs apart, and there is
    one table for all bridges, so the reference counts that DSA keeps
    without fdb_isolation match it. The static entries do take space in the
    table, which has 1024 entries on the BCM4908 and the BCM7278 and 4096 on
    the BCM7445.
    
    Tested on Linux 6.18 with OpenWrt's patches and my own for this board.
    Seven of mine change bcm_sf2 or b53; none of them is about address
    learning. On net this is compile-tested only.
    
    Most of the switches that b53 drives get the same tag, so they probably
    need the same. I have not tested one, so this patch leaves b53 alone.

 drivers/net/dsa/bcm_sf2.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/dsa/bcm_sf2.c b/drivers/net/dsa/bcm_sf2.c
index cbaa5de9b107..563d75107b6a 100644
--- a/drivers/net/dsa/bcm_sf2.c
+++ b/drivers/net/dsa/bcm_sf2.c
@@ -1435,6 +1435,9 @@ static int bcm_sf2_sw_probe(struct platform_device *pdev)
 	ds->ops = &bcm_sf2_ops;
 	ds->phylink_mac_ops = &bcm_sf2_phylink_mac_ops;
 
+	/* The switch does not learn addresses from the frames the CPU sends */
+	ds->assisted_learning_on_cpu_port = true;
+
 	/* Advertise the 8 egress queues */
 	ds->num_tx_queues = SF2_NUM_EGRESS_QUEUES;
 

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.56.1

