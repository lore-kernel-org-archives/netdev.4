Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090972;
	b=zclxSSgMmb9gdHgQHpBEM2Y6gsWEVgBUCewPYrIGgBSyEwXO8xdf7hSIBW+mwqN/J00t
	 e/eUIe3BoTy6+YiGfR0f6xE4yngEahzYoMEeDA5p5fA0vyr9Ki9BIZLuvAZg3oOZ1APB4
	 0vVX2bNXHyN848myReysLLbo2moOsO4L6QOU/EQuIj9i7ATwRSyEV20NokBtxxlTH5HBQ
	 gzsMxIM/LIJoVgrVMGvX4kuisri5LC5f2C4XPH9QA9se3QhvHoSOgTw3NM9oYJ8pqkxzP
	 TE6UA/XnBvHkZithmRdTeTT+9VHW1QhIzERoP5R6fk/Tt+r83fpV9o4cPVw/+KEBTgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=966TeK4TnhNk444iFcf2CgSjkLpE+Sb6EQD1JUKiFJE=;
	b=bHSIYqS1d+mrcnZBCQH4LRbrAFQA22ggZVAQVtjawrrwtX9APo12I3Oe3H7VUGF5yJBf
	 /87uzJVKs9tUONJB/VHAQQ0u9zhUAQIjSlxXYb1A6esXCeyiqLMTp0m7uXJs9XeNGuPsr
	 sHdzqFEWD7PLQXjUSSc7v2mQ7gguyRsX8REg4mQwN0I1lwCXjyY50RlW+sOKA9Z3kxpD/
	 6BKcfbwiprkOsl0l4Itds96X12/GnS0I1fkR7fOsiJePBrGn0SEymbubrNjK/l9Kwj+oM
	 OweG0BBoxZMsMQuIA5213MAlOwwjuD3Zwvk4n3L6AqtioTKoV1nu6MNlEnmuHjn9ypQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=daghnE8k;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830E5606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=daghnE8k
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so2409383a12.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797090971; x=1797695771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=966TeK4TnhNk444iFcf2CgSjkLpE+Sb6EQD1JUKiFJE=;
        b=daghnE8kVleRwhjaqf+SGVcojwRW1Ukg/u7UG7kGHXhUHZf9i32kVFXtDPGx+tOpxE
         p9Bh5v3Jq5xuRb4BwTYdFYdIdPKVdYQZQeKM5DikMb+hcMTw6+LTi2dVd8V59z8wlGmE
         twmRkIJhQTULqb8DaO3pWWVs6XRldFvc/zTjku4wDBPLBR0BTacwU4zHRcKg6uYkdreE
         GCLS6hC1wsfe50hFgNaveVu76z4JE1yIRQGcAGKqHBlD2byws3HpwmuAVdoXVgMRE4n+
         q3qQnBFqL/Yng5GjxSpmGMg0IWYrlTmIGGsh44UjWW/kRTvUfqqefrmb5Y2Q5MIfSlXb
         FSYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090971; x=1797695771;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=966TeK4TnhNk444iFcf2CgSjkLpE+Sb6EQD1JUKiFJE=;
        b=d2pm4GKprbmQMu5oFxLbODmMvG83vMS1MSr0KNb0i05GfOqGhuBXM0QqXoqMjFvPVd
         hrEesl2FMnJSWkt62/I/qW84tVGMBjUqfmWYAb26CZSpAYSoJD4olSk+UlDV2QqLPeEx
         H/jyTaJfsuZwoX29+3BQTxs7SLDoJpniY20yC7RaDV5SbD4r0UC+FIK+Ny/HJxDBJVMJ
         jALF2LCT7l0/l3+YlPozxMI1mFfSEsH3XKmMz8nJ/9dFaSSYtxyjjetrPa8aJ+GKPoe1
         Yyz/MKG6NLrWPWxUwImpT7lzrQKVEb1jx4ndJkqvxYWKge95InbB/DhKD0RTJyJU3J6r
         2wpA==
X-Forwarded-Encrypted: i=1; AL+hErHni1HSsGuJZub+v3r4twnS0NIZbK+EVeu3E4vVx4q72VfuvCmUUvsL2ddnNkqzVdUW2Oa+fQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsie52EVY1frRJwQneSdzlBr9a4xrKF+KmNMfRF6mQFnLJRdip
	U/oGOA744fBIyM5q6kbCOO84B8boPd29Jtu/YMLGE0kbf0QVe/IqgD4gowBpdFp8Bw==
