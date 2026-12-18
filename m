Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589381;
	b=yROgGr3Nr9vXwIAGyblxVePQvoglAV781AQNB8c9ZohKrJsZsUs5LlV5BIYo936Do8mB
	 qPqLy6E9JrvDo1QGNmT5/0s6n4NuI66+avfY27Zb2E4UvOt4C24AjmuA/b1Gu3ihERjvw
	 zgCNlpdDyK457JITNm/cvlHgYzIqY/9/RQC8DcYRF/ZNyZmJ/UxuJONmxrLi8kAC5k+88
	 5BrXbdoHvESUJ4s1EvBz6NA50K4kLJ47aekifzalU5StHZoHwcrUeyZ/GC9kvLRXFG6ug
	 XU2YWC3OvlIMW73AnpuBZzmpcCu3bjOTv46fETTdSbJwDZDgzcSy7qrs64eIUpObqyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pTgu8uUbZkXeADKEE9OBq4don55Vwn9/Snm++gz0ymc=;
	b=ImwLBotv0XzqhNU+Gkj9WICJjU64jwaGABb7uW6/D62OIkuc0q4UhnFe1D5G/eLduAki
	 znkqxmD3RPXA2Oxx4cc+X33XVSgl0Pl23U1/t3/TyxqLmZk2uYCSEcvuk8UIEYiSs9L3I
	 qHtJUibD980YzS3513ja1JdVZ/5UoZE3pnnRNokY9Varytss9h4TvOkZkaH0k21yEw3He
	 D4vhjakUcfgnw/KjKfAjSabjHBa6kJl6QAjVh03gVQcpRVpMjZk0qsxClJEIfwZyEb18j
	 adkUzrxI3Co4IBlCPMsk/HDtTVMlLQtjwgziME97Zb8tIFj/4LBXNntd7fWwN4lq/zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Cgymmx51;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F23606A337
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F23606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Cgymmx51
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso2523292a12.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589379; x=1798194179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTgu8uUbZkXeADKEE9OBq4don55Vwn9/Snm++gz0ymc=;
        b=Cgymmx51Z7mq/rouhrrS4cwaLFtr17G4C53IuE7ueknTQPNSiPRsoM+FPOpyWycXTp
         +gpEwr1pYqU4B7JybLEH911SpNijrYn8BvgqetDby6iytmChzAXmlYtNGM/GUkoAPk9h
         O5Mo/ZZOtsVf9AAEdXwboW6kcegAF7X9aBUr7A8bdKFDhwZ2tebC+LEHEuL3a1QJVxKv
         3yxWBZQx7vTfAciW5f2BXwqw3amGGy4esIWbxa2pMZuZLnTX9I4PdtH7bA2RTWgkSlAm
         GP/23GWSKAIpHgWhrTaNsAnAXNBgM7Yfa9uAnezbukeOtYZXOVhzWWembuanJy9BjSjS
         5HyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589379; x=1798194179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTgu8uUbZkXeADKEE9OBq4don55Vwn9/Snm++gz0ymc=;
        b=j3jX0+uH18DwBCdfBpGkPf3UDvfrICRLvNgiHF/5eCuTnFJoA99TtvOPqF7U0gOAt3
         ULas0ZQbkw3kLiomWI8uN5g1BZhMPGC96mLQzB7Ub6ttpvI8QYD2etRXoWB+cyTR6epD
         YjrtGXZNbwbmWrCSrMtCdPIE9NztRDKe3Kb6kO1iIV6gKWGvh0gDHWqsXfb2eCL6o6Mx
         8Z1mSo0Jw7qj058cAft8s2neCC9mT5E0YuDyjfLc4MAriGIKjoi5z+yDzU3h+RiGVbxO
         aomha80+Fwb8WhpQcI3JLdaqHOMR6N2zZgYW/yxMOgWhWOLuqDCJzi5fD37AXdcYNjzk
         vwMA==
X-Forwarded-Encrypted: i=1; AL+hErG1EmeZevtJZ+Ftk4+0U60Qolvn0eMcaZj8G7OpL5n+FvY2F+O6Zqts2el3+uNj5V2vCdz9chs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+1ykEHuQlenjcVEz/4c5ufsdM5zMpiZpSEn/3tDH3ueLxZZB0
	VNdlT6Ar356znzXHuFnQAJHZ8JZODbG+g9Kk7Vs775wY/2qmEdKoGBXUDazaAqOFrA==
