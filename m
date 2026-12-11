Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020650;
	b=pUsauZw5HutzSw+/+ohLcCGoUXYMRv8aintDFtQsVEkRV7YFLBDYl7eJdYXJq3V5rmVb
	 F18/QgZ719XgIZybEN+WK/sY6pG0RitlfczisJ1Z92sSYFkh0WoI81FwiNbaXaLU5F+U7
	 WlqcKsVm6Og1jctZIa+iRxwq04NV1yZSetWqB3oVC4ngE+pc6gx8FhsBTc2y0udARfqig
	 fvU//zDbGxLtjrTYqBvXlq0iNdLsOkPjHALbqFpXk6X6tVIpES+sz1XTXeRAQ4QrTYDmo
	 p9Dh+Q3UcH/Zz/hQHFQcqngcCZAMHQtBaiDrkExms8bO0LUynJDYlTCBYEIU8wNvz3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ckiNK4MzrqlIL0fCYUC0sLGXsF8nUiHm2nwwHrNjbpM=;
	b=Quxr/F91+pIXnQjuNkeMslz0wUEQn9mTfV+nv6z9sqAUzbfrDrzy6VVVOk2IS5oc61ds
	 N8Dtvs1Vn4UmAGmRsX0oB8Jk2sSde/PhVtls60yoUbE9jhla1cRvaiJK9UPR0tBiYWGOX
	 VX9dEJ6eLtOpGpOG+o8rKOiXGyhFcrq3A0634nICrHzZwe7q9sV16WPSIY4dsfgBtTNmO
	 JGCYk+QVg5dDh2XxZReZOWgsknDvNS8BEhMA+bpLXBuv3fE2LQRmgK04s9WaO5zdqJNf4
	 8NxKLJDSKkLwqc3ULin98Sb4DyLmpvCMS1xahrse9q0/PgdgvsoettXEPrCjGAFVP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aB6qSK2h;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B9D606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 20:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aB6qSK2h
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so923152a91.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020649; x=1797625449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ckiNK4MzrqlIL0fCYUC0sLGXsF8nUiHm2nwwHrNjbpM=;
        b=aB6qSK2he5rYZI665wS/dNXkI9TkPvMGz3kgSgYFy6wr/deD59UJ8t7gj0GSrRqwig
         XFIbbDvI7EFspjwJk9d3L+n8nRjpoplywrhMjyCv3VjJRjICW64JN3YVoeaG1NgL1nfW
         /CRagnVHVxmRZxmCy0l4I5ITlIqUf3Lr8rILdPrKrlJv054Ljl4TlskAh+Cf0tplL8SP
         bKYbfxFhHbhUpF+CdAcZ2PQ8taXO4DvDU0LAf2hFdQ4W1so1WskJ+Cv8buANOXBkQ6Ve
         mZcDXwOjHXXSnDVs/Whunj7f6Nj8E55hHebsbVUWkWHjiADcfW/StZ/En9PO30DQks7v
         O8Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020649; x=1797625449;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ckiNK4MzrqlIL0fCYUC0sLGXsF8nUiHm2nwwHrNjbpM=;
        b=zmoM6HNpJu/pKLUDtsQDZjOcsj8DDQdgpQZg22D96hCtFNKXdnHaE3oD8kikoKYHgm
         /tPTE66gVx08Rpts5cB5x91B7urVQmJ0ZEVX4otB2NSzr8zXy71L13P/q4C2xtU3++zR
         0IrZNtbKaAhEkgtVWPdKc/VTzyUmo8iODN1xCGDT8moS+L72m/ISQcpy70aOLUDeyn6u
         /T2scSrTxqfhhF1d5sPfuNYwSKrzoLhtDxrADaZ9R0Dpzx1HcgZ4o9862IjpFNBF/BYh
         56fqlVW9fWFQaf+GfyMxWYgtKPG8Wg6fWlkiuunufCK5wg6JteY0PC7g4+ZaJPdAk60D
         Asjg==
X-Gm-Message-State: AB4q+uHWmLtAVI02dArJO87CD7Sxw4pxAiZAuU5JiTM/LlNNcoNFWJ1I
	3nv3aOiqHV9jNakXyzjjhO1X7FQl/aJ8mEGxtAfJFNQkqzlBnnvEadWB0q0NIw==
