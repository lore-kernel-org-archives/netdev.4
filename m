Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183227;
	b=WV0AtUpe461QGL1MTTu4ZCdWDE2XfJqFfkPKhcp3hzWaz3fB1aVPfCb3CP0bZ9J535vC
	 1eO5ppUKmq9kyDlDNFQEN+J4BQGlymnHe0RoJIq0EAV5RJjED2MvB5DSh5eDyepMces2U
	 5wZ9MG1DbnqFCJykr7SbhoqEuOAk4Cskeyiu76wS/dCK/DmdiEHzFIeHYc0rQU8G2GkY7
	 V8+XXnJMwMV1tjI2ymHxO3p26wV6hehyf/wXxrSGYg6CDF1omFRRZxPfGOQqFhATVyh+8
	 Nh20QfilLMmoXRXu11cJ6sEdddQP/u7wqtAVNzoC14FzhiYq8lLBAlPcwgXeeSaG/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Nhj1WuxYJJIl0At927W9H7Q7aAxopPD+OXU1CrTMaQE=;
	b=QUy6smnMlMZjaZS312dCq4tO6BSqN4mkVFSJ+Z6mNySzEBFhTeyFOs8oDSIXEFVzX2J6
	 XrF9+Y+qZXJe6KCm2qqV5ZSBMhOUtElRO0j6hebQ/A+qND3fNrMqgpKvQeBL418tYUaxK
	 1ddMbW49gMdH8Vp4UzcDlY2mPQ9OILrH+cAOz6IAzPNe5Zpqk6Fzjo2dCEO0I5wt1w91k
	 renmnSyuolI4LK4O8JaE30gXmMdfEt9grXU+KF9w3iCuQjbSRtNVRnK+3TJMEqnKP88xf
	 sEAzZkpxr23ExU3LizssGAtBQ9G4txc8cKXGXCF7FrfI/52I+BOyKhYsfxTi1HcVwsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iykhECV4;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9671F606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 03:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9671F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iykhECV4
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495dd0f07eso2155219285a.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 19:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796183226; x=1796788026; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nhj1WuxYJJIl0At927W9H7Q7aAxopPD+OXU1CrTMaQE=;
        b=iykhECV4gIeNus7isEM2tpbzYEd7+GQXUxHYzmcGpY5+qY5K017XDtN/nktfceGfr5
         DXp/BHgZXPKhcE11zsi0LTZd+sjVBdR/uJaPZLIdERisDcJ3sou6myxPYXJUpSBejJ74
         bsMVCnUCg6slYnXRsTFewYop/CmJf6VC+wjeBK/FbLDudueM6P+X2JCV/fBjmhzfxfyq
         znEROQ2s/xK+Ca9ZXp63t4Y6OUmoqg7iALZ+sKE7fww+YbOao3PTxyf4g8moQuYI5RTo
         L+cY4ickMwi1ehMkP0E6JB6IHQ6Rkcme0FbcyPORwnC3l7nGa92vEL3zDhGmlxq1kEg2
         N6UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183226; x=1796788026;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nhj1WuxYJJIl0At927W9H7Q7aAxopPD+OXU1CrTMaQE=;
        b=BEh7Xs0To6nQIEsPnNPhgUasTb0bmOfpUONbH/rE/fVz19GGVdNz0udFYN/K14FgaT
         L3q7ddZ3ei7YLAxBgoteg2JW5YqSO8yRXzCRZ6hF2FY5VNs8/YpqL1rVyLaBqd7SX0yj
         pqZfz9CnL55HNjJHfuAVEwD/5DJKnmygiWP/x2BGbAACY+SW0ACnr1vls2/AOo1V4vtZ
         htcimVI3Ma1vIoqYwWDIgvyHA3PJQ82L9iuhjHqZLtbR+/du0Zy5xyqzQN79mh1tp2Pg
         nQFJNQgWFuRMHNiLxM6JjSu/f6lB9nRaAR+ww0buAreSYrJS9/yHkuiM1uQoEGqs2GJ+
         /nHw==
