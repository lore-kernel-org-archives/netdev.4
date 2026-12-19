Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703326;
	b=ygYhxAufu4XJH71UozzHhf0bTJQb/byQISIWUKvKKumTwGwnDjQwFmKmovjPtSONX8dK
	 enYpZGCJPwRWUtxVGB9GTDCUHJqmQ4usQIkNhZy9vhcPp3OhFn9uFg3wQ2nOyhKmPmk4s
	 cSe5336ZSyrCmbpy0U1DtSny0fpq+eyQF5KhEawkl6+oN6twId8uKkqjN2zSNV3rueGmE
	 h61J1JmS4dmMjS3s+oM1O5u7b1wKGe+eue2+dHpIrcTiQfOZMzlNsSvLfCoyxN/wvJLkc
	 2y5V6zGW8g1uuMYOjIcP+LKK+imGTEh5v20l5xyJLmbPmm2quSTYNdbe3JyP51EBSrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=heHdOYlhnBvhSCiGMw/gLmmZCCnvsyOHYo/9brZqcYk=;
	b=op/FdJBUe5NzPLfdXj+xMZyiP+O0gA/tP8Rwb+5nXq5LdzObKwI45HhvN0MHVq/jK7eP
	 lj2bArmWcUOs+4Ua38tC8tis5UM1QGkYo1Fer6723ZVtPjHF0Ps7uhJjijvYRg+Ni1q27
	 dzqDo/cp/B5NTmIWzMdcLK+ly6p0xXBNP8Tzm05021eYJvGNh6e/aBYyi+7vSogVE9GF7
	 yz1YJwU+bCCIZSW/+E2eOsPfAWyNqCUbL83Edxi9XutnbJaDhzfCIey+ow23k5WcbkG97
	 bd+8xOosqL7ZBQKzSwg/rbBNek8I7MRydZ9wk/5hsp7R8+ux7T/jlGaXklMIuev2cHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=GQ+7TjuT;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53148606A336
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53148606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=GQ+7TjuT
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so3800473eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797703325; x=1798308125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=heHdOYlhnBvhSCiGMw/gLmmZCCnvsyOHYo/9brZqcYk=;
        b=GQ+7TjuTZ4feX+GDlp/LkPux7E+aNkN+x1KfjcPj/a8OCj18LggxroaV/j3qQ71RC7
         wUJdwdIF7e6tfcZVmX12r/b7Au4i0KCvc8QUFFL4EUBjh6Eo1l9tJ3OFhTiTggY8TKzi
         TyMlrDs2j3Xdv4PQsaHT2FGbM3SIZSWKyRmpw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797703325; x=1798308125;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=heHdOYlhnBvhSCiGMw/gLmmZCCnvsyOHYo/9brZqcYk=;
        b=tj+l/ShztA5lAzBaYJKLzr5YsJBYsE9p9A4DlrZvXMh9SoGQ3W0HWuB1ud1XCOQ3O7
         prrKWsxaGYNYvcmPK+6EzNLpg1cdQS4i3haaSsMkR7yurO/G9LS3M/9qC7rn2w2cBTyl
         J4GrVgSq3XAFAXml72PUznvpwCeuBSq9zu6+qK4HgPDijsLuldLK2KjBRxM+6P5q36tS
         oQ/Gk1BZnOGF5igqFDqir57x1AEJA9xKogwESnGze5BEyXvGdygIZvnp8csshe6+Vgtq
         s6cXYxsS7FkRN7vsOOcEpX3Ur5ympN0idSnhW3p7hG56ot1efGw3x8gHCS2oLP1vhNOd
         InKQ==
X-Forwarded-Encrypted: i=1; AL+hErHygNIzlIAPpOpqldJIbjl6I8kXz0QuHM4osV6hYF6R8YI8mZS3vZgDGaruGKu6bZagFR9LBoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsNgdlWktIcKXgRQxWE4pqCwn1wIEFdzO9FfH/aIMJUCS8c0oX
	auw20olutQgQhf8zpSZalyfyuvsq8fST1YiZzy+5T4O77BcgwX6D9oF+jYqI/rUB5g==
