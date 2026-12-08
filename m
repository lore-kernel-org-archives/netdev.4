Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689908;
	b=WBvbmd95lycT8XupDZY842cZswBWM6/IZgGTXSNYi9smPd4tKVY4CtlakO2L8vWf+VIs
	 x6aIBgM2sp96BYGLUFYmJ3KLQlgmwjq/Js+1QMDjDscdVXNBgy2a2Qm4r5SQMiKyisFrN
	 MC3tBPaJjU+6cm/mlDQWMZzbaQvDorUS4D2T2mVv2433Y/Igeg8iGqIgP4sjgTAggt1bp
	 TRNCV/yZLH/7MuWNHPgRV5CeSKtJluQXZLebWJ++I2ic0yeAl3YgweHczxKKO2GJejsYk
	 b2Z7y5/Z8yG9yZSw753FeuAr0mXKMElJILac6lh7NHycZNXhH6La/uvcdwNFROzOA9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iHPoltWvkUtXTMRFaRkBdO1uLLn9CTYBFC6D/tNXl4s=;
	b=TA5hJbe7bqaPtz55qajxhBB9QxipAEzJMFHYQUKUiUVWJwXJih79VrnGI8KXGgnNSMXW
	 YqEExPaTqPi1p2L6vl1M8gy+5cLrpLyVlG+9G0tpC5fYCw03xO2X1DQ7L5qXiV1zkr9Fl
	 MOpiDKAbesGlBHFZGFi/h6Qa1aNgWWhW2b7ofgm96mUuwmsaMIdNow5yrOqWlZuJMASe7
	 b+9RdHvnoXm62NUEppXduNHj/N0VFouyxf4LYdBa8BgIZA2HgfJL9gQsy9IjRl8akHP1v
	 N/FvGmH2bcCJA5wuUiJ/faP2bJIYBBMXO02DZo2pgFdCNHClPh+jpvS+inyGEsdXrtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Osogxm39;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340BA606A6B3
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340BA606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Osogxm39
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213659143bso82122036d6.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796689905; x=1797294705; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHPoltWvkUtXTMRFaRkBdO1uLLn9CTYBFC6D/tNXl4s=;
        b=Osogxm39q4kCW0ocJFAxxMMvwg7ltbzWGJ0xFNkMoZAQK4Kaxin/gggGRBZTkueTDS
         /UXQFo5htROyJZL2I+O5nmvAe9W/mF0SkfaT9GKLATHOxeb98TyaV2NGJCT5758wdQT9
         2lxZ/933PQJR/u5GrXb5ck+uaEdKOcNbqjegJtulO+ULz6G30nqHxs0A3OVPYuf+92Fk
         W+8F+F7RxCmTLAx36F2n1Uk8m2HiwbV0PIzfx/Bvu4ISzHmqQJGIPxZ19T8lIKy8oubf
         xNee2tSQLPRWTrQX5Gjwxayq3y3KOZyIMftMFGT+qCUFco6tJSlMBy0piJ6payxNxkMk
         MQfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689905; x=1797294705;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iHPoltWvkUtXTMRFaRkBdO1uLLn9CTYBFC6D/tNXl4s=;
        b=ZdHQcHc3po9UD7IXMED6dB3qqbFhubTcMb5GfZHgPMEIDuxyT7BVMqXbbo9QDMp5e7
         c1PZ9bz0n9wGYGyNhgeE0XAoHaMJoJNURVj42AiCnWPHQ/VCmyMCmwcAVgh9kF99fAjj
         By2+l0YighzRfZjJTM9o+bFh6QujEG2V47sNX0GEm3lklKzwZDv6ziaC1Iq7NpdHWZmL
         oJxihHEodzFIl+AyVI7gpefraBEGAeamqMjl7+c2pRX+v8NJQ6wwTpAqdJ8Ah5A5bW8r
         ob6yRci2WXqUzNZ0GhL0YOSmHUEJJmXrP07gYlFxNwqeLK5gxXldyFMkBeZL4adn/5Ao
         di+A==
X-Forwarded-Encrypted: i=1; AL+hErE+O6ugwTCZH2MZw3WTCW5Gujn1yGgtZAVzX64aY4WjWgh9Dqlp/58aUTxaIQmsKuqGbyDYPMY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PBhX3Efs0PQ/Nox3ex3AJzJ30zTgDnrbnu7U+eJpxe6Eos5HM
	/HEUwH7aQKXLn8ncNxMHiEaBSpp4UOjyHOG00VlcesrfQMr603vvKKz4NAA0MRKCmF7atFo94kW
	K3M/r64I8XA==
X-Received: from qkbd22.prod.google.com ([2002:a05:620a:31f6:b0:945:e9b7:7c18])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3190:b0:93c:2c15:e510
 with SMTP id af79cd13be357-94a82dec593mr1844880885a.37.1796689904766; Mon, 07
 Dec 2026 16:31:44 -0800 (PST)