X-Gm-Message-State: APuU4Z8x+kW02mvE1eTGweegAGrvPfQXage515MjsTMWvN815gjKFi31
	uFNVuyMvQ1c2q6ztREYafA2gCZa9oor50mrRBfM/ZAqcBHqwRPi66D+OIVsmTCxwy84T4MjW8Wj
	qH5oZTYJuaQ==
X-Received: from qkak6-n2.prod.google.com ([2002:a05:620a:a0c6:20b0:949:a156:1b57])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:439e:b0:949:6982:3f07
 with SMTP id af79cd13be357-949ba9ca6b7mr7372055585a.32.1796183226330; Tue, 01
 Dec 2026 19:47:06 -0800 (PST)
Date: Tue, 01 Dec 2026 22:47:05 -0500
In-Reply-To: <20261125-stmmac-rx-mb-v13-0-0f6bac53e8d5@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125-stmmac-rx-mb-v13-0-0f6bac53e8d5@oss.qualcomm.com>
Message-ID: <willemb.2ea9a208843db@google.com>
Subject: Re: [PATCH net-next v13 0/5] net: stmmac: introduce XDP rx multi-buff support
From: willemb@google.com
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Jose Abreu <Jose.Abreu@synopsys.com>, 
	Ong Boon Leong <boon.leong.ong@intel.com>, Simon Horman <horms@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Matthew Gerlach <matthew.gerlach@altera.com>, Boon Khai Ng <boon.khai.ng@altera.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	bpf@vger.kernel.org, Peilin He <he.peilin@zte.com.cn>, 
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>, Nicolai Buchwitz <nb@tipi-net.de>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Lorenzo Bianconi wrote:
> Rework stmmac_rx() to build the xdp_buff from all the descriptors that  
> make
> up a frame, so the XDP program runs on the whole (possibly fragmented)
> packet instead of the first buffer only. Fix possible rx_q state leaks
> when closing/opening the interface.

> ---
> Changes in v13:
> - Drop __xdp_build_skb_from_buff() utility routine.
> - Cherry-pick patch 1/5 and 2/5 to remove sw vlan stripping.
> - Drop NETDEV_XDP_ACT_RX_SG XDP feature.
> - Link to v12:  
> https://lore.kernel.org/r/20261121-stmmac-rx-mb-v12-0-3ae2f3bce174@oss.qualcomm.com

> Changes in v12:
> - Rebase on top of net-next main branch.
> - Link to v11:  
> https://lore.kernel.org/r/20261117-stmmac-rx-mb-v11-0-9fa5c34ef245@oss.qualcomm.com

> Changes in v11:
> - Fix kernel-doc for __xdp_build_skb_from_buff().
> - Add sanity checks for xdp_buff_shrink_tail().
> - Link to v10:  
> https://lore.kernel.org/r/20261112-stmmac-rx-mb-v10-0-d3d04b65c6bc@oss.qualcomm.com

> Changes in v10:
> - Introduce __xdp_return_buff(), xdp_buff_shrink_tail() and
>    __xdp_build_skb_from_buff() helpers.
> - Link to v9:  
> https://lore.kernel.org/r/20261106-stmmac-rx-mb-v9-1-c099c923664b@oss.qualcomm.com

> Changes in v9:
> - Rebase on top of net-next main branch.
> - Link to v8:  
> https://lore.kernel.org/r/20261018-stmmac-rx-mb-v8-0-5f58c0b25849@oss.qualcomm.com

> Changes in v8:
> - Add patch 'net: stmmac: fix VLAN tag stripping on non-linear RX
>    frames' to fix sw rx vlan parsing.
> - Rebase on top of net-next main branch.
> - Link to v7:  
> https://lore.kernel.org/r/20261014-stmmac-rx-mb-v7-0-5d2d70f052cd@oss.qualcomm.com

