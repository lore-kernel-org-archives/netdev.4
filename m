Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528822;
	b=YJ8El8zQnE6XFq9NcgWvPl2qRTO83ji3wy7Qgb87/SXfKyHormq08mDfrOKhZrBgR34O
	 DSR7wuA1PiuUvH9kDuLlwIGhTwXa1D+4PyuT7MF14sCT9TNVg/BCeXavaynzTxu+2xL5X
	 QwqLcfESZkYRiqyKe6rDwowVYOuweJHMmnomZVqEz9qtWUy1W7Ozg4krRR1FTvosshJe2
	 F0w9LUg3D/DZiDY3JXaWTS0c1WgaswkSoYRmEYQ52WQ7KYcVi7MRMqeRhJ+vW/uD3X1A9
	 gRqnnSEy3RcuYtSDcp837LpqP6DuHXlMezglsD+YzUKdDs5xMw0jCI5TZSeD6JAwt/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OinnEA/xxoiL/3MORdHIwrUDFsSbX6m2qSrv0w6vFs8=;
	b=xuT8w+bRnH+MJnRfnN5JbyCyejvC3zk9ah13GQD747fMqKqDJ+FYLRw5whnEFe8n5xpT
	 0N0rIHm2c/QbtyBQqWNHRx8BKVQi5PfsCgsK5YclbbognkMFRwOIEToNmYUx64FpTkof/
	 AujpPYtWLKzPX8LM6ef4f4WYAQ2tH/4cfOGPmnbBKizpFdrOmsvENfi+GoPvaGYY5wZIX
	 LwLFMlIDzHX+QYCHUtEuC/j/GXwbPzG851SCGAamfo9DfMrl6cuddL3/qhe1/DHsD1g6o
	 WWOwTOIMjJjmMIHAWwU53TN3B+jGzDwdaCb9z2WaeIj/azjpJJDyUmp67VreVrskjDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6mKDM1W;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653D2606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 653D2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6mKDM1W
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f76bb5e893so49862995ad.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528822; x=1799133622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OinnEA/xxoiL/3MORdHIwrUDFsSbX6m2qSrv0w6vFs8=;
        b=T6mKDM1WBCQDZPVBgT9/2sTGnjzZVgB4WtuQLXBzHDp9U7xlhCi1ryzKz/H3jf2vj2
         YFj2py6XeZRjSjQsdP2Zr4OEztiipj1HoNQ1P9nCzCYqG4P13fkqJybIrLXKASMCxaTp
         sm761Wbzq1d0Zf552VTTwtjkbxHdcnTMurdBxCj2hbf3C6/rB5bXFRUMg6krhgKWAPhs
         LOZSktBPaFHH+g6hvWC3eD//O3DGGau5s9109yFdZjNCQHlUVUnj00wcc9vXKNXpuBCg
         OXCi4GiyPlTPAB+22U/3Pi8Jw0+PLUlkyAOLnMtaTw3XKB0oqinUfMPB71x2J+23PNia
         yHbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528822; x=1799133622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OinnEA/xxoiL/3MORdHIwrUDFsSbX6m2qSrv0w6vFs8=;
        b=bzum6IqyF7BoB8pHKEhFd22gFnOzSTB0qnQZW+JzNziIMiDFs5gLYvJxierphaiaDT
         oUwQnMlFP7QW9lGgCj+L4cxzmi8cQMIba1mhTIqEZWf3VLClEVBGbDZQwlslThLt37QW
         MHoD5ehVz8FsGF3twWgZ3Kj8Jo8yD1HR9Ifrz7I8s8Vre/zAsneA4Bv76uZJP8HSkFGB
         pi5ARbxu1N8LBnNSX/LDPks7YRNUCnJ7FmVHF7ft6Z6Xgs4h1c9mQ6O0ei7K9Ya/8JbL
         MfAfpQqE7Ev25/qgSo22gUws6uYAEjiRTMQpgaBh4DuuimoJvBJrw7UYyxe2yg1Kw6OA
         FzUA==
