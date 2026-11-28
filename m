Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884728;
	b=H5vuKr9Vz8yZB9uU59cK74Sq3JA6GuHydhfi9Zo/inGL4KEAEuU5UCTIRJ4rwwrY2C9V
	 W1bU5RZRlAMMYd1qfRbKYjpWesOnyf4mHTKYyhIvyDX6C3GRum6nAt3HrhHLRlCeJnF1c
	 XbsE/AxmmtpsGStJukPSIm1InvZWAAqi2cuNpHUfXRm4EECloPWeDXB0/yGOKf8Wdbpl/
	 ryaHyysi3We8lrR1CdOb4Sn1lEy3EV0M2sRfv0sSJi7aUpg67sOEDdpJOF2fzke5K61mq
	 NgT2ZggFPGM6uPR9CD+gn409vnXvzb0XCTvC0e1ud8qXC5P7uLgjYni5GVm5/hfo2YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hq9Q2ZEjxeSchaVa6XJLHjHDJ6LFM82ziN2wQ56C/ao=;
	b=JAkKF2l7otNReC+rmopAXLBF2agSAnXkuqRsdJRffBHONU4uYQxnK+aFH0orkvFzwDjh
	 1QHFWWQaoY40myR+QfP6xOjVIthTtu6+I61RDEbZpDKyvcXY+ZlnSVDZb0jpeYEGCm2vM
	 bHeliHuJEekIzFI56/lH4jIyw3dxvnaKh/Se9a1fxmQKi1S09+GZwZEFbVh4hToxp4mzD
	 HLG2ZBySOLSnTJOKdjAoNl7WGzmN3o5OA0r9wNpfKhxa8xUdl+5vzb3IFxQcMTOmI5PlL
	 6AYiawdlYm7kucNHcLHxab3lAO3lrMUi8La06BaVOSJ86yrAcejXTDU6gLLDC7qkh5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="W9J/8kQE";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13055606A6A4
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13055606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=W9J/8kQE
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c511c0e2826so1037480666b.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884726; x=1796489526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hq9Q2ZEjxeSchaVa6XJLHjHDJ6LFM82ziN2wQ56C/ao=;
        b=W9J/8kQEBwT5AiUhA2UxSuu9YqXD5+EIxiySYEjGqaIngC6XtantBVfLxbwG1QdCPz
         BY98zCX/XgJXCTM6ozUfdpEDUu7/3jtrv71l9rHI2HoAiuU0R21zovrBd+Uo9mXsk4Tq
         HBdw7pzIXmDpNuk84rM2sm52bjG/aJrrCpvMp1fwycXJd6wBRmhNE1fprsohrvs+ZZd8
         KCwluZ3o1DPCbo5facQkkhc8ahnPN5+EEfzNbtLYWwTZ2Onb4zU/FcK+swjTRpx4vc8I
         M6BGMHF2/TM4CrOBsf1M85pbIQhXCoq8v7/EaIqp8wzl+NNe/K+FCQDoAiifMQka3iVq
         II1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884726; x=1796489526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hq9Q2ZEjxeSchaVa6XJLHjHDJ6LFM82ziN2wQ56C/ao=;
        b=ICVj55P1lGyMEStFhFa1BUquY8dpKjMAFYnDMy5ugMJShszi4gCSpqR2lLV7asgGEN
         S7tQBc5R85nY+irWsapXVHN0xPh/n4XS6Zyz+wix7/Pfg34YNSTIaVQjhTs22x3PmToC
         aULjM6iFvSxyxhbrPXtGGTz9pVkQcjK/vZ3oiBUl/z7Gbu5BbaDUO/8QS8cJZumtZ1SL
         sVcEWiJXYEChHhz0BGfjVz/JQfjatBcMG/7R5+sksDoVFOcExMcodxcBKNzzH218wWiV
         x76YiRaGglCR4O8kfBU/HMv9TBwfd1brq7E6vL6meL3VXGF/y7TW8lFv2sJVOA5BwZdI
         tmfQ==
X-Forwarded-Encrypted: i=1; AL+hErGTNQSf149THCNIOXEKhu2GU8QVcivFOb55sDaKIdnFeRXVaSy8WnshfSb9yh0K8OthgOsmk8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/roa3mtc25hZFHauk4jwxuq+hKk11u0Pm9BEgM8Gq/l46DwJ2h
	n4u3Wzv6M3BL7/lE4nsTHot+pTDsJWPj0uUioQQXa5aoVtyOW+ivuTGnv0JdI3j+jg==
