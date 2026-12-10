Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864880;
	b=gA2AopUsXmoKr3+ZBu+TbnOffEys+M7SOxLcs67kx6jFKDSPdYQ1tBxATQanWfK+lvsx
	 Fq5Y+zuthbvy+gQTsyu88fqjMdRIaMC4FLBZZgKxPyBKKvO3eFpeopafWlgBVDVoK8OsC
	 52RiM75ddkh5AxEI/uYxe01qYmNVa+lU7o4veaox8xnOz93HWioF7ME/CYAz6hZbRpphM
	 pmr33uJE8Xzo7Sq4CxhQqzh01VStahX/I8/OyAP3/X6y7ajWE8Wa6i+gxEnGBcIP1huIT
	 Ofr+EpOeGSHGeFF+5gsK+SP9M+fY511hlmt14Qacl5t9IcoJFb1rDC6FxV0i0QeVidw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HTKLb0sYLVMpI8fjMwNp8wytlUTr55tgqtd/p+07slQ=;
	b=w92Y+W9lu1+Ie4sbGtm+bPYzl8ZZ5oVasAElo8F6R5AOozbuWcNYOlMu0kkN/2r0ezHz
	 n007Wol6ddAOgcWpbCo8LTQjVdLRAgHakmnKKlL82SexJ3qyWTcp2ChP6zy2D3aH9eMOM
	 z8mrac5Jq9VyP7BnVmnU06MKKs37mAbBepFtHgLiA/hxnM12v6FvpnXDUkTsOKL/pJOqk
	 2iN1ZvqNM4YTufKbN7ZVg7Hn8yOyo1IY2ucnoMSce6ObEBAjXj07ZEvSZrrdU/LwNDrzv
	 jeHp1TJL9Q/FqqCdSmWgpG7lBkGa4QUWgpGtJDW4vN/Phzv7fkPeKWIfv+xacWM4/1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y9/+Rnoc";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6105E606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6105E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9/+Rnoc
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso2101178eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864879; x=1797469679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HTKLb0sYLVMpI8fjMwNp8wytlUTr55tgqtd/p+07slQ=;
        b=Y9/+RnoctiP5E0OHBU5wZzrG4+TvMcjg5Xm5OC/Mu13VA52YFGJ1Vm7wbmBIuH+TL3
         2n+SmChFBTDlX/Z63Mgiqfr8tfDU3sIe8hmmoPk2ESf16+9dB3Saw6LgndzGOsXHeAmQ
         mO7NT0C1W8Z2WcfIRKu0P0ZDDiby+OWbmTeXcsUH6vC+Iwe+qPY4/S43WEdklos8bWMr
         pXLBLpwGAHDBfrBH6O1tqyKVrGWNqodI5rz6PFJfVt7lH8ErKiCpFYYvPh5wpT4SqDty
         vzj0vayujQJ3UWoM6Q5Nm3TSK6xLRPhLuTMumYIQt/ILe0+rrlNZEsQYNuI6pIwgn8FB
         s/+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864879; x=1797469679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HTKLb0sYLVMpI8fjMwNp8wytlUTr55tgqtd/p+07slQ=;
        b=g264NdjJJdT/MbrISucRnNGgGxZeK4ySbbS/Fm3qeyGU2A6X+d6ChkiMnd3rjuS/fE
         VTnH5B7cDC0b2qjLBuXcTdnkigB+P9xMbe2UVAL+G7EQE24RaMjyjq9w/VBXh8+TMCPo
         F/6nZ/pFKdC/hE3kkZaNcDcHVyhObiLObVY6FA7NUbz6iDdf8VlktMsV7yCeL2ntB1i+
         2LIR3X5rM5IiYdZdT1aNH3SVg7sRdqvBAuu/y4WIwPULjBXFOKuxt60/ZhPEz3MaIAqE
         c5/UoTcb6QMJ5XwM0P3nTWGQyfvkpJiX75hGbv5CJYviXF+mAGOneOgklJCnwcpf25P+
         lSXA==
X-Forwarded-Encrypted: i=1; AL+hErEM4juLoews08oauosgLIjVs5UGQR5iTv0FZxvVVnuvfQ4YeOBrLZMeSq1FVQs9ONJXCfsIbow=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7YEGEayQl8c809ko6Nrlh56bhYNzddJPP3YzgTCInZ4ulKN8e
	ijeZd1nmfYRnviK1dt7kDoulBzmkAF2cfJCOOLN+13rjjMWkS6wL6Vhk
