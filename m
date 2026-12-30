Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598447;
	b=fwKRQugmKSlgYAmkAoDxkRnLK1D1SO334a3FlkyD/KKvehxEyf1oMuGY964ky9CtHeY+
	 s/kjsgThwHeV5DfPbzDslxdf/3pbTZXDjmWPy84v2nHCN0VQXUxEDqh87TtQWBcdNwhiI
	 Hbq0WhGvb9P559g/l6tZ+5ux8W1sk322zpNlzWXp38aczIR3A2NltlpDZgOJaD19Yz6E/
	 Ct+KESBy5Q6FxRKUOVMuCcbAXIZqzFGq0++dP2WWDbHCIow4TTTSoLbfGRvEUzaVKQ1JV
	 p6wvVTP5WOQ06bDBpwEAOy2gTeW480HvfHcFxdrhUmkU398DGMMOfVd5Q/Du+KgHZzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5xMAOKF2gVwtil9+Bd1WE2UgZquTRKyLbbNDP4afrgU=;
	b=Fa/0p5wQQJ9YeWxPO3xnR+28RICs0HmBMyNSbk96BL20oVjGuj9101uzdn6oeEV5xY3R
	 4H6RHrVierXkHhECKaFuobd1oj/GtcGHi/oOOV72zUd54ORqvQAJ7LXctONf/u6QqVXm2
	 37X9TAqsv4oRsrnsabANsPCBEzW8ASOhVCoRjwMtjBstOY91ir5Kh5WhND0YO0Ef3Vm4N
	 U82fvXPd/f9CxzUW6EnpTy0VXxK+TM2uBNgk6USDD2/XlICPiKyWx4PO2WIqW0U/+nEob
	 vHk8WDtZdopfERH/uwec1fYNsGiWql4VsUMmO7WERc7LcFaGBNbqltCWO9/dDeSPywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtdhAEyq;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD14606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD14606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtdhAEyq
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa699ce1cso11402220eec.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798598446; x=1799203246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5xMAOKF2gVwtil9+Bd1WE2UgZquTRKyLbbNDP4afrgU=;
        b=MtdhAEyqltEAEFPUTJwNl2fDSZFM5GLii4OALX5IkdTyGuJmaJpxlqfd2nLB4sVyb9
         HEZmj76akb3FsjpBQLWyXDgtXThbC49zIuLxVA3ctNOvt8/PqK2dFyhFywv/p3gPtJbp
         OMc+7R7kWTzwZBoD22q+haOyvxthFq+6qouXaeiC6c0wJ6Sby0zw80n1l5tElHnIg+jx
         HIZ0xAP1KTxnLAf4mTdQ/KXEBwyow83iLJ28GsWEnNxR6UIWK7CDmyRBkfaIdy5uUcGZ
         RtcnBIJFNMuVaDvygoZlUa5JaXmE0A2Ptps8aa3trWdwJIw0UAlqlNn9Q00g01+MVc/H
         +QRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598446; x=1799203246;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5xMAOKF2gVwtil9+Bd1WE2UgZquTRKyLbbNDP4afrgU=;
        b=yGg7khMAkPsnPRy8nXvBp8v/qdQSq2RgeJrlViS67kqz6wD4FG2wV9ltLqrs6Z3Dad
         KgUaoD85ECWaAG3obpqldt7Xb1svIqBSyIdR5qzmu53FC8lQb8zzAVnAn8mgHIyf1AeH
         yzAvQhjUFpN8ElFroS6qPTXtqSpWWtQyBcZKIdTMEZ2ixBrx1LPdP+6AsMk8QWZI04ht
         BkHoJ3AmXGBydQ79b9CQuAPGQbNzQ/RVxUm/n5CdrUkMFzBWnX9lSVueF40AHy38H04D
         CNK8OdCShhPuNdz8kHKO16P1MEp24gL8/a9yNktzQ2+wspMHGyhtQzDtwNhg4RLmAbCD
         uOxQ==
X-Gm-Message-State: AB4q+uFnH0FRoh8gev/gTa4W3H2yhg74TTCM1Ma3kzVf+hAz3yBJzR78
	Lf0QBOOe3MHKV7aCCYWlxpiaRyI1n+gbKhdZjAPmrHzUdweybgQiAqpE
