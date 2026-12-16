Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445481;
	b=fA41duTYpGNpbUT0gr+Zp3SUnJIxoWCOXEaKjvB9UL0CBJnR79YvPA7E3ty18k50l/bQ
	 FmwkAc8Ne6i7L8rjniG+rzDROLT93lqlrvMbeszDS2JS1OZvOKMQOtIwbhT+ahsgJi+l5
	 q8rsawNZqOT1Oge5AcEuA4DLgis/dvsqfx1PSUsOv/Jj2TFPSSlTGLpK/1O+JuFxHH1PL
	 S2bhrOJIVbmI97enqVLD7FiF9mmMAhIAlZSPAj0PhL9Gz0N8RgvFbeGDl5zgQV2ShTL4g
	 3Fhjeal2NMCxahYSuD4v117QExv1ReCWeaz4E0YsxYW7b2Jn/3VYWuuEjSY/rvhjTNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NsDhjOQhglcXCZdh4MhRbSGgbAb7EQVg3f64z2CsFeg=;
	b=2EaDpDb+WQFc9uTg1+n+CoAksPwtg/y/ToWJlVXukM8ZgwvrOZ/H6dJJgtNaWt0vP3L1
	 HOHSkVi1Kfcow0kUWFPsMQzYItXSUz/wfMkEHOa1Z495C+a83XZpuQZqR22c94vgcOz9m
	 d+sRzyYligFHPlhVRzLUYQeTj3i4ZiYrmeKUbszNBzHJ8H071OapMPSkallYXseQTuge/
	 69BB4E4LWLRbS5pYPongyh7r/yNz1hRIXZGM5rX2Gepa8VgYKL5GkW5GH5l2s4XqbcHmH
	 CC92S9DVagKpTG/uImfPiHw3hl52gYv8TU5OiOd2yKXn5E7xJ2IPVgtR5FHAmwd6wfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClxRlPjJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FC1606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClxRlPjJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ECF41F00936;
	Wed, 16 Dec 2026 18:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445481;
	bh=NsDhjOQhglcXCZdh4MhRbSGgbAb7EQVg3f64z2CsFeg=;
	h=From:To:Cc:Subject:Date;
	b=ClxRlPjJ6DzXW7tK/R3EPINm/2BcK42k6ulihr50X8K20j5WPh09LlZggcsaKHf35
	 X0OTSrQpk/ksyqAVBQkdxnMBFeSxFUnRqzflw8ArS+hmIDuhVPe2LaTb93URen3I+4
	 TQ7y2ZAGeRzqh2iHcQqNdWrDjLAtVP//+XC/TiiWOoqQU6U9fdcQEIceY/26LC9dod
	 PB/Ka5SaTEpm+E1m+HCPTgNGze8QK8igJnroyLSAlEPtf3qsn4WJqUEYuHG7KJPiE0
	 kPGjR/TOSyEIvFlPII69oDuqQrdH4YlZcB12giPzS9VGm4Yh8kakddjepJWlGtfZuB
	 NQuUWby+Kewmg==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>
Subject: [PATCH net 0/2] ipv4: do not let RTM_GETROUTE replies carry a stale skb->dev
Date: Wed, 16 Dec 2026 19:24:34 +0100
Message-ID: <20261216182437.466120-1-edumazet@kernel.org>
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

RTM_GETROUTE requests with RTA_IIF store the input device in skb->dev,
without holding a reference on it. Two paths then hand an skb still
carrying this pointer to rtnl_unicast() after the RCU section has
ended. netlink_unicast() runs the socket filter of the receiver, which
can dereference skb->dev (SKF_AD_IFINDEX, SKF_AD_HATYPE,
__sk_buff->ifindex) after the device has been freed.

Patch 1 fixes the reply sent by inet_rtm_getroute(), as reported by
Manas.

Patch 2 fixes the copy of the request that ipmr_get_route() queues on
an unresolved MFC entry, for up to ten seconds. This one was found by
an AI coding assistant during code review while looking at the first
report, and was not triggered.

The two patches are independent.

Eric Dumazet (2):
  ipv4: do not leak RCU protected skb->dev in inet_rtm_getroute()
  ipmr: do not keep skb->dev in queued netlink route queries

 net/ipv4/ipmr.c  | 8 +++++++-
 net/ipv4/route.c | 6 ++++++
 2 files changed, 13 insertions(+), 1 deletion(-)


base-commit: f998ab28f0c6bbb102422bdec090ed008ddc5103
-- 
2.53.0

