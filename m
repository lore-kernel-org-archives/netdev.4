Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239059;
	b=InVv/WCFtH8oVNmj8rig0bBxdIIxe4rbN2d7VQfxFgFyg++BanLW00wfa3PhltFhJAml
	 x4vRvY7BH6XBF6zH/2WiH9d5Z8+19L5eR9NHRz0epY6jUkJMad/vv5P2ocgCe64BQaPnT
	 vKs8zTqfqtIynhgxiztJTo2zQ6SPr5QxKtbkO5fpiCtwHJ/D81YcbRYmWv8dh1FNaBAvC
	 K8hxJ8zCERCK9GyhClI9xftNsNS7DAWZh0PGKlvTkA+Lfdfm/Fgnk3EnJBS0xEdhQvyMK
	 2WFIRokUp/W/ntemIU/7XiaE3ksOqDeM6OOxzahzzrWJ3MsBUi3aPaOO0WypYFv0ScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FcyJ5sFFXvwDmXy51qXz0D6XB9iYT19IK91qU5LsRko=;
	b=pGwB/FjGnAFT7j9Gq3i91RmTGUOf4Jj9nzIa7UklEsu/x08kC5Rgwz+bRNEsnOYlu6N6
	 jq9rj/eBYZhgt/aSabsd0a/oRpgZ2ExkqsWQevAxid+CnlslOqPnJw8t0BQLUFSJWdE0V
	 TJofo0RH6CmO5hF9dzsoZNE7d5eY1sfnc7yxo5OZC0JdqfdTY8z3rFvB7NxtiecZqKGn7
	 J7a17LGQ1mIv71bKxKOaHP7569Tme6MmL5GDweMFDvqW6dUe/2xbR9p2L0kEvn/6mskGp
	 QpiVabEpc04ThVlU/b3v8w0GC9aR3/rWqLDChxSTcYgwK6wmiiZiYk6JeLdsNXE+E8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAxX0x+V;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284FF606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 22:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 284FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAxX0x+V
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so3465079b3a.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 14:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798239058; x=1798843858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FcyJ5sFFXvwDmXy51qXz0D6XB9iYT19IK91qU5LsRko=;
        b=vAxX0x+VXWeEdsOr7YP35Vbl6shlW9FJHgX79lkNVhCDQp6dfenCahcWsKap6hkNdy
         MDjec4dR8gF7hINH/5gCvQ3YAEZ+liDh51bbyMDTevs5PMeqeSkmkPESCNnpGN7lIa0q
         RMvB9sO5ep9tgov+QR4HdGD2b3jQ0J1vl8Xt+fEJzqqaGotV2nMcvrM5GHoUYIZJf7l6
         iK3WBRFutJoE0fdRzQq+aTbhe9x3jKtTWrtYTIQ2gU2WuqyMvnt2z+RvEoSH94Uj60jf
         TI10Bdetya75VwaAp2T99phnn9hbW7BxpI4j8LbcsYa4pe17qoB4SLvEOQi1/UG2njEB
         Kkvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798239058; x=1798843858;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FcyJ5sFFXvwDmXy51qXz0D6XB9iYT19IK91qU5LsRko=;
        b=ipGmnuJ0V0DekWDERs/vyO4HCnuPTH06UVEDbbJFp28uIKU1ayRM506h/mfP4DkKqM
         ztYbmRMQhSTYDlt2c3qwg2ddYxkgHI3UKk4y9IkcMRXWboIWvkgiy9GfwgrhP9vo6g/1
         ofWz/5iKlE9y3rJtrRW1QQtr0YkAS776hC+q4RJ9W+CUzmHA+K4n2YgixyGukmwlsHZ0
         nIR1M8PzRArlsHTRpYvQ7+Smrw5pTWUmi7kuRCIWwjg0GDPMEFQx6huGcRfSwDoVdIUn
         8xwZ0XCg3oW7t4EgBXs1qXWHtlanNpJSsFHCoC/dgL0Tqj4GO4LuzzbNSCmR0IJczKAs
         4Ahw==
X-Gm-Message-State: AB4q+uFXwepoYXadQAQxibIduGGBUojAPhjPsEHLQ1xZ3AhTPf0qA4qi
	n8M6sGeZ3+Fiu2r2hoLx60bv30zaNQlI3+ZGWf6wmwsvpD8lw3aIxYB4
