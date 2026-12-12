Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037275;
	b=U0mnEEyMQpM5RWjQgVDroNQ7dffrdB2HEGZfwjC8dBwXE7+Hd4DdvHdN6/che5oMVy6P
	 5ICzjjl1SedC5MlgpdFI82u5eI4r6hctW3SISZ5L1aQgqY5KTCxqYSKeI8Gn/LqNyegol
	 BtDHvD9wJUtKqRGBxB9IsC+qK4obC+Vl7TqeifCf4ymmClYlu/25wheQcR0YmPYV9nwyT
	 KnvUZWJaMUMaMfNDth4luo3iu2jMjJNJauthEceMqs0rmqkSH4yTt/jx1Cz52dBmXIowX
	 1qhtVm4bvOsMSL6v5z8Ph5H3NWxg0E1lY/LsEOTSnuKjaYpMZsPNrN6Nuw1e/xtMu9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U0kewREw5o6+/YYi3dxFlo9oIJcojOdC87dtcmo3KZE=;
	b=S7YaUiVWfiKGxpo9FgBgzJFZsij5lAtfUl9QVdMixaER7ncK+DXZq58uKFckMc1H/z4w
	 01yIDTjXnBoQ4nTOEfWVQS23qKboYVchLDxSS/7sgxiALE29fCZeahurNGf7flHKihEg3
	 oP7jch6gBqLNA7kNeqFeXoMKJy8Of+wozhr/MzCg2be7aGhrJ6qng2pHenypEfevd39u9
	 +sEyYi3e0A7uhefAaIlnQ15qRRpQwPaIVATR94r2ti3lh82htn7t50oDiH6YR/DSw6xYl
	 IZXJvYaSAJ+XRwKa8pdwSTl347V5Q99/8Z1Ofl+ivcsoSzbBZqx+0UWzX+tYjeS7YQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2hk7N3a;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAE9606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2hk7N3a
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c336eab8so1214354eec.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037274; x=1797642074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U0kewREw5o6+/YYi3dxFlo9oIJcojOdC87dtcmo3KZE=;
        b=f2hk7N3aczH7DY43Zvy8Qk1LQtRKjMTcvo4fpLbaBF3IH35EupIWj5RLfCDj8clYks
         eK9peg4B613Y5Evt5Pwg87ZlnnolXqv26cqDHHhLIAem4COFQSmmjWMv+Cw14Ohu5a2d
         hiWZ6uwLZGqzOWQb4msatJ/K124zccQJOexkW6NgyLVlkp8BV+NesXc069LdDmbnYLKd
         VF0q9ATVnuY43XmiCwnRIaohpTRgz01+ugO6CZ0sWyLPI92NAu0Z1fW6y5JnL4I2abu5
         Azu0kZfM1Wv72d8QfR6qlq59ea9qrYdGvPrteLdE2rwuT8DqF9pBTa+Nbdfh3YahW3Kn
         xomw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037274; x=1797642074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U0kewREw5o6+/YYi3dxFlo9oIJcojOdC87dtcmo3KZE=;
        b=jzV5pEjgd8UurTntYPUftaWfqh3fHnqjYXm3iYRx4xZPmrogOxFruvO7U/NkofaTtr
         7pmGOb//rXLO4opPeyVbJ8mwUQp5AW9/B5kby+j+plVSZI2fcjXtZR3bZGRbhw3sQn5M
         /WqLdIq8nk2fgcoz97hEOw9TZ9kpWrKNBL/LFDcm0JVLURpN3voYuRDmGCVEPXqCTcki
         GMBxY2kwP/mDNDOmElcpxQAA8e+1Gpoiyk1uX+mQg9TcGBd6pLVj+jxZbSoaaSOY0YoY
         WpKiCJTwYYIR/MzKNRWtJKii3LcarAWEHPYzbaDlsj/9RaxulPDSYjPNtn9PnMEe6YiV
         d/tg==
