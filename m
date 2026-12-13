Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128141;
	b=x0Mq/Q6arHHSfyNncRanodn0UzL+ypTTFpxK4SFjMgGwb1sQPP0hTzKqupdkGQ1UKIYg
	 blh7DksALW5nB8MKMw6soNJ4YSPnvgcUPd5frNWo0CVVppM6J0ppJn2w2VIRp5oOo8DKj
	 gfQheDsUOrmBLy344VIsKdPTDrYzqK+3w9T0E1NXuthfOYznVs6Qmihl3XV6WMP0tkLSI
	 nX47N9qz4VfuWSjl3+Mh+RKexQdfWo59foRksXJoNZKW1eTi1ZxrEkvfnShu+Iy4ajMSN
	 b9CWaFw9kAd9k7vytjVr9LbrV9P7GgRe6jP7b6NDcuxAemNM7DAjPmH56ZqiaL/tNDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/pJ3fclUtJuZQNcopuYgbdoQDxVIRYxBCmSX4vQCQ00=;
	b=Q+NhTEGy6iSgUYf+BYOJAOdXuZbrB22NDjfxFxQe/fMFUk8kWuaBc+9IW2VSe49nRsSv
	 ZIXMZ56gAQMcWp2Kca5OSJFl+duocX+Qc2f1pVy26oQ0GN695I7rLGE1FDM+sROmLDDsP
	 ovmqhVgxs/kWU4fpJQSOoL+hWuGhQc5B5Jsvv86bw+dqMHvBxPvp6o5v/i8vIY0vr6/ky
	 Ry3Q0XZUiGXfx2FT9LYYtxo14uoZlAU0k2DNLNF72DJUvb5B9JSGCoIfC2R4WQRM7vVLx
	 fbKFD61tneMXpULQQ+yuZwRXATnCuxv3sL89ypxjuxkVxy+00FyE9Hwq2v/u8+Z0j3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkMLPKaU;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAB9606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DAB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkMLPKaU
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2717595c88.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128140; x=1797732940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/pJ3fclUtJuZQNcopuYgbdoQDxVIRYxBCmSX4vQCQ00=;
        b=DkMLPKaUmOBQgWKGSTLmrGJOfrN+z0xde+HQmrSDCOKdvp+r3mxWVi9VScAHNfiiDj
         4biezbvIpjOnwUtNd6gy6o98rUiwUGoWyuVIsvPiIdl1KvGbeJFijayJJ6BMGpEEFl4Q
         EAFzG3D1OhJ3EcaUS97dmxrCZMdQAgC/fM0H9FdUOkVGn3eYhPVf+FWe0FZMCkCTG/J1
         IS6B6g1UfBpazN4ZRy12hHxokP2P0Lxwderv1SGKkKu7LBzamxOcq2btntnjs8IAjt5H
         jS0PDZC4UZPs1YtbkckgAGpe0UhqCrgJQj8TeaMTuC+Bwmv6j4uCQQs6I0YPb/3YwHPc
         1Y6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128140; x=1797732940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/pJ3fclUtJuZQNcopuYgbdoQDxVIRYxBCmSX4vQCQ00=;
        b=QDSQryVzGAgCjitzeykESb2sdZ2wYFe5cFYu1Txl42Ok9hdeReXtK37MM0a+wQ4Kub
         XxWxXiBVK8UXIB8wj8OGNnxXV2XyvatjVymBrxFBJVY8+6BwmyPfTcu+sTnzR0Rrrkij
         a54iYr1h6ioVvzUNcEiXtP658zGRcGkTVS1+qGpoY0SMxK+p6RCYFNlPXHly032WSxwu
         dRtuL52Yy8tJm0xzMppYB1ZBUN+T2XuVYu5pjpwLadMs6/CIM9+AzS0UqXqCoMKtLf/p
         FeU9+u5vGbDmjwf3b1rBo2JZXNQlBbaR7uxQ+iX3z2kr2D1trG6X+ezfpIM6q2avQACB
         Uvhg==
