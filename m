Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251798;
	b=FlXo+u5dCwbIRflabRSfF5LRIHeDoTnNMXXWlPjqpih4tYwjSzPA2xDLYE9xL6BQUS3R
	 llLTZbBLlHXDZzh5Sz3OPaZEzKPPdf7vmdAa/IJcHlgmKSedKO75G/0ayzqdn4hGdZsUF
	 gRLtYtottgcSgVCxX50DXqnaETAyhtvKWYOSFspLxtW+2X4utP10PBZLyuJ3t2bJtZQ0f
	 OeRMR3JI9b68uc+sA6CtvssVEYgDP7P5UUwBU73JiU4bS53apBKSNUzvQb9J4IhxpNETY
	 KhouoWBUpdJvwjMw741ne1HeQovFiX8FVGH4gqRXDDxiVaXMBcK7/AHAlYHwPIIHwgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0YEdiEv4P/Jw/vSpFbaGNh1zQ44Ry0OdXU9pmeNoycI=;
	b=XT/ACBurkHMLdjz93pKgNFHbi1f8Wafu0OB4iXNgaP+ozG+7nrPS+jnlL3HutrqpAWxH
	 ZWNeiOSp74JaIRpAVjSB+YnFgzmsI5XzV8kairXvMsaZFY+UDETpASNhbOKuz8irGb+0x
	 8QoQqte6QUa4DnzTQiNZ28kBo1NnWJ0Ec3cssqErhG9XOdh5R73lsiEE+ckO6kmpZ4fAY
	 xPA32RKbr6M9OdrN56oj+AFGMb1veeXmLX5Z7r05HGMDNK0/sbUzIQTtA/CAK4BIlzdPc
	 d/QKRaNinGSgMAllmttkCMzKFbSYSvKMY2bxM7c+dCZL77B2I0wEKYEqLdasik/P5jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cnv+7SNQ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F5D606A32D
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 22:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F5D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cnv+7SNQ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386c336eab8so455131eec.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 14:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251797; x=1796856597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0YEdiEv4P/Jw/vSpFbaGNh1zQ44Ry0OdXU9pmeNoycI=;
        b=Cnv+7SNQdp1Z4Z+f4bf68rg2bsR4T+jALOK9htzi/VCDG6pBvi3Ezg5ORZXg1dWlTj
         N4EcmoFVkFxak9ixkRQsr65iMGzNzW5BqBhOjeGcIe3X0uO/uz+BpytdqWxVZWV0Htij
         vwHIuquCQQWpcTpGSZ7ZYk/YqtfGRyP+vU1aZ+0ZNZnBI/feQ8fRBX3CzGqbwOtovSQH
         qWiyKhL+njwATx3zyUnG2bYdJI2gntFf8mfAk6v3pKv8QM98vRH9/kkXTxPtQBzg2rq5
         kM/BDUoKLuh6BcP7z9fTdEswim2zRkw4InvhgxySvL9vzrx1R8mo/5O+wGC2rYQCCxTE
         +idg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251797; x=1796856597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0YEdiEv4P/Jw/vSpFbaGNh1zQ44Ry0OdXU9pmeNoycI=;
        b=1w7uFE2qbCZ3rlrdq0BSlAGr358DbXAZw/XxJWGWJ0XOav+jzggeDgfsQw4sEjPcB6
         fYZPMPAO1COb9VVG6ytedmqmMjVsyiwPuG8dDHzhKFpen/VAYxBHLwuWsxwOoT26YKrw
         aBHxF+hgg38Rlu8Wu34BGeACWKKlCPL83eLdGFMtqYB2/EO8F117cyraFxI3wVlkrYi1
         WornJvlOu1FmOIaWwqR85YuakCZC5zSeTA5Re0p2nk8wKaMLzQ1M4dfhRaFOnANPslPv
         VTDLkDj2B54Tr/0vGI07NVEiYC99s4qV3cP+WxjSBE3JOiLR+mtFn4eatpZgYAMVaIyI
         b9Ag==