X-Gm-Gg: AZFdTZcTdKuEI8h7rKJ8TcJoPoduWur2wKozYdSsvKmOoPfUD9gaBJpJAIkExSoOJjA
	omOISngQimB0SzJWeuTsKu5n2AzUkXRa+ocdsQuWm2SSQtTS1yqiWG8EkAuor11ftfOiP4vKJtv
	hVKUkQJToowvLK3kMGXb4gGSCyyjwHJpHBGnoAN42aqf9mh1hKUMdscDljfkfJMlija1eiklKSB
	v0tRb4ZEJlCcwJwCkKKbzHUDqe2agUnyImZ2CPnJCpzmQ1YiPtnb+nFpOTdKBWT9bzWnp/ZMai+
	4VEYsN8Oyt0QQM5Ponv7I8zvI9Mafb8KSUJ3GWDYbsKIHCPV4hfkj1/fEEvfE40ElUKA1nepVho
	ddXc/19OOCgXwueAu3xrSW7Yyvgsy+j1CTdVFu/Gd0p6IJ/ZabxDfLdbm6AoJIbFZXx9r7IC+L8
	fX3bXr55f1fw4C/QcSd0c4jaWCuwfwVfS0g9lWuBagmiz9UTRi3A3d4UietWgJLH8DBd5/agWpp
	2JlDu0gtjcGHLaVLYCPppF9BDxJMeiWp3bPYWmki2UUMuB0biojWd5x2H9ASuDpKhID5BNWqf+L
	r75EclIBWMbxKHpwj3afkv1OKZPR3hDXArsz90I0Qdi/Qe/vxZHK4fjBYjsWiNJQKO3zpafQjDR
	hFKBq/6qiE1Qg71+zc8C40G9Y27Mk94QOJqpo9cde3BLvpqrHlAnWEG+Lt43JQ55f1gsocbuDIL
	ZAsfKyymWxmVlxsEbBDQZvBCJ0GxmS8ba9ZsHGs0KrT/my4AiHU9UWsVUXYqg9nu3qBi7J8L6nl
	Yqwjee1KSgRzlHhaFVtHsBaLUCx8EL2+QxXWxJElGcuIlXdyYEqGKDTobJjWQb9z9b5qGrbQWK6
	lFLcWVuQA7A=
X-Received: by 2002:a05:6402:4147:b0:6bb:a807:c915 with SMTP id 4fb4d7f45d1cf-6c3c6d5626fmr554163a12.9.1797090970847;
        Sat, 12 Dec 2026 07:56:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c407a2dbf0sm246140a12.0.2026.12.12.07.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:56:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	paweldembicki@gmail.com,
	joey@tinyisr.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 1/2] net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
Date: Sat, 12 Dec 2026 16:56:08 +0100
Message-ID: <20261212155608.2532227-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179677645387.3148.4792709934304731919@kernel.org>
References: <20261206083139.1730290-2-julius@bairaktaris.de> <179677645387.3148.4792709934304731919@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Wed, 09 Dec 2026 00:34:13 +0000, netdev-bot+sashiko@kernel.org wrote:
> If a later switch fails, do the switches notified before it keep their
> hardware VLAN on the CPU and DSA ports, and their refcounted
> dsa_tag_8021q_vlan entries?

Yes. dsa_tree_notify() and dsa_broadcast() do not undo a cross-chip
event on the switches before the one that failed, for any event, as
dsa_port_bridge_join() shows for BRIDGE_JOIN. A VLAN_DEL sent after the
failure would not be right either: it would also drop references on the
failing switch, which has already undone its part, and on switches the
add never reached, while the CPU and DSA entries of a bridge VLAN are
shared by every port of the bridge. This patch is about the ports of
one switch.

> Does deleting the VLAN here put the previous PVID back?

No, not on sja1105 or vsc73xx. v3 adds the VLAN to the CPU and DSA
ports first and to the user port last, so a failure on a CPU or DSA
port undoes only those and leaves the VLANs and the PVID of the user
port as they were.

> dsa_tag_8021q_bridge_leave() seems to hit the same problem the other way
> round.

With v3 a failed add of the standalone VLAN leaves the user port alone.
dsa_tag_8021q_bridge_leave() cannot fail, so it then deletes the bridge
VLAN, and the port has no tag_8021q VLAN left.

v3 (net-next): https://lore.kernel.org/all/20261212155523.2509590-1-julius@bairaktaris.de/

pw-bot: cr

Julius
