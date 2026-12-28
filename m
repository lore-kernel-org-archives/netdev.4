Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465204;
	b=VR9NpAx3Y71t3CAFx6YRbAjI/2vbyGxAW5GXyjIHixxifmr05m+btdCPlTT0F+tzPEDA
	 T8tuYeDYCpdBoFH5XiVWksBbo/y+EE2xf+yvJaQyRqbf4aYcxcuMWzTOxQmpx1kGDP62T
	 0FDD/j29TnKrRMflr0/VIdSg6AbMbQwmafBWUDyt/t52SR7VXRtYF7NnHmquO8q89JeiT
	 Qr+xZ3SNrMT0nki0YkcYNYt9Zuy/ALtz6FOaH+SiwgMK/kcdrScfGeSFORqJC7bftIMW9
	 H13w5U4BcexlpppCD+mGKuBxgJbxsJ/BJjQ3oamaq2h49/NnUReeHY1SWmUgQhN3Ekg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tqfBcdFp+sYdo44le5fE1aVE7xoM7/wXPcA/ZmPkD7Y=;
	b=02CKZpV7ZfiYnlIEjf63g90SphQIXgqDdiVwtCpNj1lK9zpdqjBDPI+GPRCpb1BKiiIG
	 WyyAvQ2G0ubBp3k2eZuQIloRlsdyhEPf+L3WLsVb9nWWxddsugftVcbiy4s1b5QG2w1Dq
	 aAEjlC3EgzbgEzaoMpjLHdXS5MRMaod1BKAG7mjlse+BIqP0UV/BA/hWOd9QWJj3NTYXo
	 kQltY2O1xER721/t/c0P+5XHv2Ktegpg2/yfT3hckHHgFC3IujpFMEHqVZHVlmDhCi/Vf
	 BXdjmcfKdlk/cRUesnSZNTr+K2edfbs8cIxGPnCs8Qf5/N/uZNB0SPIMkD4vHxHEAIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=bQgFIkZ5;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF17606A697
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF17606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=bQgFIkZ5
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so5755319c88.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 05:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798465203; x=1799070003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tqfBcdFp+sYdo44le5fE1aVE7xoM7/wXPcA/ZmPkD7Y=;
        b=bQgFIkZ5UDZU2y7/mAqrXx2k25BLKpvOXhKQsZWgzsMvSE5ng0qlxovVSSll4R+V2X
         xUs7fxeUjr+3SvFVkQGX3PoPe79yiHhNL4WLCClYs0gBM1ji2tft8Ag7i+Li/0Tgsnwz
         /+eqE2NLm4zSLeMVhGM26oq6TuGbiUWJeeofA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465203; x=1799070003;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqfBcdFp+sYdo44le5fE1aVE7xoM7/wXPcA/ZmPkD7Y=;
        b=KHz+MURpzwmlD7ZKL+Shy7D/RfTs9b0ixdTAaSkOfGdLdtNKxvexPWhUq1uHPhRFzN
         1ZrtMbrmlijzLRh/RsTnw7H0951A1plmQBDtOc8VUT03Tlgw+ykdksYOSVkviYLCDHVc
         07n0PGVisOjy95TdgEsFwdBYAfNPjREtFTAISAxUbQWGqP9jbnwJc27gtOIwek0zzs8z
         /Ou1jM/9Qdu7m+/OzUSjrr6g+tajMA2HFmogiedPNwOgwVOrndF4biE0cLzWX39aEvyh
         09PdbDV2+THMtUj11cl91PpFeRC50JtdJU9yf1HWOZZRMADtZQsKiMcJAMxfOPsIcfix
         PuFw==
X-Forwarded-Encrypted: i=1; AL+hErHrhfBM3NJnIBRL2h4mGkYvlfkd0Dwp8othzhhSGrrITa52YTS3dQqlOFJMi7xfJPi+vkWmlXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmNAVUFqOq9cMOIvkXLlyd7unIiQGB/TAZ1yvM2mMU3QlBhZgt
	5k0SAd3vX8Qnc30G2tAFjiVF15mmcJbxAit8a8BG9IQAHr+cjrHeHjaSocbldQFAqCrc3Ap4/8E
	6EpbdTQ==
