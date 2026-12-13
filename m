Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128139;
	b=kGDhRviVsq/ZiNTnpWk/GON0xoiTwemPTLt3JeWWYPTumtnBKtRiWO4PA81eZg1GXpiZ
	 qeZFSKNNKnYM7ZKezfU3iXkDnJ10UZNpoXR7WX+tNJiXtLt6MQZkP7XN5VOWwG489M01C
	 /GYl7bzwnl/sXwyz1RJa/vcODrUuZeBKw5YBWTI1K7EtBqmdOjCXddCg0Nws0RgrPa7jG
	 snaZNAN6VeKQ9hDvMQ/FPPAYzzRkRhke5lyQpGUFl3WtVEBhnqDu5IIzajxYG8Wm1dcAf
	 huHBj13BwdTolD3fFSt4hyzebOvHCivHUUUSbR+U/Ehhi7TpNilr6DtMzyJF/6GZppg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5YIAZZUaJbhndX/XuacjwfYRWuUlMC5gxNGGHodXuUA=;
	b=l1chJOjMznY/hJ2CmpZzTgNyX7ToUfOhlidf57JeDxBspOy41Gvb32O9hM0AhPamKxBU
	 sef32KivpnHTJ06NOzPsmuOm/wifxCV+gIF7H96ghmcgOJw5yCIaSoYy4hHP3xDoLofpD
	 5IsH+WgSX+u22sPNi7iUROYCG9N83ERsEvq09u4Iefvqn6k8NyxxsRN0VCpq7dllA9XCj
	 BVqKOJBdg2MJlCVpv0QlS5i3MFKK3dnd+pJB1V6vHUhR5prbXy09bOVQJ/V/gqktAlcFK
	 508jBMSHPSdnRJlsT2x5sWeUJSdt8BHVK6YXISrZSIjfYuPVTUDprDLUs6Mp0YLKQNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f2o8/pqZ";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBCA606A325
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFBCA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2o8/pqZ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso3209207eec.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128138; x=1797732938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5YIAZZUaJbhndX/XuacjwfYRWuUlMC5gxNGGHodXuUA=;
        b=f2o8/pqZLnz41CWVQLhSMi1WZwlFdA2ZcrKVH2uMwX1y/LsurpWcqYqQdkXe0lBJI6
         dQ58PRmC7I5ifTLhUdMjY0gAjk9uVPuApXHtmzTRaAqpyvpEanUVH3OTWOIP1HCkU1tG
         sOR0uA10jyDFZHPDiwQuuFeiBfx5n5lNch8X2vsCZJINYd6vf6w7xP8lHJADrPjxP600
         OxtSeHIUU2RNic5Vkkeqi5U/BgXcfGOr0ecBS/NX73Qe4l3PV+X+SZvboK2pMF6Oiqg/
         oW1aWLa8ABs68IgMOW+ikcQVXrxNZxaRIY5xgj66lJam21CRH6WLm0DFvHJIuN0HjhWn
         NGvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128138; x=1797732938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5YIAZZUaJbhndX/XuacjwfYRWuUlMC5gxNGGHodXuUA=;
        b=aYzHdjeLMM03AyD4nUx2L6DhF2uoczrkv59DUBQN+qO6zzsy4HAyTEQSpd861/SEVH
         m2e+ipsfnfiePLLiLs5fvMJC5rpcc9D85tOiWAcbqckVqyd13mnf2huP3kKs8OHNzkpr
         c3k5H2SdM1HwNrr8KCxQjCFEAZ3/luTvIjvxbBFuUkuu+BbPTRgFVY2G2QpM67SnRkLO
         I1qowlES0qrVYuldHp1CkO7DUHEP4GhI/8vmQFIrwSQjjgJlay3SGlTqzWqGXz10woKs
         l8d9FToBpcib7o0xktZx/d/MLQpaHZ3rtzC4UxSx3LOVsnAXp1WvngN1puzu6t9Phvra
         jJyg==
X-Forwarded-Encrypted: i=1; AL+hErGtefJFKzIzKlqJou5zbjl92kCtaz+AuLmWQmrP5yHX6Egs43Jir6g4wC6iFyYN0Ik71bmyJXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJyfVelHPxnBU0E4s1WrHGbiZpXFdYwPq/THOfZe7oo0E2FAT/
	jzeEqZDh5fcrnNmmLohl0XsgFUxyuBNTRAa74ib6esHZ0Pblnux1vAMM