X-Gm-Gg: AZFdTZcXn2zc3pQkjTle5HkE4UzL2JgKMVpz5PjcB45dQkzqiKLdD4QK3gs05TcH4FM
	gJK8EZ7z1qMYL34ITX5sGTe7nMop72vQ4+f/BVQm/ah//2iW7kNq1KPTJCUGO2xUfjZ4gxnqP/j
	H/BcvyTKwmT/nSzEDpBQvKwZqtULORW/wVk9bjwkDaRc6xRoRD0ge93e6E2WZY/zETdGA64qTc0
	ItbcS8a9eSdwfGT/rWOiYKyAt91JTmK9O7x+i1Yq6p7xrp0t6nccjq7I44C8G4RwVIAChnlleUJ
	vM9Ka1avgmL66drrHHmACCHiaorkb0/Mkmx9hPDR9IAfsbC+HEVrYKiAkLcqsomQEtC9/SDT9Cb
	5kh0KBnppf0o5otVGZEIkBKHfXQzHlAGQdZ++bUTOHTd3GfFuUedhX+EOaAA9oNROePeiZuf+cC
	951BdEOgAwUBQMKJmlpqYHmocl1HHgHIQ/jX+5lK2llRWZaV1VBwyiJzV5983WSdelirBog+P0z
	MyTaaTS3etrjN+R083/JjSF7Lq4+E94V8Ww33tcl32I7Nd0c1Ou8ihw5hH6QnUoSvH9PyFWDN9e
	hz5/7r1Pnfr3QoDFOmf37UmHpVXaIv6YqHrlgiHI4jLX8qlwe6KMT93Lhx6Ft0KjVdOpO4HZfpU
	D
X-Received: by 2002:a05:7300:e9cb:10b0:387:43db:4d9 with SMTP id 5a478bee46e88-389bc5d2e1amr4334086eec.16.1796864879505;
        Wed, 09 Dec 2026 17:07:59 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24cbcsm13827350eec.5.2026.12.09.17.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:07:59 -0800 (PST)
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
Subject: Re: [PATCH net v3 3/3] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Wed,  9 Dec 2026 17:07:57 -0800
Message-ID: <20261210010757.1596077-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179678566708.3148.10457000931529697207@kernel.org>
References: <20261205024943.3657727-1-koralilgun@gmail.com> <20261205024943.3657727-4-koralilgun@gmail.com> <179678566708.3148.10457000931529697207@kernel.org>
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

On Wed, Dec 09, 2026 at 03:07:47AM +0000, netdev-bot+sashiko@kernel.org wrote:
> The change is in the bridge core. Does it also reach other switchdev
> drivers that unoffload a LAG which stays a bridge port?

Yes. v4 names ocelot_netdevice_pre_lag_leave() and
dpaa2_switch_port_prechangeupper(), which unoffload a LAG that stays a
bridge port, and says that ocelot has the same LAG leave window until
ocelot_netdevice_lag_leave().

> lan966x does something similar on LAG leave in
> lan966x_port_prechangeupper(), while the LAG stays a bridge port:
> 	switchdev_bridge_port_unoffload(brport_dev, port, NULL, NULL);

Here brport_dev is the port itself, because the port event calls
lan966x_port_prechangeupper(dev, dev, ptr). The port is not a bridge
port while it is in the LAG, so the bridge ignores the call, and the
unoffload never reaches the LAG. That is a separate lan966x fault, so
v4 does not name lan966x here.

> Clearing the hwdom here happens while the switch is still forwarding in
> hardware. Can that drop frames toward software-only bridge ports?

Yes, for one RTNL operation, and the changelog describes that window in
both directions. v4 keeps the code.

> Would it work to treat src_hwdom == 0 as "not forwarded by hardware" in
> nbp_switchdev_allowed_egress()? Another option is to ignore
> offload_fwd_mark for an ingress port that has no hwdom.

Both are the same test. It would stop the refusals in the window, but
not the duplicates, and it would make duplicates on adin1110, icssm,
qtnfmac and icssg, which mark frames from ports that have no hwdom. v4
says that in the changelog. The stale hwdom does keep the filter right
for the RTNL operation of the leave, but after it the stale hwdom is the
fault that this patch fixes.

> Is that reachable for a bonding LAG leave? __bond_release_one()
> unregisters the rx_handler before the unlink:

No, you are right: no frame from the trunk reaches the bridge through
the bond in the window. v4 fixes that sentence.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.