X-Gm-Gg: AZFdTZduo6LuoLFyOYrrIEtrm34apIH/yQBO/Mv5DOcjFr4aaVEJz4VGNGhdfipFrml
	+8yaPUHFgkMdKW+6MVHaa1Z7L6fmg4wz9G5ZbSM0k2EV6YKdBOE8/I0jLVr6Vugsq7IBAWNSFVM
	9Jtya49Ot3q84z1OEUad9C4hpflI8hrYISf3P8pl4u/7UeARsCOLC4MquymO9T86L+QjM2GHHr+
	t8a+gwbPnyvBebdkesg3VIJ+is4NJwktgiYvjWg31Iadw1/dHKITtnM2tIeWEvG0yXfWV6qo/uV
	w6e0utdnyy/WP9EH0qX7AsEDktttw3RYDuwgf34OeK1yI3vAD+Oxkhvqxf51yiYDZ+yOFlGuQbZ
	YN4tzisI0UYy8pC5u61IPQb2qVFuWVPh0BkA+nqa+21omMyARvoeb97T/GA7c69i10Pt60ClCYi
	f/rp/qbj54LuksbT/hcH+TpLJ/72DinkUBs42LgJhyA2yfrpapmGTr1Vg7hOtsyl8/Kzz5LLG1P
	YxisTtXWIsPXpPRgz9lkQAaN3FDJBOntwL/rdcyFXf6V6gOMYBtgTt9H5alFgXXWs9lP8rL2fwK
	Xm7/bgNWFtxZV5x6J5VKGPrkvsrWUVnRrLbSJ2gmvzvwrlr5nR84h1MTHgAb
X-Received: by 2002:a05:7022:785:b0:1ba:a4:a0a8 with SMTP id a92af1059eb24-1c9b7bc7f14mr33604886c88.27.1798465202635;
        Mon, 28 Dec 2026 05:40:02 -0800 (PST)
Received: from ?IPV6:2804:14d:5c54:4d67::1c9d? ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm95029067c88.11.2026.12.28.05.39.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 05:40:02 -0800 (PST)
Message-ID: <18a2a619-7896-4d16-b160-eb388eb693ab@mojatatu.com>
Date: Mon, 28 Dec 2026 10:39:58 -0300
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/sched: sch_frag: fix use-after-free when
 fragmentation is nested
To: Minjun Choi <sbfmt06@gmail.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, wenxu <wenxu@ucloud.cn>,
 netdev@vger.kernel.org, stable@vger.kernel.org
References: <20261228122510.1293-1-sbfmt06@gmail.com>
Content-Language: en-US
From: Victor Nogueira <victor@mojatatu.com>
In-Reply-To: <20261228122510.1293-1-sbfmt06@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi!

On 28/12/2026 09:25, Minjun Choi wrote:
> sch_fragment() keeps the dst, the L2 header and the cb of the packet in
> per-CPU data while ip_do_fragment() sends the fragments. One fragment can
> lead to another sch_fragment() call on the same CPU, for example when it is
> redirected to a tunnel, the tunnel packet is fragmented in turn, and act_ct
> and act_mirred on the lower device reassemble and forward it. The inner call
> overwrites the data, and the remaining fragments of the outer packet are
> sent with the wrong header and with the dst of the inner packet. The inner
> call has dropped its reference to that dst, which can have been the last
> one:
> 
>    rcuref - imbalanced put()
>    BUG: KASAN: slab-use-after-free in dst_release+0x2e/0x1e0
>    Write of size 4 at addr ff11000007efba40 by task swapper/0/0
>     dst_release
>     __dev_queue_xmit
>     macvlan_start_xmit
>     dev_hard_start_xmit
>     sch_direct_xmit
>     __qdisc_run
>     net_tx_action
> 
> An unprivileged user can do this in a user and network namespace. On
> PREEMPT_RT the inner call also takes a lock that this task already holds.
> 
> Keep the data on the stack, together with the temporary dst that is there
> already. Each fragment points to that dst when it reaches sch_frag_xmit(),
> so the data can be found from the fragment. The per-CPU data and its lock
> are not needed anymore. This adds 72 bytes to the stack frame of
> sch_fragment() on x86-64.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64: the
> reproducer does not trigger KASAN anymore, also on PREEMPT_RT, and large
> IPv4 and IPv6 pings through act_ct and act_mirred are reassembled by the
> receiver as before.
> 
> Fixes: c129412f74e9 ("net/sched: sch_frag: add generic packet fragment support.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>

I believe this one was already fixed by Jamal in net:

https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git/commit/?h=main&id=11329569f37b83539d891c1ea6431a370ab2329d

Can you test your reproducer against net?

cheers,
Victor