X-Gm-Gg: AZFdTZes+5lQzy/jn+cH54Js4d9XFn0qOLZPmojh2KDz8Y1dmdsstL93Uojd70rkGM7
	rmrjB800yOsbcpESsdwCg6T67M3OcmsytrKYUnxpcjIi0mxQOSmF9nVWwqLnfTo501E2YbMDuYl
	Ets9QZMNmp92YqZhZgiSbYoSYfR5lBWxOg1ISyTQK7gUiQSUHC5sPGJjOccVPjuhwVQARDhj4U5
	sgvkCjSymKyLYwYjB+s+evVC9K1moxfnin+NSPj181PgnojuoXljE4LkU3ApU4tzMoxOOYSeh/m
	XB23bcfYiSDjhS412Mjco0k57bqGlGDaruqAYDmM7gm7unp59t+uvAQ4zt5sv+bvaEw+2XqBndD
	+mCnyNHaN6sYUyda/jHOzgt0k2ra287cy450qmcPJcnvrZOxeTMmafvkLCCXCgVqJgpDtKO+3Eo
	9eN2aqifSu+tSCozvK7sb0XKXtjUD/f1eXXXodY5z/xdsvfNKOQOMTmZSfvplbtiurESj89lSDz
	OjdmD35ptgcJellZZNm2nVVF3pgw0rbx3yc9LGcT6RYGb3mMpu5xmm3+AL2nyWdUfWxg02KM9b6
	AeKcu3yP8c/dwltzqpoBVT3HWSMf2nF3wLrBJKb4jHCvMNXmyAOI48Fi/MZIfGbxgnSPbHR23NC
	xelBrJKDC4363DhABQoit6DjL0PrrTI0jWePtIBOAnVCsXKLzUulm3X+XBAOyWB5DMGiZkkvoGA
	ncolpc/2d6tdnSedb4OtnVDCggIkPzXrEmUEIXQ17DmYyPqQTWcvpyhjscCoM=
X-Received: by 2002:a17:90b:530c:b0:3bb:98cc:b823 with SMTP id 98e67ed59e1d1-3bbbb5bf94bmr9535418a91.38.1798239058055;
        Fri, 25 Dec 2026 14:50:58 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm18517192a91.13.2026.12.25.14.50.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:50:56 -0800 (PST)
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
Subject: [PATCH net 0/3] net: dsa: mv88e6xxx: fixes for multiple CPU ports and LAG
Date: Fri, 25 Dec 2026 14:50:27 -0800
Message-ID: <20261225225030.435296-1-rosenp@gmail.com>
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

These fix three bugs in mv88e6xxx. The first two affect switches with two
CPU ports described in the device tree, such as the 88E6176 on the Turris
Omnia. The third does not depend on the number of CPU ports.

Patch 1 fixes the switch wide CPU destination for trapped frames. It is
programmed by every CPU port, so it ends up on the last one, while DSA
assigns all user ports to the first one. IGMP/MLD reports and BPDUs are
lost if the conduit of the last one is down.

Patch 2 stops bridged user ports from flooding to every CPU port. With
both conduits up, flooded frames are delivered twice to the same user
netdev.

Patch 3 clears the trunk flag when a static address replaces an ATU entry
that was learned on a LAG. Otherwise the switch takes the new port vector
for a trunk ID, and frames for the address do not reach its port.

All three were reproduced on a Linksys WRT3200ACM (88E6352, CPU ports 5
and 6), with a device tree that describes both CPU ports. It ran OpenWrt
with a 6.18 kernel and the driver changes backported. That driver also
has an OpenWrt patch that disables ATU member violation interrupts. Each
patch was compared with the same driver without it:

                                              without     with
  1: IGMP reports received, of 20,
     conduit of port 6 down                         0       20
  2: broadcast + multicast frames received,
     of 50 + 50, conduit of port 6 up       100 + 100  50 + 50
  3: frames that reach the new port, of 20          0       20

On net, the patches are only compile-tested. They were not tested on a
Turris Omnia, or in a tree with several switches.

Claude Code (Claude Opus) was used to prepare these patches and their
messages. It also found the bug fixed by patch 3 by reading the code, and
ran the tests above on my hardware.

Rosen Penev (3):
  net: dsa: mv88e6xxx: use the default CPU port as the CPU destination
  net: dsa: mv88e6xxx: only let user ports reach their own CPU port
  net: dsa: mv88e6xxx: clear the trunk flag when loading a static
    address

 drivers/net/dsa/mv88e6xxx/chip.c | 37 +++++++++++++++++++++++++-------
 1 file changed, 29 insertions(+), 8 deletions(-)


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.98.0

