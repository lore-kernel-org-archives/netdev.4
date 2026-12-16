Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423061;
	b=m3N2MGsmTRiIU3Crx1d+t3m8u6hjm8VLnsVx/nfMBoxU5aBfFUg3CmGl7hFqVc1wgXPc
	 G9aj0EMP3n7jtznY6MzQOg/VO/Gnu4WB/lUrm5dPHGCqXpj7DC8PfFGlew1/ivaXL/esh
	 f9zbmX+oUgnXtV8wg9B4CrqHgWZwWEtYZJMQmKAgg4EEBa0KPcqwXYylyAd7pmlGrCatC
	 9XI4O9VYFRTuCGg/COLl1xSiE6l0CJQUQeVX+lfxXuq9mG4WqKjCrx2ZNVzGShYFbgmSY
	 ioj/yKGe1eAxJk/C1ugVY/f5ohcte2j3UCyCqrnnOQW61ZL5jrTJ8HoucKlXe/gbhrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423061;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0XIgdDQBEZLMFpyQKdsKQwtj59tEVGiqZoHVu9BOjm4=;
	b=s1xc4FOk+Ms27raoqiuLzh6MyCIwnSkaKewSvxmCtkzb7THyV+DjMKzdl0DoHAd1kBAk
	 0xNQfkrJsGbiRPcUZnW5nM6a/4kUbem47HnFmhOkzhywNMYg09IN13v/oiRDZbtYNK5+P
	 vru8Hvw4p/glsDCapwqpU7mHDx2DAb993ZAEGcjG76Py74pQKLst8wJfsuIUduPxs8TYg
	 eUULVVoByXmL0m7REnGQxeVlAVZ6QPr/I+rA2ebF3hTEFsR2Y2xfdTnAcI4xvEdvzmn9O
	 wFFbNQEd39IUPK0z800YtdSNxStAYY4sTamrhTKnd0MvYPxL1bSYx/yHPDeF6x+bkPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzeMXnG4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D38606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzeMXnG4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ADE51F0156A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423060;
	bh=0XIgdDQBEZLMFpyQKdsKQwtj59tEVGiqZoHVu9BOjm4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HzeMXnG4ntkEeaedhe8sO0yOX+NOFnzeAj89GOXWzMD4s0tug0qIjIxAgOID49xYt
	 b7BHvu2Kdss48Tb7ZIJ+4Dmz7XZgbR3yGlXLngF/2XC1BSIIm9XvKXj4nBY9eiodv4
	 ZtvyjdZXD0MrF0WtSKPTgJcdHuoNDRn4JPNYj1tLMTF29zUuBFEMfj1yINw0x+MGY3
	 0pyMdv5rYnYxDpxei6nQ36HxYdelg47G66sieYT/dLcMrzoeq+LMJ31fayhl6DzDX6
	 yUFTE0H9Gj0PBacdSEXegz1b3j8xtICsPweWXg8PEXXtjFZ9s8b0QUZu7Vzy6mVc6N
	 6F05gME7ZtB/w==
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4d3dc583029so1164709fac.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:11:00 -0800 (PST)
X-Gm-Message-State: AB4q+uH0u0NKK0VEghYTz4PuziQQ3xv3XIgOZbS+1QCwiCBgrYHxVtE2
	rjiCt9Sfpu/rGWGljAvU3ALkfVx7P8jt0uhyCtqaa45JF8XapotoN7RHkbf6fEoMGZCHWYzw9IV
	tFbG+i9YzaGUUGIfyQnOKQBnNXUywZSc=
X-Received: by 2002:a05:6870:6b03:b0:491:8695:3323 with SMTP id
 586e51a60fabf-50923211ccamr2232087fac.24.1797423059512; Wed, 16 Dec 2026
 04:10:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CORE-J9UK.v2.r0.20261205124820-1@mojatatu.com>
In-Reply-To: <CORE-J9UK.v2.r0.20261205124820-1@mojatatu.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 13:10:48 +0100
X-Gmail-Original-Message-ID: <CAL4WiippA+6rp=ONDg8LTjzLV+puHBjQ=Pyh2JevpPy2mvSM1A@mail.gmail.com>
X-Gm-Features: Aa3M54qjYMW3dm9LmipNRJJcWSwVwu08qV063fFW_avQFlX7T7fFlXDryVLbyKM
Message-ID: <CAL4WiippA+6rp=ONDg8LTjzLV+puHBjQ=Pyh2JevpPy2mvSM1A@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: neighbour: skip the stale dst lookup for
 a redirected skb
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, bpf@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Jiri Pirko <jiri@resnulli.us>, Victor Nogueira <victor@mojatatu.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le sam. 5 d=C3=A9c. 2026 =C3=A0 18:51, Jamal Hadi Salim <jhs@mojatatu.com> =
a =C3=A9crit :
>
> Alexei Starovoitov suggested guarding the re-lookup in
> neigh_update_process_arp_queue() with the skb's device instead of changin=
g
> every producer that steers a packet to another device. This is that guard=
.
>
> The issue:
> neigh_update_process_arp_queue() re-looks the neighbour up from the skb's
> dst, because shapers, eql and sch_teql can output a packet through a
> different neigh object and it has to be reinjected at the top of the path=
.
> A packet steered to another device by bpf_redirect_neigh(), or by an nft
> "fwd ... device" rule, is parked on that device's neighbour while its dst
> is still the route that named the device it arrived on. The lookup return=
s
> the neighbour of that route, so the drained frame leaves the parking
> device with the arrived-on device's source address and that route's
> neighbour as the destination.
>
> The Fix:
> Skip the lookup when skb->dev is already neigh->dev; the parking neighbou=
r
> is the top-level one in that case and can reinject the packet itself. The
> condition never consults dst->dev: teql still takes the lookup because
> there skb->dev is the master, not the slave's neigh->dev.
>
> Some context:
> A route for one device is a normal thing to find on a frame that leaves
> another one; bpf_redirect() and mirred have always produced it, and the
> packet has to keep it for the xfrm, tunnel and lwtstate consumers further
> down. lwtstate, NBMA tunnels, the route realm and ICMP errors are
> unaffected, and the fast path does not change.

Reviewed-by: Eric Dumazet <edumazet@kernel.org>