X-Gm-Gg: AZFdTZfVLWA+TBOno0+iBim/c0We2Qk2PnHq8tfzeOSSywMscadyFJPuSvSpdB4d2Cp
	llij6weYJEEzl+8RvoHGQSR8yFZJysqOn0Y2+EwXvpXCIksUa50bo6FqvBVMZYidDuF/90PNZQQ
	NxRO1QpGrKCADbK0c3xdc1JpbERCeh6oRlkxbU1ibzh5Dvaf9Vt88p5Uy9y6GJixaVMLDs20yZc
	IyyIwAJfElsAfmZxUYtY5RM5teCazIgaehl4lx60MlvVM3q4w02LyvV5kMl0uSEI8QlKEDi/Dmz
	WdetKO7R7ib34M6o+aK1CvgxlbXlFPo12T3s6HVvJFaTAp5NwnwGf65KqckNAoqF8/GeW/XVBTq
	db/gba2MRdkSIc4aC64hpCx7unXrePX6GPD8SU3Mfo/9kk6AKBv67Y/Or8NKO2kTiUQao1cfLvZ
	K/PYrV+1RxITlxphutcF5fqNtCtpt1z1fLu8FbDIE7/BLvjzoOyI0jYcfJlhC9ufHvHQvtzz/+f
	DnZ3jeLsgegLtzxkOxcbxiedjaJBgF2wbQf4KoWoqo0ssGwowFkjeB/yWzG6+sEr9lN5nxybI9O
	j8JSVVwZWEq72cZDv0TMeT1IMXzB+mTzU7gNl2lZYTX/oMwvHTKPMb32
X-Received: by 2002:a17:90b:2d04:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b8ba6c4e1emr3372768a91.13.1797020649007;
        Fri, 11 Dec 2026 12:24:09 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm5059287a91.12.2026.12.11.12.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:24:08 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v8 0/2] net: dsa: motorcomm: Add limited ACL flow statistics support
Date: Sat, 12 Dec 2026 04:23:58 +0800
Message-ID: <20261211202402.1381466-1-mmyangfl@gmail.com>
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

This series uses the yt921x hardware flow counters to implement
.cls_flower_stats(). A counter in packet mode is assigned to skip_sw rules
that cannot drop frames. skip_sw rules whose stats request cannot be met
are rejected, and non-skip_sw rules never get a counter.

v8:
 - reuse counter for shared TC blocks
v7: https://lore.kernel.org/r/20261208190947.629582-1-mmyangfl@gmail.com
 - do not assign counter for non-skip_sw rules at all
 - rewording
v6: https://lore.kernel.org/r/20261205053825.3798821-1-mmyangfl@gmail.com
 - fix extack message for double counting case
v5: https://lore.kernel.org/r/20261203175220.3567678-1-mmyangfl@gmail.com
 - warn unsatisfiable stats for non-skip_sw rules via extack
 - emit warnings only after every fallible step
v4: https://lore.kernel.org/r/20261202140644.3402265-1-mmyangfl@gmail.com
 - do not accept DELAYED stats and do not assign counter when DISABLED
v3: https://lore.kernel.org/r/20261130164502.1863422-1-mmyangfl@gmail.com
 - reword commit message
 - fix configuration checks
v2: https://lore.kernel.org/r/20261128031905.1355254-1-mmyangfl@gmail.com
 - do not assign counter for police rules
 - reject explicit delay request
 - update lastused only when the counter changes
v1: https://lore.kernel.org/r/20261126060127.185631-1-mmyangfl@gmail.com

David Yang (2):
  net: dsa: motorcomm: Refactor yt921x_acl_find
  net: dsa: motorcomm: Add limited ACL flow statistics support

 drivers/net/dsa/motorcomm/chip.c |   1 +
 drivers/net/dsa/motorcomm/chip.h |   4 +
 drivers/net/dsa/motorcomm/tc.c   | 202 +++++++++++++++++++++++++++++--
 drivers/net/dsa/motorcomm/tc.h   |  17 ++-
 4 files changed, 212 insertions(+), 12 deletions(-)

-- 
2.53.0