X-Forwarded-Encrypted: i=1; AL+hErFdh/aH9s7Ifd3rWdafZ8x0NZhbMf7DxnoTWBlJMSN8R4/l1pAcESbigoxe3nJThszPMjnBHuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDz1J5H7QqEqkW7mC6MjmMLMdFzB7IroOV+vsjNFnem8R8lglh
	PziUGXZ+x2ynYqndv01FZd3NebhwgFO/dCA7PoFrlGoIs2Fizveni/sY
X-Gm-Gg: AZFdTZfr2OX/6ul0URKHTDGQomfXgdGmehlTXW6TyR2FHpG602ZHVhIMyb1yOUt3zau
	AUnzGD791EUxu7xmQ07KWPtjN9M1b68wd7V46OkgEGuwjZNo5op6jcj5DtjJlIN2tIdTLGvvUPt
	f9COLvfa/CB+vVOCOQygn13z95v99xHpJ4Pp7JzEyk8j9XJEXxFQzocjWZapBpSGMzkyReH9FvD
	0+mMDJ1UaqfHafUlQHvO88HW/AzY89ORrJXw2zf8Idu2DuBQ5FXJhuOx3sUebn+yIlJGWggMljl
	MOfN6s4SV4aTDVbfUtHBFkb42HAujtCzgXXbyISwujGTMbiZKGa9tnlgmreaYLVzgktjiGkImKX
	fKSowoVj9RZrwhfzsKU/PQU6be16XZnulh1ZAD30TOeGQhyGdzIPRM2rrBjoyf867Fyomc7CSbI
	Hm3oJg1tzXk1GUd1Z1gmHPpdi5p7idOTq3hnG2a0YSnJ9K0x/D5YjQ8C8Xefpvblj2RwB5mbV4k
	E9F2C4yRUzH1Xa72YrWW4Zsqha9zWL8CpMMsRTiTMyiQz1QDcYUb3ZGT8KY3GPYH/Ikbp6vwCyF
	1ESgt/87M2EWiREa60dzJ0v/EVY1VnoIsbGT/4+RZgNZtzK3PNPXSLM73Eyac6X9Rw==
X-Received: by 2002:a17:902:d4c3:b0:2f7:296e:9fd8 with SMTP id d9443c01a7336-2f77238452dmr191937325ad.48.1798528821628;
        Mon, 28 Dec 2026 23:20:21 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm82071825ad.15.2026.12.28.23.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:21 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>
Subject: [PATCH net 0/3] net: fix double free of shared conntrack extensions
Date: Tue, 29 Dec 2026 16:20:10 +0900
Message-ID: <20261229072014.143-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

All three patches fix the same mistake as commit 3b06e1686f15 ("macvlan:
drop the conntrack entry of source-mode clones to fix a double free") and
commit 81da8512a8c6 ("macsec: drop the conntrack entry of delivered clones
to fix a double free"): several packets share an unconfirmed conntrack
entry, are received on different CPUs, and the extension area of the entry
is freed twice. An unprivileged user can trigger each of them in a user and
network namespace.

Patch 1: clones that a VXLAN device sends to several local remotes. It also
stops the conntrack state and the mark of a packet from crossing into
another network namespace.

Patch 2: ICMP errors that VXLAN and GENEVE build for a flooded packet that
is too big. With it, a stateful firewall also recognizes these errors.

Patch 3: packets that a qdisc duplicated or split on the loopback device.

Patch 3 also covers the case of "netfilter: nf_dup_netdev: fix double free
of shared conntrack extensions", which I sent to netfilter-devel, but only
when the duplicate goes to the loopback device.

The reproducers are not posted here, I send them to the maintainers
separately.

The bugs were found, and the fixes were written, with the help of an AI
assistant (Claude).

Minjun Choi (3):
  vxlan: drop the skb state when the encapsulation is bypassed
  tunnels: drop the conntrack entry of the packet from PMTU replies
  loopback: drop unconfirmed conntrack entries

 drivers/net/loopback.c         | 17 +++++++++++++++++
 drivers/net/vxlan/vxlan_core.c |  6 ++++++
 net/ipv4/ip_tunnel_core.c      |  2 ++
 3 files changed, 25 insertions(+)

-- 
2.43.0