X-Gm-Gg: AZFdTZdPTN6E8sSOslLqFUwRwFK63z5VAG0GE/AyJV9j4KCg+ImU6QdlaefuNvNmfN8
	E9kzKbaqP6JAEqUAvIDBloVkTklQzxkPwbKNPaZxz+OFvyu3D1YbBK4Bd3CNMZANVK8aNhTMFM/
	vtA2wFTSssC5nZFEu3im9fl+e8kmoFySS4ZfJl2zhqn1c0YAb5j3KsgV4Ad2wK/x93UqDadrint
	wY+SEJQ+i0k9Rhmw3xkgx7t18bGnX+2l592BpXhmzuHDpUpH936JWZLh3+kcp5f440YhhBSBSf6
	EylXH8SaHJom33IO9pEHtHS0D1OGxn+mVVRrHAdOxuRZvulZiEVlUv39WsKRCaBNpfLRB9nkcva
	3iqGzS7yEaO7TM41gF6dKibVutCDbejPHRdCHwEzTQfh+rWk93j4GIkngZzKNbrhA2Dd93LPjEG
	mNczYhjG7kTuf+oQXEq5iY9U3beUmXIKp4KxE/3jPI/3hmbjQVjr73gONRaxaWLfTwlYaB8WGcG
	pAJHbUnraZDkijyZz/zU4lVGnpWE19wfPv2akEnbXBGfnls9e5txoVDU9ePgH8GZQfhKvpa1BLy
	GJ8YjczLfi3ZA3zDMK8bAEDz+cL4w5GDAiCCOU+H51JpbyqHkiT6+rycVyyadMblMC66vKOVZlK
	7PQCxypLjPEn5ES7mfgAhG28K+A30iIEoTBoKdTqVyPlNYVN5mhRbXygEdd8zVmDkKJSto6lnJQ
	WFj4ZP6OZxnUw3pvuTb3qjVhdoDCDqI5iOVbWdeMc/ZkJQABggvAdu/Uyf2hbYFGFKiIzKwBDWF
	HbLhRKJfS+YhdA9jDZ/UFI5KE4WvnKAtP5H+gZ6rdhH9sd2nBmd/Kw2Qo7nQqVgJ+3Dxz9dxr1j
	cTM0QbNfqmnoSQ==
X-Received: by 2002:a17:906:af85:b0:c3f:dce3:20c5 with SMTP id a640c23a62f3a-c513ac496d8mr1644986566b.44.1795884726407;
        Sat, 28 Nov 2026 08:52:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954627766b.36.2026.11.28.08.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:52:06 -0800 (PST)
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
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 4/6] net: dsa: do not hand a switch a bridge number above its limit
Date: Sat, 28 Nov 2026 17:52:03 +0100
Message-ID: <20261128165206.3248835-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128165206.3248835-1-julius@bairaktaris.de>
References: <20261128165206.3248835-1-julius@bairaktaris.de>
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

Bridge numbers are unique across all DSA trees, and each switch tells
dsa_bridge_num_get() the largest number it can use (max_num_bridges).
The limit is checked only when the bridge gets its number. A switch
that joins a bridge which another switch, with a larger limit, has
numbered already gets that number unchecked. With an mv88e6xxx tree
(limit up to 31) or an mxl862xx tree (48) beside a sja1105 or vsc73xx
tree (DSA_TAG_8021Q_MAX_NUM_BRIDGES, 7) and eight or more offloaded
bridges, the tag_8021q switch encodes number 9 in the three VBID bits of
its bridge VLAN (dsa_tag_8021q_bridge_vid()), so bridge 9 gets the VLAN
of bridge 1 and the two share a broadcast domain in the switch. An
mxl862xx tree beside an mv88e6xxx one with 32 or more bridges overflows
the device field of the DSA header in the same way.

Return 0 for a number beyond the limit in that case too. Refuse the
same in dsa_port_bridge_create() when the bridge is found in the tree,
where another switch of the tree may have numbered it beyond this
switch's limit, or not at all: an mv88e6xxx chip without a PVT has
max_num_bridges 0 and leaves the bridge at number 0, which a chip with
a PVT would take. The port is then bridged in software ("Range of
offloadable bridges exceeded"), as a port that joins a new bridge
beyond the limit already is.

Found by an LLM review (Claude), and reproduced in QEMU with dsa_loop.

Fixes: f5e165e72b29 ("net: dsa: track unique bridge numbers across all DSA switch trees")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/dsa/dsa.c  |  5 +++++
 net/dsa/port.c | 10 ++++++++++
 2 files changed, 15 insertions(+)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index 2771c34e840..1c2a29678ac 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -163,6 +163,11 @@ unsigned int dsa_bridge_num_get(const struct net_device *bridge_dev, int max)
 			return 0;
 
 		set_bit(bridge_num, &dsa_fwd_offloading_bridges);
+	} else if (bridge_num > max) {
+		/* A switch with a larger limit, maybe in another tree, numbered
+		 * this bridge already, beyond what this switch can encode
+		 */
+		return 0;
 	}
 
 	return bridge_num;
diff --git a/net/dsa/port.c b/net/dsa/port.c
index 997e68cd215..9cb441d16de 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -426,6 +426,16 @@ static int dsa_port_bridge_create(struct dsa_port *dp,
 
 	bridge = dsa_tree_bridge_find(ds->dst, br);
 	if (bridge) {
+		/* Another switch of the tree numbered the bridge beyond this
+		 * switch's limit, or left it without a number
+		 */
+		if (ds->max_num_bridges &&
+		    (!bridge->num || bridge->num > ds->max_num_bridges)) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Range of offloadable bridges exceeded");
+			return -EOPNOTSUPP;
+		}
+
 		refcount_inc(&bridge->refcount);
 		/* Pairs with the READ_ONCE() of the datapath */
 		smp_store_release(&dp->bridge, bridge);
-- 
2.53.0