X-Gm-Gg: AZFdTZcaOogyRHZITK7f/t5J7hBO4iKxhxUVoMAgHQHq4ocG3OjgCU7g/Z/ynF7cLbd
	I4paPdh8lii6AE0E6UR6lCnQ6T+dGCb68g8xu4MsUiORAk2aCAo2Mg129c+YLfNIasEMVAuGpRj
	6ZaehF00QGHDHT8M0dqTLO62EM7KJnb8LBlV82TrikI4+ccFM0T3FsDy9gIRlEuwRYv41w+oeg1
	I4gupO2Fzw7Lkm705aimeyw7Vv7XlbHkZSeg6LcipgRN+JutYtFpNMwA2KIgeU4FIgUg5BsMx7j
	IVhlnuvQwyBSzC3GkinI2SjWwIBANHxYaSAzxV2lp2j265ZagMGGbCvL2YClNqGRA8cb66cETsf
	r8+LlJy8LWk7C6OtTDgwhC0Ps/Iw7a0qcy526bY4eMZNyfPOeEuY/Y2XBQtjF6uFBGQW1ZQ49xJ
	r3pz9RoBaZg7G8iHDaFILMhY/WcBBciqN+K2eet8XohyGw9QC7aJs6F0yg/jhKR/kg9AuSMZgJ5
	mhB6zszlMCYnR/gBgBdWSKRNGVpX7cZXYTr1N1O0UlEtXUHr4060GMHN10T5HX4sHgWZSnNCX65
	LhLV9SojRK3i9GKfF++mRxf8mRue7NMpO3IfQnEilbcmNcxy7ckQVVwRvOLZ
X-Received: by 2002:a05:7300:80d0:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-38a9a38e98cmr3258929eec.19.1797703325393;
        Sat, 19 Dec 2026 10:02:05 -0800 (PST)
Received: from ?IPV6:2804:14d:5c54:4d67::1c9d? ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm7994462eec.14.2026.12.19.10.02.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 10:02:04 -0800 (PST)
Message-ID: <9086aa9a-d8a7-4d55-9403-6c46fe6ad42e@mojatatu.com>
Date: Sat, 19 Dec 2026 15:02:01 -0300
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
Subject: Re: [PATCH net] net/sched: cls_api: erase block->ports using
 insert-time ifindex
To: Xin Yi Hsu <xy@heapracer.io>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
References: <20261218052448.2344143-1-xy@heapracer.io>
Content-Language: en-US
From: Victor Nogueira <victor@mojatatu.com>
In-Reply-To: <20261218052448.2344143-1-xy@heapracer.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 02:24, Xin Yi Hsu wrote:
> tcf_block->ports is an xarray storing non-refcounted struct net_device
> pointers keyed by dev->ifindex. tcf_block_get_ext() inserts an entry
> using dev->ifindex, and tcf_block_put_ext() erases it using the current
> dev->ifindex.
> 
> During a network namespace move, __dev_change_net_namespace() calls
> dev_shutdown() (dropping the device's Qdisc reference via qdisc_put())
> and then updates dev->ifindex to the new ifindex. If another reference
> to the ingress/clsact Qdisc is held across dev_shutdown() (for example
> by a concurrent unlocked filter request taking a Qdisc reference in
> __tcf_qdisc_find()), the Qdisc is destroyed and calls
> tcf_block_put_ext() only after dev->ifindex has changed.
> 
> xa_erase(&block->ports, dev->ifindex) then targets the new ifindex
> instead of the original insertion key, leaving a stale net_device
> pointer in the shared block's ports xarray. Once the net_device is
> subsequently freed, walkers of block->ports such as
> tcf_blockcast_mirror() / tcf_blockcast_redir() dereference the freed
> net_device, causing a slab-use-after-free.
> 
> Store the insertion-time ifindex in struct tcf_block_ext_info and pass
> it to xa_erase() in tcf_block_put_ext(). Because the Qdisc retains a
> net_device reference until after ops->destroy() completes in
> __qdisc_destroy(), the entry is erased before netdev_wait_allrefs_any()
> can release the net_device.
> 
> This issue was discovered by an AI-assisted code review agent and
> validated on an unmodified v7.4-rc7 (c562ba94045a) KASAN kernel in QEMU
> without kernel modifications or error injection. A standalone reproducer
> is available and shared separately in private with the maintainers. The
> fix was verified against the reproducer on a rebuilt v7.4-rc7 KASAN
> kernel; kernel selftests were not run.
> 
> Fixes: 94e2557d086a ("net: sched: move block device tracking into tcf_block_get/put_ext()")
> Signed-off-by: Xin Yi Hsu <xy@heapracer.io>

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