X-Forwarded-Encrypted: i=1; AL+hErGLgQhBVkqFLLT/Tb1mtSA5MI7dGkzalGI+aqDQbJIRqZuBIRVkuvb/CaJmAz9K6yd+wY14KaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4YXbWJgfkMMeEp9nmoHaK1PyqDDqCfMghlioaJdHXCzJYo9nF
	jgUox5fYiilfTTxMhZa54nPlC25cK4hL41Q9M45gd+ANhbOyRCl69q7w
X-Gm-Gg: AZFdTZcka8dTqdP5NNKLfDAbTqMLRQesytKR0MmzV7f2ks1DYbifX4dBSxqUH6/q1F+
	oDWSVKSXxVZsFZ1QXyoHKe5FBJ6Jm/SMigZ0agyqgpAgif8f87VQkfD5dmANrxpds0C6bufAW0j
	LnG5uvP52L4FapF+Y08HsXw5G/JXUq4ijbTJ2xKJcf58jVlV2JCfDTHLT3HRT69nc0gR+YKOPT7
	3uKRoZMbMGGN4i9tgIbSmIc/Qnl9fkNkX6Cqp3syRebxBs5XWcMtm5GVHy0JzMs4nbOdtBDBir5
	i53+Efkww3Bu/wUis4tmkkEGrsTNs1qlOLDpzr19/XRP7cgRq3jvlNHmZ+jFrUhsdAwMVLpeL6E
	97IqYXFZh0dLUyAx6Juwl3TxdpRZ2E8KRzoXO5zsHdAZqCztvGh4+cIgwmbLFbeUTdSfUPvqI60
	Bg+O9t1a008tz/H/Xciw7gOw6TVALdnTnDxRqYHwGlbKEpYcyjhD+/mA5INLlOyH+Lov51ib7DV
	TULOeh5Yuvc6IJAx5m/mVTcH4oVELdYMDeDeGQwl8x7u+n2/C8x79Ce1EgID8wcnDrpN9iPHwrQ
	R/zOKKIS8uDieDaBcvnPFkcYcf1FfOIf4AOzWUyFSNmTDyn4oRyJMCNNUJV4EQjBEpERXfzCJ+C
	mIb+FjD8z5Ai12AuXEgXrxFrC
X-Received: by 2002:a05:693c:884c:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-389f4879c0amr517345eec.5.1797037273710;
        Fri, 11 Dec 2026 17:01:13 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm1847821eec.18.2026.12.11.17.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:13 -0800 (PST)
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
Subject: Re: [PATCH net v4 4/4] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Fri, 11 Dec 2026 17:01:11 -0800
Message-ID: <20261212010111.3569707-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179695299693.3148.17639003811288701136@kernel.org>
References: <20261210010815.1596371-1-koralilgun@gmail.com> <20261210010815.1596371-5-koralilgun@gmail.com> <179695299693.3148.17639003811288701136@kernel.org>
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

On Fri, Dec 11, 2026 at 01:36:36AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Should the message list dpaa2-switch as well, with a window from
> dpaa2_switch_port_prechangeupper() to dpaa2_switch_port_bond_leave()?

Yes, v5 names it.

> The rejoin through dsa_port_bridge_join() looks like it has the same issue
> in the other direction. dp->bridge is set there before
> switchdev_bridge_port_offload() assigns a hwdom.

Right. v5 names that interval in the changelog too. Each first join of
a port has the same interval on net/main, because the port has no hwdom
before switchdev_bridge_port_offload().

> The commit message describes this window and accepts it as a trade-off.
> Is the temporary misforwarding acceptable here? Or could the hwdom stay set
> until the driver stops marking frames from the port?

This is the point of the v3 3/3 review, and my answer there still
holds: the window lasts for one RTNL operation, and the changelog names
it in both directions. A test of src_hwdom 0 would make duplicates on
adin1110, icssm, qtnfmac and icssg. To keep the hwdom until the driver
stops marking, the bridge would need a second call from each driver,
which is more than a fix for net. So v5 keeps the code.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.
