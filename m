Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551595;
	b=zyMUVJymIAfhUXFc3Tr//Psb4bQ9Ps+SyQvigj6ko//OM1TbXa6c48EEmcBkT/J1g+/w
	 hYrKcdVoy6fiezNkUEjs/4q97tLAicjrlT5GyR8FbXHdEQaOa30xl4eNsPCi/4bP0pKIy
	 06K61Nfc+FCbkbTZJos+yuobX953zTVGCOUsQO+yGCiiLusBwVjC3oPr1t3ttdO6y3V83
	 TS4SKOlH5fFrZawZEw7T4GxHd9dxL6H6KoxpYBg/xEknQIxNJgd2Kxm2SALrDeY6o1PT0
	 SVIQjpA2zEUHZ0zlVF0MYOOjvzDI2hhWZxjeCJbtKVhyfRaKrcsHKQLjoVR9c0SBD8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wS8L2DiBeM4GcsSyhzq7dcOvW/dkMTslzSjmcDD6jxo=;
	b=Pyrdj2RrDI82A6fnAOdIQNwUZZQNNpmac5kGu7xv67u8lXVm/FMAtXrQV3wUXyCSNHEn
	 oWvuHVR3fayuLK5lv30yPQVrHXIrhLZnRihSsmhJ6MjPK1NP/lpnEDJXc84hLHx+syMSo
	 vHwwnP/G/CI3aPiK9h6eumXxRSEoQ3F7OcAcd6pXp4HwiOE8Fd2DbCHekniqFrVJWGvJY
	 zO3oyu2YVbnYOKWXdmBVjRXUHmGsWOhIy8XYXMeBWzdPMIPNwadfReYy59Pmv+kn/IfRA
	 d+T2dxAnqv1NpRy7ijPBnW5WgpnZlwdOZjiY0nRiE08Mm20QDplg+v/OeHndqkyt2iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rwrTKGma;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6024606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6024606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rwrTKGma
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso2822307a12.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551593; x=1797156393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wS8L2DiBeM4GcsSyhzq7dcOvW/dkMTslzSjmcDD6jxo=;
        b=rwrTKGma7kvtJ22v/Tf3jvNecKwrSvsvIgD2Vxk60URJzgV2u/4sF7YqdFR7DBkpOR
         h5MzoaID37hNH0XQVlK208N/vhr4YNJosn4wmegiyio84jklNgM/+mXMuugfleTpsB/X
         b8DnMKTq+RCujyFMg8qftEVd9xaHEgbPpXW9sMpxav7Rcz1Hy54vhax5/DibE6hRBSFm
         +p2bHjKmLFCzcln2r9Q3FkEt+VSE7k+lOvZ8AMbePenBOMBbvx2EnL6SYix5CboXtTQL
         DFJBEwKZX5VsBp1OYxAePzNxWO69AgnVZg10KmF8Nj7xNFAMTdR/ordQnNXndPbTHNlA
         oE1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551593; x=1797156393;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wS8L2DiBeM4GcsSyhzq7dcOvW/dkMTslzSjmcDD6jxo=;
        b=TAW94ACoT461JvWmyNNiiusOHEVf9FpaxL17L1PL4aVdrYIveIcJkO0bA1YfwdARJ9
         YcdyVUme7j0T37kXCX2xfUrpJy8bgbHzO16zbg3Hka9SIegndw2OKH4nYKhfNhPjV5x4
         bUcSekEsFWspObZrnRZCCRP+63I/IWpO8z7Yb2e+99+LnKbvF1DAGewzAZH7xXtGWLQE
         XKq0E69HwDnP5iAbf9SKJkwjwnq2WG5Oy7H8/F4b+r6ENZYkb0DbX+j5tJAXgSe9Cwsz
         2yy6FUiGVDtYwz7yat0SWYvZNq2KmMar8PXN2hEz7QHLQ+ezYzsxcpCIXMIgxTCdRmFN
         Auqg==
X-Forwarded-Encrypted: i=1; AL+hErGrF4pwVf/a6LQvdMJ3DDR/H21Cm153RZFiVy+nasaoDkBvYUUeVPrA7uO2ra6hBYL/lZaYrm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu1fHrYXv7Sro+e124+PGMiMviYP+487jG+/gG5MRqNSBrN6Wo
	gDvc5wP+bQpKX54csT3GrUtF1cnEKgl6U6lp3FRgupGSTulsnEm6IXzGLAeOUU3Maw==