X-Gm-Gg: AZFdTZdmCSOoZBy4zGoehEJBIkaJODcl+EdPiWjK1gKA8nI3X+WeEauYsmLyZkAP8gY
	azxTyVr6noKJFkiWi/+WMPZ76jyOSgE2nC0TsuAnzVKPpU9u9A6pnIKlGvfAHuVqSf1eI2BC8if
	KBAXbuns1WVOo+Y71YMjqVbgolVSTVlNK8ogPOkorADkTt/zbXNIDDt7SH8mzNN39KkyzQ48xLw
	AGPlgJxicLCWVnkUKOguVJWxfNoIpLkmySTZDgQnVWoFZhY6VrYr4YYSAJA2u++qYvOcQWBIDyf
	rSV/McceJV4QpZOKWDzOMilDNmCh+qT/uNjs7PkMMz/c9+CEch2UMLJioA2qg5oAf9pcFzMvqph
	B0Cudznk09XPSezvTWtv8JUGkEUgpGB4HLmS4TzO8BxxiaAvEq6jt+v+p8j0srFlvQbrjttff/1
	xIXoWtBlgmC6zX4D6VErDlvkqsy0mB6S+hm5PpY8QlcOIj0U3znqsoU/VIzZs82Q1TIlCNk1keP
	1oxuwsMXcIggLQY6OlRyc8p0pTuPKdJBSL4iscbO+K+P1W2TgHn5Mt321hDq4j9d/37yPU47ZYg
	40j6ZIAdY+eQn2rOm7/9mvCRJHsLAHVYkbLy3+r1wyAxGGJfb7Qd8utuprES/9LBWYb3c9qvVTr
	oz9dQeifE/M2ZItmXWOOHe3BIc/0JHHRojbWMZ/bZvieGZBKda45V32Ra953Fc/gKbkwj0rChV7
	7OyDc0pxQDYRdfjnLglvKsQIL4a+tBB73/WkGHfvTizGzGJcFmiVdRZEoUZoENhSN/HE6XCZVYO
	C3CCEZ+dnVtumvONW5g0nFpoC6285WkUuB4BLtGqe32qB4hhfflSc7VBiYduWW45fsk8VzB9A3H
	rVabdOc4b3ZL/seBuN9emndHMXfRLvcs0pHCJFMC2Gr5RURdWP0CwxAGtw==
X-Received: by 2002:a05:6402:3514:b0:6ba:3738:aa76 with SMTP id 4fb4d7f45d1cf-6cb3576d1a2mr2942346a12.28.1797589379106;
        Fri, 18 Dec 2026 02:22:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm1587666a12.11.2026.12.18.02.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v4 0/2] net: dsa: tag_8021q: undo failed VLAN adds and a failed register
Date: Fri, 18 Dec 2026 11:22:56 +0100
Message-ID: <20261218102258.3270851-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

dsa_tag_8021q_register() leaves ds->tag_8021q_ctx pointing at a freed
context when setting up a port fails, and keeps the VLANs of the ports
set up before that one. Patch 2 fixes this.

dsa_switch_tag_8021q_vlan_add() returns on the first error without
undoing the ports of the switch it already programmed, also when a
bridge join fails. Patch 1 adds the VLAN to the CPU and DSA ports
before the user port and undoes them on an error, for every caller;
patch 2 relies on it.

The register bug was found by an LLM review (Claude), the rest by the
reviews of v1 and v2. They were reproduced in QEMU (x86_64, KASAN) with
dsa_loop given the tag_8021q ops and test-only error injection. v4
changes comments and the message of patch 1 only, the code is v3's.
With v3 on net-next 82560a7ce5dd, 3 runs per case, all pass:

- setup of port 2 fails: the write to dsa/tagging fails and rmmod is
  clean (without the series, on net 6902a2bb708, an oops in
  dsa_switch_tag_8021q_vlan_del());
- register fails at the CPU-port add for user port 1: every VLAN the
  driver added is deleted again;
- a bridge join fails at the CPU-port add of the bridge VLAN: no VLAN
  is left behind, and the user port is not touched, so its PVID stays
  its standalone VLAN.

Changes in v4:
- Patch 1: the comments in dsa_switch_tag_8021q_vlan_add() and
  dsa_switch_tag_8021q_vlan_del() and the message say what the order
  covers: the ports of one switch; switches notified before the failing
  one keep the VLAN, which dsa_tree_notify() and dsa_broadcast() do not
  undo. The delete comment no longer calls the CPU and DSA port walk
  reversed (Sashiko).
- Rebased onto net-next d3b2e59b37b1.
- v3: https://lore.kernel.org/netdev/20261212155523.2509590-1-julius@bairaktaris.de/

Changes in v3:
- Patch 1: CPU and DSA ports first, user port last, so that a failure
  never deletes the VLAN from the user port, whose earlier PVID sja1105
  and vsc73xx do not restore (Sashiko).
- Patch 2: message says the failing port leaves nothing behind on its
  own switch.
- net-next instead of net, without Fixes tags.
- v2: https://lore.kernel.org/netdev/20261206083139.1730290-1-julius@bairaktaris.de/

Changes in v2:
- New patch 1: undo the partial add in dsa_switch_tag_8021q_vlan_add()
  (Sashiko, Willem de Bruijn).
- Patch 2: err_free comment corrected, mt7628 named (Sashiko).
- v1: https://lore.kernel.org/netdev/20261128185520.852955-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.


Julius Bairaktaris (2):
  net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
  net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register()
    fails

 net/dsa/tag_8021q.c | 67 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 48 insertions(+), 19 deletions(-)


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.0