> Changes in v7:
> - Take into account the case where buf2_len is not 0 for the single
>    descriptor case if the interface is running in xdp mode.
> - Report rx_not_ls bit if the packet is splitted over multiple
>    descriptors for dwmac100 and dwmac1000 cores.
> - Link to v6:  
> https://lore.kernel.org/r/20261012-stmmac-rx-mb-v6-0-2225050915c1@oss.qualcomm.com

> Changes in v6:
> - Drop patch 'net: stmmac: allow non-linear xdp_buff in XDP mode' since
>    it requires some XDP fixes.
> - Introduce patch 'net: stmmac: drop split frames on AF_XDP zero-copy
>    RX' to always drop XDP multi-buff frames for AF_XDP mode since it not
>    yet supported there.
> - Introduce patch 'net: stmmac: drop multi-buffer frames in XDP mode' to
>    fix pending bugs due to missing XDP multi-buffer support before patch
>    'net: stmmac: rework stmmac_rx to support XDP rx multi-buff'
> - Link to v5:  
> https://lore.kernel.org/r/20261009-stmmac-rx-mb-v5-0-c38fa4eaa138@oss.qualcomm.com

> Changes in v5:
> - Fix possible read after bound issue in patch 1/3.
> - Do not allow parsing non-linear XDP buffers if the program loaded does
>    not support frags.
> - Add patch 3/3 to remove MTU constraint for XDP prog.
> - Link to v4:  
> https://lore.kernel.org/r/20261006-stmmac-rx-mb-v4-0-efa4ca974e3d@oss.qualcomm.com

> Changes in v4:
> - Reset in_progress flag when the packet is fully consumed.
> - Advetise NETDEV_XDP_ACT_RX_SG capability.
> - Link to v3:  
> https://lore.kernel.org/r/20261004-stmmac-rx-mb-v3-0-50fa171af9ec@oss.qualcomm.com

> Changes in v3:
> - Return secondary page in case of error.
> - Introduce stmmac_xdp_shrink_tail() to remove the ethernet FCS.
> - Add patch 'net: stmmac: take ownership of saved RX state at poll
>    entry' from James.
> - Link to v2:  
> https://lore.kernel.org/r/20260921-stmmac-rx-mb-v2-1-6e826e1ff306@oss.qualcomm.com

> Changes in v2:
> - Rely on xdp_buff_add_frag() to create xdp fragments
> - Fix bugs in rx_q state recording
> - Fix the corner case where we receive more than MAX_SKB_FRAGS fragments
> - Cosmetics
> - Link to v1:  
> https://lore.kernel.org/r/20260918-stmmac-rx-mb-v1-1-0b4517d404af@oss.qualcomm.com

> ---
> Lorenzo Bianconi (4):
>        net: stmmac: remove software VLAN tag stripping
>        net: xdp: add xdp_buff_shrink_tail() helper
>        net: xdp: add __xdp_return_buff() helper
>        net: stmmac: rework stmmac_rx to support XDP rx multi-buff

> Maxime Chevallier (1):
>        net: stmmac: selftests: Prevent RXC from being disabled in LPI

>   drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  15 +-
>   drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 319  
> +++++++++------------
>   .../net/ethernet/stmicro/stmmac/stmmac_selftests.c |   2 +
>   include/net/xdp.h                                  |  10 +-
>   net/core/filter.c                                  |  80 +-----
>   net/core/xdp.c                                     |  98 ++++++-
>   6 files changed, 261 insertions(+), 263 deletions(-)
> ---
> base-commit: 4cd558c2f1de7f1800f7d9065303ca5833cbad56
> change-id: 20260918-stmmac-rx-mb-16469a2714ea

> Best regards,
> --
> Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


Please rebase v13 on current net-next (conflicts in  
drivers/net/ethernet/stmicro/stmmac/stmmac_main.c)

pw-bot: cr