X-Forwarded-Encrypted: i=1; AL+hErE1OVRbd51GnD5lFhTFrzdltacYVQuRNQwdZ4h9ShBejcG15OIMt4+af+bH5OODTn/dncZTzVc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WXHJCbQek0ecAXr8bwzoCkAgbsTFinKFMs/xe6htLrUPR6N7n
	B8MHIF8Kff7xHQVfVZRUPv2y3g9DsTbAKoEg6m0VoFkdpwumqglp0BL3
X-Gm-Gg: AZFdTZc6Y+RjR5j8dwsrFJk+7msodxIuSmqU4MBnhTLyT7Mkm7GhWmnStDByzH/Vv/Q
	1Xu9CnJWHUZj/s7rm1DMNTxTrl+MvT4zGeI4I8Q27MaZdrahmnGDhiE6G2Kk9SUzhwxDTRwNIEc
	IW+WxG5vWTTkiAOi/aJjsAnc8vnW6vngTHtu2QGIGD1FOUSgEX2dqk/1taMz9EC9hs+ntFfx8Lt
	p1VeNssR9PAiEh45dUtm1djen4Ch6hoScFyKfIKoyayAF/Bk8oxz+TtNORF5+RfDHWW9Fye63wu
	VtINaSH+KUThqVrTQnIAKKLvERMivOEiqbHzYAB//j3GKcYfHGoegfZpYxxb6FUGIz/miNZsSuQ
	dCF/9nBYL9z4slicTFO1Fs/6hZhwHZateZFURrySm+qbbbgxTvx2FnxJnlKdLsdxvTkcvpALxda
	2WhMwYbk4PG8b3GOpqL6+gzifidLpqVO1W8qj7C7jwiFixA0zIwBXV8x1N3W07LQ7Hln1zoqFZw
	z4+93NYSvoh/19H4gwqlTwaojX7qh8eb5bUQjk5wbYgwRmwA6EjOLLjp+4m0AfQcMTiZcD6tZVi
	CvsKSApZl7IoqFT4zkTw7rAmCL7r+a+Y6uRpAklT3UlBeUXtFd1CE2Vd2Td4bpb0ki6atDq5pzX
	7Zg==
X-Received: by 2002:a05:7301:d819:b0:386:f332:951a with SMTP id 5a478bee46e88-38742c4d066mr243496eec.13.1796251796724;
        Wed, 02 Dec 2026 14:49:56 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm82367012eec.0.2026.12.02.14.49.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:49:56 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Daniel Machon <daniel.machon@microchip.com>
Cc: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew@lunn.ch>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Wed,  2 Dec 2026 14:49:43 -0800
Message-ID: <20261202224943.4082164-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202123828.3dcba7xv7hah56yz@DEN-DL-M70577.microsemi.net>
References: <20261124011639.990261-1-koralilgun@gmail.com> <20261202123828.3dcba7xv7hah56yz@DEN-DL-M70577.microsemi.net>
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

On Wed, Dec 02, 2026 at 01:38:28PM +0100, Daniel Machon wrote:
> This fix caught my attention as I am preparing a LAG series for
> sparx5/lan969x. The issue reproduces on lan969x and is gone with the
> fix.

Thanks for testing it on lan969x.

> Sashiko flagged a few issues. One of them is a new bug that lan966x can
> hit, but it would take real effort to trigger. Still, it looks like a
> cheap fix.

Agreed. v1 makes nbp_switchdev_hwdom_set() skip a port without a
hwdom. With that skip, a port that is already a bridge port can get
-EBUSY, for example a LAG that is a bridge port when its first lan966x
port joins. nbp_switchdev_add() then keeps offload_count at 1, and the
port never gets a hwdom. It needs all hwdoms busy.

v2 adds a patch before this one that sets offload_count only after the
hwdom is set. It also reads the hwdom once with READ_ONCE() in
nbp_switchdev_frame_mark() and nbp_switchdev_allowed_egress(), and the
commit message describes the receive side of the LAG leave window. I
will Cc you on v2. If you can run it on lan969x, a Tested-by would
help.

pw-bot: cr
