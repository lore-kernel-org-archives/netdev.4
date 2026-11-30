Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016488;
	b=AK2R7zF3JWYxiOj5jHdQOTXD7lbRyztJL4cLQ9lib1R3IhWl2NvFEJDgDszL4D0PJIug
	 ffewB0/rCryI0C92weI1Hlwxg8Rr29WBHBait0p5JEQ4uQ9Cj4w4eedsksacKkmtlcKG0
	 ThW7MM9UiD5alVT9QWVkp6X80bQaQcMNllZUuPYai8MtLqzo9igY1LhNYCxVnV4UXqCWN
	 oN7rzxe48AL508deRpxtfIURP0Bbrt0nIucP6dQgC6wQbqAATqmUFV/Cs8EsIlZ7XvzbB
	 4Et8huUhSZ64rIvEMxxCDVxId6m0vH6okWhc1R26vY8AcSBGkeHDKAejUqwzLC/WiCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=D1GdOwsN8xTjIppwPV5c6f7yow6xqrQ2f7lvehhfMZk=;
	b=VfkrhFkB4KdDgpReZOaYG7jWsZAGZ4Meg7AseZMeDLKE8+qtqNV6xxrynaphnnBax7Or
	 w8xblY1fSWB40HNYpBKIKEuuAFlfZfAKxBJ+JgsS9p0q/Mo8DzSWugFaW5nGj3unrIbti
	 lRjUb26zENnUDV+wUx/G9idFC/SWPC1qhCvjM+6Que6lGjknOti7dezryweaCR2QrcPrc
	 VixzetBEvjNTbpYkExrESRQKJM1BrLpL+3VFhJKkWOVGhwgS9p0z0IhqJX0DHphCy8GJJ
	 p8qB6jZm+i/PlabQ5fN2YuJT5vn5Z8e0FwsInWPMZ7vXJaCSWT2FI/ZIiCd3VOyVrng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qW/YNL32";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7224606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7224606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qW/YNL32
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so6502919a91.3
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796016487; x=1796621287; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D1GdOwsN8xTjIppwPV5c6f7yow6xqrQ2f7lvehhfMZk=;
        b=qW/YNL32FYG2CLTGIkDf9+8fDgmZkjA5//1lfpmhsLKuWP+BQ7ccEy7g2icW3/u7Bs
         HB3axj/8F8F+Nmmcv1X8gOu4Hb1PHvlgS1CK9baAmQnIhg+VECHeY1duX4Ys+6QwSTdS
         jMAl0SdfK9dPw7aTGusQtoBkIhy//qEwvOnWfDjnHSvL6ikDKkPlpIGWQLw54u6gV4kf
         SKtxHprkcY66ovyE9C1VaTN5IvlFHCIQl1S1cLfU3VJcqCWE6QMXsvys336o3nQYvNaB
         AD5Z50GezjxV2WpK0k9bhibPvLm8Fe8LVz1D0+Symd6fbiKW3p9MLCsV1P6Seu0SbuVm
         iPPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796016487; x=1796621287;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D1GdOwsN8xTjIppwPV5c6f7yow6xqrQ2f7lvehhfMZk=;
        b=z/URvwM6DZvQEAgMtpREcYQRu4A0hJw3SqsTZF5/VA5xJ27JnQekOtl8eE237EIAcW
         m2jg5TzWOpoJCq2UkT503cgvIpMRf+jDklACHOeAppQq8nQ2dh0voLRSFrrcVXrxSHvg
         v09Cv4aqVmDwHky22YQv8HUJ65ITzrnQ2Ex+ZBtWMKVw6+SyfxhaQhJKj9sVWuy4H+58
         OHi6+/Qh2otMd79GKemMeCDt5M0bWYc+0b8nSDDhJw+VYNLzvgSVrDXh5j9BRp/WUwAf
         3xlrylLuN15DiRpx9+NGCBn0v1sgccut4o33hXkMsoRCegISxGGLSHQ+J0ySTF9Kz591
         +uqA==