X-Gm-Gg: AZFdTZcZ/hTXinsMvxxg6aBjD3dMT8d8Qip2QtJYY4+Li0I8rZqnkQpKk3Qz7bLQ4pE
	9ioCxLKQmUXOztCPosXQB5lDmzCUWmTUSnXUHkSYH+zLv4b5AvpXnrFAadQPJWCL5K9SYvX7rHq
	37M+6XtL3kiuKIKN9YGhpmrViL9lA1UqBIFWEqViQOm/a00eOX5YDvw/sb0ao/D2t/MaNlTqMG3
	6XbBH2x0AR7oD3CkR/LW+uj8/1u3b2P7TohEalqm1gBa6x9TubwtvLTnmG35HiKO2PXHapDuboR
	6E7PCYdrqoBAMtmr9/3mjH6pMj2hd7Nvvu316z2UFz7mN6JA/DswALw3bzkKnV6t16IOk4fWvdw
	ruetcseWXKarYfCNEttMJQZitOrufck3WK7BcU442tpIRF76ybIUwaQL4IRefs65O844NDeSQVS
	EhMC+sdnJhWbfN58AP4vu1gR6OnAw7gjKS/XCGt/wSTHXDcgGVbVtau7FpOMlg43SyvRs/gBuL4
	8zpjb7VIPbjnfnt3uePU2R0JIx140QNu2Tw0b8H0eyMzKzTjEcWkJZB/62l0Sp8pwJ98Mn0rFxR
	xNes6Q+ghImkxs6vDkftLnng4pqtUJ3qzFFNYWGagtHwoSv/rs0KehBbum3hvU6gTive+6KJhiN
	MH6tvNG8qtnIug+3F7lLyZ6xTS4ONGV01Qhyci5nv0Vaw/gwXDEupNAAic2EFH4GWTUAUUo6T4Z
	L7dbno/NmGQxpdo1s83WmpLLB3AT7cCqZ0qxxaUcFrHWeeahZvRHd2hUjWIbds0y5MrZopFYZgJ
	nzcEJx9DFPGh6JglkRWFiKkfYCI2K+F2My8QVgnkrgX1t8jZU+FMPdHoyoYW8GFS3iPKzEdcCJI
	+4Ygqvh+5anlqgK/oVNOddgTiVG6pGgRws0AqjZb2el1tbccbkS9ei7+BU3D1+5t
X-Received: by 2002:a05:6402:13d2:b0:6ba:7eb0:a289 with SMTP id 4fb4d7f45d1cf-6bcc13563ebmr3962851a12.12.1796551593225;
        Sun, 06 Dec 2026 02:06:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3805a6sm325708966b.28.2026.12.06.02.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	alvin.sipraga@analog.com,
	linusw@kernel.org,
	florian.fainelli@broadcom.com,
	paweldembicki@gmail.com,
	tobias@waldekranz.com,
	daniel@makrotopia.org,
	linux@armlinux.org.uk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/6] net: dsa: offload_fwd_mark on unbridged ports, bridge numbers across switches
Date: Sun,  6 Dec 2026 11:06:31 +0100
Message-ID: <20261206100631.1490006-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.2b0286434221c@google.com>
References: <20261128165206.3248835-1-julius@bairaktaris.de> <willemb.2b0286434221c@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

willemb@google.com wrote:
> However, the series is NOT ready to merge: [...] and bundling of two
> unrelated DSA topics targeting post-rc4 net.

The two topics are now separate. Patches 1-3 are superseded by "net: dsa:
FDB events and tagging after a port left its bridge", whose v4 has the
RCU free, one read of dp->bridge and the bridge number check in all
three taggers:
https://lore.kernel.org/all/20261206092438.95580-1-julius@bairaktaris.de/
Patches 4-6 are in v2 of "net: dsa: bridge numbers across switches":
https://lore.kernel.org/all/20261206100504.1409651-1-julius@bairaktaris.de/

On 2/6:
> bypassing sja1105_is_link_local(skb) in both sja1105_xmit() [...] and
> sja1110_xmit()

In that v4, sja1105_xmit() and sja1110_xmit() take the bridge path only
for a marked frame on a port in a bridge with a number; every other
frame reaches the link-local and control-header handling as before.

On 3/6:
> it fails to check bridge->tx_fwd_offload (or bridge->num != 0)

It checks bridge->num. tx_fwd_offload is shared by the switches of the
tree and written by each join, so it does not tell whether this port's
switch forwards for the bridge. The bridge marks frames for a port only
after switchdev_bridge_port_offload(), which runs once the switch has
mapped the bridge, so the join window is reached only by a stale mark.

> Clearing skb->offload_fwd_mark on egress redirect [...] fixes the root
> cause rather than only standalone targets.

Clearing it in act_mirred or nft breaks ingress shaping through ifb on a
bridged switch port: ifb hands the redirected frame back to the port it
came from, and the bridge needs the mark there to skip the ports the
switch has already forwarded it to. The redirect into a port of a
numbered bridge stays open, and the v4 3/3 message says so.

On 4/6 and 6/6:
> Fixing dsa_bridge_num_find() to check `if (bridge && bridge->num)`
> fixes both Patch 4/6 and Patch 6/6.

Patch 1 of the bridge-number v2 does that, with Fixes: d3eed0e57d5d,
which patch 4 there now cites too.

> dsa_tree_list and dst->ports are mutated under dsa2_mutex without
> rtnl_lock()

Patch 7 there takes rtnl_lock() around those changes and around the
registration of the switch notifiers, inside dsa2_mutex, the order the
drivers' setup already uses.

Julius