Date: Mon, 07 Dec 2026 19:31:44 -0500
In-Reply-To: <20261130-rtl8365mb-ets-strict-v2-0-9639f6f40499@pengutronix.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130-rtl8365mb-ets-strict-v2-0-9639f6f40499@pengutronix.de>
Message-ID: <willemb.db3cc3627685@google.com>
Subject: Re: [PATCH net-next v2 0/2] net: dsa: realtek: rtl8365mb: offload ETS
 strict priority
From: Willem de Bruijn <willemb@google.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Linus Walleij <linusw@kernel.org>, Luiz Angelo Daros de Luca <luizluca@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>
Cc: "=?UTF-8?B?QWx2aW4gxaBpcHJhZ2E=?=" <alvin.sipraga@analog.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel@pengutronix.de, 
	Oleksij Rempel <o.rempel@pengutronix.de>
Content-Type: text/plain; charset="utf-8"

Oleksij Rempel wrote:
> This series adds strict priority egress scheduling to the rtl8365mb
> switch ports.
> 
> It uses the ETS qdisc interface, as ksz9477 does for the same setup.
> When ets was chosen there, the priomap problem described below was not
> clear. ksz8 uses ets the same way. Solving the priomap problem in
> sch_ets later is likely simpler than moving these drivers to another
> interface.
> 
> By default, the driver sets all queues of a port to weighted fair
> queuing (WFQ) with equal weights. No queue is served before another.
> 
> To enable strict priority on a port:
> 
>   tc qdisc replace dev lan1 root handle 1: ets strict 8
> 
> The qdisc must have as many bands as the port has queues, eight on
> this switch.
> 
> To go back to the default:
> 
>   tc qdisc del dev lan1 root
> 
> These commands change only the egress scheduling of the port they
> name, also for frames that the host sends on it. Frames that the
> switch sends to the host leave through the CPU port, which stays on
> WFQ.
> 
> The ETS priomap is not offloaded. The figure shows how the switch picks
> the egress queue of a frame that leaves on lan1:
> 
>  lan2 (ingress), forwarded frame          host, frame sent on lan1
> 
>  port default    PCP        DSCP          skb->priority (TC_PRIO_*)
>  802.1Q prio  (trusted)  (trusted)                 |
>      |            |          |                     | priomap
>      | pcp_to_tt  |pcp_to_tt | dscp_to_tt          | (TC_PRIO -> band)
>      v            v          v                     |
>  +------------------------------+          +-------v-------+
>  | traffic type (TT)            |          | sch_ets band  |
>  | DSCP > PCP > port default    |          | strict: 0 1st |
>  +--------------+---------------+          +-------+-------+
>                 |                                  | software only
>                 |                                  | DSA tag, no class
>                 |                          +-------v-------+
>                 |                          | CPU port      |
>                 |                          | default -> TT |
>                 |                          +-------+-------+
>                 |                                  |
>                 +----------------+-----------------+
>                                  |
>                                  v
>                      +-----------------------+
>                      | TT -> traffic class   |
>                      +-----------+-----------+
>                                  |
>                                  v
>                      +-----------------------+
>                      | lan1 egress queue     |
>                      | strict: highest first |
>                      +-----------------------+
> 
> The switch and the ets qdisc use different inputs:
> 
> - For a forwarded frame, the switch takes a traffic type from the port
>   default, the PCP or the DSCP. It then maps the traffic type to a
>   traffic class and a queue.
> - The ets priomap maps skb->priority values (TC_PRIO_*) to a band.
>   Unlike mqprio and taprio, sch_ets does not set the netdev traffic
>   classes (prio_tc_map).
> 
> The driver therefore does not use the priomap to program the traffic
> type to traffic class map of the port. It cannot check the priomap
> against that map either, because the two maps have different inputs:
> skb->priority values on one side, traffic types on the other. The
> driver accepts any priomap and does not offload it.
> 
> Tested on an RTL8365MB-VC.
> 
> ---
> Changes in v2:
> - Link to v1: https://lore.kernel.org/r/20261124-rtl8365mb-ets-strict-v1-0-6ab01ad545c8@pengutronix.de
> 
> ---
> Oleksij Rempel (2):
>       net: dsa: realtek: rtl8365mb: default the egress scheduler to WFQ
>       net: dsa: realtek: rtl8365mb: offload ETS strict priority scheduling
> 
>  drivers/net/dsa/realtek/realtek.h        |  14 ++++
>  drivers/net/dsa/realtek/rtl8365mb_main.c |   8 +++
>  drivers/net/dsa/realtek/rtl8365mb_qos.c  | 107 ++++++++++++++++++++++++++++++
>  drivers/net/dsa/realtek/rtl8365mb_qos.h  |   3 +
>  drivers/net/dsa/realtek/rtl83xx-qos.c    | 108 +++++++++++++++++++++++++++++++
>  drivers/net/dsa/realtek/rtl83xx-qos.h    |   2 +
>  6 files changed, 242 insertions(+)
> ---
> base-commit: 81159a672c331993566a12ad8e07532b38355cba
> change-id: 20261123-rtl8365mb-ets-strict-113214ad321a
> 
> Best regards,
> -- 
> Oleksij Rempel <o.rempel@pengutronix.de>
> 

Realtek DSA maintainers, PTAL