X-Forwarded-Encrypted: i=1; AL+hErE4MkMty327qzNZ0S25xlcLAiRng7u2rJelyHEMKYcCiaNSBus+RCqA4f+ya1g58HzxvNLMv5w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+M+RHOQXwD8Wipe7WtrM1ef3F9ZonVBvrgRac7p61xGWbSCJ9r
	Xbk3716GfEpxeJD6EaeiCbnI6YXOdcjsX5X1UnzjCtkCs6D/UELjKXom
X-Gm-Gg: AZFdTZecl1ffyaRDEb460Rnxukj+rDOxuFq+8f5UkYOl6D3WqAUVaV24JEa85dgqIKs
	WuDqHEG35mL5rm0jCePM35X0g5v8k8H2dkk8M+f7j2NRMQqSUX41sQX3H/nM+o/6MXhuT2nzSTe
	V5m4ft/wxYylZj5zZ7F0INqbtz9Lg9m0rwwm+9sYXxajzcMMSawLYr3ZrbMHGkptQNtzi0r9fsH
	FGETpjkkdci59yfBuLArr1AMRa8SZPOPynpImApJucRaGDHCAfZ7gKo1DdT0Se+iDDR6h3Xfxqv
	OG4hbOpOPLTDmL9Y9RcLKWAHbGwt5HgQ7Zftf7VZvyZBX0rRaVlI0N0UcwSyzmWWNrRbO+MwwaH
	izwOaxT6AQdE7zcSU/qp2TKmuZIl+MnnwWFKeBoVzpqotuqE4pnzt0TjFsZJXX260AWrTQH49W4
	Qp7I8xHK93N899aK3aS9xn96tWyVmDmcowrDL4/SEAV9wqFfJnWLZiVE1PQZwgUSjMtsaEXhw92
	q626TI0SlozNsV2VTc3gHXKYLdBwZGgaQdyUSbYvfOgFYzID35ci6zEKXDZjC4GbFxMlvh9EX3K
	tUdmYD41yZcQsn6GsoXYKSu/IC81F6y6GrAFi6705VDB4DDKRo3dp4QtEkNTnzNSMVfrqnWjLnZ
	I05iZfy5UGDJSWMc1aQNodoAFYajrrWtsFlw=
X-Received: by 2002:a17:90b:4e83:b0:3b3:ff70:4d06 with SMTP id 98e67ed59e1d1-3b41c9b324emr31183123a91.16.1796016486889;
        Sun, 29 Nov 2026 21:28:06 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm7087888a91.14.2026.11.29.21.28.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:28:06 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 05:28:06 +0000
Message-Id: <DN8APJC61A66.1KO9ZDY5IPHWL@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Stanislav Fomichev" <sdf@fomichev.me>, "Willem
 de Bruijn" <willemb@google.com>, "Chris Mason" <mason@kernel.org>,
 <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: Handle unset mac_header in
 bpf_skb_adjust_room() and bpf_skb_change_proto()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Hu Xinyao" <huxinyao@kylinsec.com.cn>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>
In-Reply-To: <7917559651CE563A+1796014802.205272-1-huxinyao@kylinsec.com.cn>
References: <7917559651CE563A+1796014802.205272-1-huxinyao@kylinsec.com.cn>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Nov 29, 2026 at 09:00 PM Hu Xinyao <huxinyao@kylinsec.com.cn> wrote:
> On L3 interfaces such as IFF_TUN and wireguard, ingress packets enter TC
> BPF programs with skb->mac_header unset (~0U) and skb->data at the
> network header.

No. Both drivers call skb_reset_mac_header() before the skb gets to tc:

  driver     where
  ---------  ------------------------------------------------
  tun        __virtio_net_hdr_to_skb(), from tun_get_user()
  wireguard  wg_reset_packet(), from wg_packet_rx_poll()

skb->data is at the network header at that point.
So skb_mac_header_len() returns 0 and both helpers work.

> Found during a GLM-5.4-assisted code audit and verified manually against
> mainline; compile-tested only (not triggered at runtime).

It cannot be triggered on tun or wireguard.
Pls don't send fixes for bugs that you didn't reproduce.

pw-bot: cr