X-Forwarded-Encrypted: i=1; AL+hErHrlfagEqOR4nTm+1Oq9Y2GtbNM38KPrvhWzv+43qbLZQHWlrAilN5sAlpsjfYGEFNZAQJRXEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TAxgweowE44AlMouhf+Az0BZOezO3/BTTd3x2TraV354kHgZX
	ZkSjnKfqWnNvlrCBs/PTWwzRv5HuMqdjdjajhhdegPbAXuZcU2IKby8/
X-Gm-Gg: AZFdTZdBhn/Gp/XPvh5dn0t8zOrxNrYmBvfHmPJk/Hhw3cCtbe5b1G80M5JyZI2+dLf
	VZkXYLo51FYJyiuf+k7b6exGq08P+u7HwNzhWUvbzKEYiT71+KFoXwcwTAy/Yzn4YjNWarqMHQQ
	3ZKAeLxYjV6L4OKD209adua96HFUEPAbnbkxLcQ42umIvI61Wr1nMb32Anx9uaaoOBVaMdEe1Qk
	tFnQLpAGlGmGWo3eoWEG3vv6jruZgw4so24ks80bqjWz8XD26DXOlOXMdI3bTk5LkLCq2LQqyHg
	VMV+JVfLfxkW7Zmw0fFX44Nl0Mjbq/J6LNmuunxxFrNF5BxtD35W+0IcKl7r3l7fhOGnoEtSM+X
	hvxjJG7cOr7MtDJo3vdS4b9PHyovmPQRVc4bMSEXhHJA3d5C/IK6Dhc9CTsdwBSIcbD9xhz45F3
	rpnpKzbtK4n/jcNx+3khdCqT2gGgteKb3sdXMThWxu+QjncaqhKmfiRLu5ltlFmx7e7s17dEq11
	dsC+earBbFiBy3zV2eZpe/yJ+kfXh4UOgocd3luiqD13PMRPnpgjR+f+sSjd7Axw5Kx0Mpyhuxb
	uP4N0yP0zTJEUauxaTfvvqn375w2AzgfgGbe+s8ucKFZL2gDCFhSitAeK+CpkZjn01GPcSoGfdM
	7WOVSrZssThDSKEaQsdlfBT8=
X-Received: by 2002:a05:701a:cbe2:20b0:1b5:f642:c9a8 with SMTP id a92af1059eb24-1b621bacb86mr2053531c88.24.1797128140283;
        Sat, 12 Dec 2026 18:15:40 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm9945163c88.7.2026.12.12.18.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:15:39 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: koralilgun@gmail.com
Cc: jiri@resnulli.us,
	razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vladimir.oltean@nxp.com,
	ioana.ciornei@nxp.com,
	andrew+netdev@lunn.ch,
	daniel.machon@microchip.com,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v5 4/4] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Sat, 12 Dec 2026 18:15:38 -0800
Message-ID: <20261213021538.989390-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179712404832.3136.9283087684890856251@kernel.org>
References: <20261212010142.3570196-1-koralilgun@gmail.com> <20261212010142.3570196-5-koralilgun@gmail.com> <179712404832.3136.9283087684890856251@kernel.org>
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

On Sun, Dec 13, 2026 at 01:07:28AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Would it be better for DSA to mark frames only once the bridge port is
> actually offloaded, instead of checking dp->bridge? Or could the bridge
> keep the hwdom across this short unoffload and reoffload?

The bridge cannot tell a short unoffload from a last one, and the stale
hwdom of a port that stops the offload for good is what this patch
removes. Marking frames by the offload state in DSA would stop the
refusals toward ports without a hwdom, but the switch still forwards in
hardware inside the window, so the other switch ports would still get a
software copy, as the changelog says for the src_hwdom 0 test. It also
changes dsa_default_offload_fwd_mark(), which 19 tagger files and
dsa_switch_rcv() call, so I would keep it out of this fix. v6 keeps the
changelog text on the window.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.