X-Gm-Gg: AZFdTZfXuiZAkLxwcvFXT2TO8nU3Oxr3bdNPkFBRQTYacP8TAJLyLBB6D/rYDevAQcC
	ZonDbJCbtNkYghsSszFhogC649hCahxzdYSRyyyXYXdiMiBLeRhrIZurdO2Oxk9FCS4JzWNSuD6
	r51e3v6Y3X01MlcZbJUB0LOAz02wodgLIGtOKZMJY7iV9fsZef8/Y1WAhkFd7UD51+FeT4GhRnH
	p/12IoaV+PkX8XPxqNmCGG8phOYXGf41tMlGn5+c2n32apeL7rakm0oFOC6jim80k4Qlr1fsANT
	iaA/CiKn+sWj/jKNJ4VkV8Qh7zJtY0Yd4L/PC+xVeypJIlJBCxzBV2YEU4A+yLdSsQ1Yb0s+BFH
	w+IXbpwyHBAgtJc7NRGS5hp/iJpjrJfnowe861ulI9/lHHdd8ZTJQpmdTQ2zxHp7w5q7j6PCVoo
	JLz/wmmFRPNLBKQpumC05FJCb5CipMb5nCFQu0LgvWpUfgbENcAVf7xJIQ2eIKJnbRUFhriNDEr
	ojyteay1lGwplgw7JLYFdgvvsv9gBWqIkCxG9J4uRdSH+GpcxkAlBLeStAASo6V4RqeMEg9mtu7
	+/68oHUqSU6gtod1VZHT/lo1cMtYy84GpL+y0cEyiFkE9+iFjN1eqwUEmEA1cW86ChTAjjJ5/mu
	LqIxZYiyFY57RxFZ6NOa0YwOZ9h8kUPtx05PhgOt7y1dd5kjm2uv+JrV+IQ5LgzDMzRcHan4iN1
	hyznHqKQg6swKR95nY3adDeW3GigPyGzITZIUFQlZ3iLMvb41+TWNXGEVrSqk=
X-Received: by 2002:a05:693c:23c9:b0:38d:74:dba3 with SMTP id 5a478bee46e88-38d0074dde9mr36875456eec.14.1798598445775;
        Tue, 29 Dec 2026 18:40:45 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm76313170eec.16.2026.12.29.18.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:40:45 -0800 (PST)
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
Subject: [PATCH net v2 0/3] net: dsa: mv88e6xxx: fixes for multiple CPU ports and LAG
Date: Tue, 29 Dec 2026 18:40:39 -0800
Message-ID: <20261230024042.78631-1-rosenp@gmail.com>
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

Patch 3 stops the driver from treating the trunk ID of an ATU entry that
was learned on a LAG as a port vector. Otherwise, frames for a static
address that replaces such an entry do not reach its port.

v2 was tested on a Linksys WRT3200ACM (88E6352, CPU ports 5 and 6), with a
device tree that describes both CPU ports. It ran OpenWrt with a 6.18
kernel and the driver changes backported, plus a debug print of the port
maps and ATU entries. That driver also has an OpenWrt patch that disables
ATU member violation interrupts. It was compared with the same driver
without the series:

                                              without     with
  1: IGMP reports received, of 20,
     conduit of port 6 down                         0       20
  2: broadcast + multicast frames received,
     of 50 + 50, conduit of port 6 up             200      100
  3: frames that reach the new port, of 20          0       20

The ATU entries of an address that was learned on a LAG with trunk ID 0,
after adding an ethtool discard rule for it on port 3:

  without     trunk ID 8
  with        port vector 0x8

Removing an address from a port leaves the entry alone if the address was
since learned on a LAG. When the conduit of port 6 is added to a bridged
bond, the maps of the user ports do not gain port 6. The bridge join then
crashed in an unrelated OpenWrt patch to the DSA core, so the state after
the failed join was not tested.

On net, the patches are only compile-tested. The cross-chip changes in
patch 2 were not tested, as I have no tree with several switches. Nothing
was tested on a Turris Omnia.

Claude Code (Claude Opus) was used to prepare these patches and their
messages. It also found the bug fixed by patch 3 by reading the code, and
ran the tests above on my hardware.

v2:
 - patch 1: correct the comment and message. The CPU destination is per
   port on the 6393X family, and the monitor destinations are separate
   settings. No functional change.
 - patch 2: also limit the cross-chip PVT entries of user ports on other
   switches to the CPU port that they are assigned to.
 - patch 2: do not let the bridge membership of a CPU port put it back
   into the map.
 - patch 2: leave the map of standalone ports alone, as it does not need
   a fix.
 - patch 3: also handle trunk entries when loading ethtool policy entries
   and when removing an address. Retitled.
v1: https://lore.kernel.org/netdev/20261225225030.435296-1-rosenp@gmail.com

Rosen Penev (3):
  net: dsa: mv88e6xxx: use the default CPU port as the CPU destination
  net: dsa: mv88e6xxx: only flood user ports to their own CPU port
  net: dsa: mv88e6xxx: do not treat a trunk ID in the ATU as a port
    vector

 drivers/net/dsa/mv88e6xxx/chip.c | 70 ++++++++++++++++++++++++++++----
 1 file changed, 62 insertions(+), 8 deletions(-)


base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.98.0