X-Gm-Gg: AZFdTZfJVIuURgYtqKy7unNq3uuTt8spJETnM0t8vf6eHtygeYzqhmc/VxN803/6ZFs
	CtnwNa0AlJu9uam4ruZU8ghvzef1IEh7oMeWX53RKP9MROZZ3VuIun0tedBh2Ad2Lb/wu7HDkPl
	asQ4CHYl0fxVcqpMvr4+s03U2c09Fl6l9yFGUpr+FoednZ1WfQ5CvLtuN7sCsJxZIDKKEP3TKId
	K3w+Rx9z3eqCzwFJYgwW42+WrTadk3a8GSSPBxThRzr4PwtSgprkq7wLbeHeU+qOYQ5zgCr7VW3
	pMrvKHovJOwDZy40UBrH7kKfQyR+SOEdR9wo0INWNL262UOoiiMZ8ZqsyA2Ab+2KqjzJu6Zs38P
	zZDNpkpgvw6qduF72RlzkFVCTixl52Wysj3xKkunCA+uHmU/yAZudODet3vZDBNrxc4eTWrC+Be
	bDFh54tmXlsEKZt1ZAi9UeBH7R2NtaYzxGNiRYMRufCqGPliI8OMerB73lA1ICsgoAFjDqpuZ/U
	czneKIitQeQwVkYhdj/LgbGib3PiEJoTxFZFvcZSWyJK/2JJR0ryl+3FBGXuoVUd6PbyH8xmHvu
	7YUmOp81TVGVJBsylZ9P6M1usH208McKtf5gAa2A3CB2vFTtqjvF5L9Illv4MBi7EB3YVnFotuP
	5ZqK6goxAWcA5Y/NiCjoD8IMfAG7Q4wbAV3Lf4PfpGEk=
X-Received: by 2002:a05:7300:4352:b0:386:b99:8ff9 with SMTP id 5a478bee46e88-389fc9925cbmr2679995eec.40.1797128137870;
        Sat, 12 Dec 2026 18:15:37 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aaae1sm15341918eec.10.2026.12.12.18.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:15:37 -0800 (PST)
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
Subject: Re: [PATCH net v5 2/4] net: mscc: ocelot: fix the offload count of a bridged LAG
Date: Sat, 12 Dec 2026 18:15:35 -0800
Message-ID: <20261213021535.989291-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179712404664.3136.4680133366098754123@kernel.org>
References: <20261212010142.3570196-1-koralilgun@gmail.com> <20261212010142.3570196-3-koralilgun@gmail.com> <179712404664.3136.4680133366098754123@kernel.org>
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

On Sun, Dec 13, 2026 at 01:07:26AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Should ocelot_netdevice_lag_prechangeupper() call
> ocelot_netdevice_prechangeupper(lower, dev, info) instead, so that the
> bridged LAG's unoffloads match its joins?

Yes. The swapped arguments affect every bridged LAG that leaves a
bridge, not only the nested LAG case that the changelog names. The LAG
bridge port is not unoffloaded at that leave, and its hwdom bit stays
busy when no other port of the switch stays in the bridge.

> Can ocelot_port->bridge still be stale here after a plain sequence of
> commands, so that the unoffloads still don't match the joins?

Yes, your sequence needs no error path. After step 5, with patch 4, the
LAG has no hwdom while swp0 still forwards; step 6 hits the WARN_ON()
with or without patch 4. The err_join path that leaves the pointer set
is right too. So the check in this patch does not make the unoffloads
match the joins.

> Is this test inverted? ocelot_bridge_num_find() returns the bridge_num of a
> port still on the bridge, or -1 if there is none.

Yes, since 54c319846086 ("net: mscc: ocelot: enforce FDB isolation when
VLAN-unaware"). The clear_bit(-1) case also needs a member that never
joined to stop passing its bridge_num of -1.

The forwarding hole for a LAG that already has several members when it
joins is right as well; it comes from the same end of the loop.

v6 drops this patch from the series. The ocelot LAG fixes go to net
first as their own series, and v6 of this series follows after net
applies it, because patch 4 adds the refused frames after step 5.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.

pw-bot: cr
