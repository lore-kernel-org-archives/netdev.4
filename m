Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584357;
	b=C0BWf0pQ61Tt1QVZEDeGCXUeYKMg2L3f6f6o1u+JJ71aCyhZfVtcRUQGo77pju84/7ol
	 8matSPvnO7ajEZ7XEiK1n6oGySQH5iTEl//XXd6ZTZ0/3DOfZmLF8l0xzylafZRz9ijfx
	 5pHi0a14TsuHpSpza0l4VleT7+xjSC9DIIMHfKJ8kMB+oWqBPUDir+7dbz5TRQf0w/Vme
	 0JA7i2H7e+6nFEmJhkShfdCaiVMqhjVTAlxlE2d0yL5qOxVe/vvIG3Dm2qOsVcQwrcMc6
	 KNyxEpYiELk6OlbXrYZr9QhBsOqHrYXFewNNSA6z5UQSWL5hyhnmSq+wTjwFfWHUJqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2K+f0e7/UTvlcmZRFpBYFjAN7e294jxdPz72gHlmkl8=;
	b=B1WDJRzwhypkwS/+x5CSMFiwhFljcHrYSgi6zaCPdWQGCojbaNQOnrFa4psztlWhryb5
	 W7Hjxl/vXYr4WecEL2mGjo26RPpmtiIsqH8Iuoaer9ZSHNEhavby0aaKEqnQJt66kuhYw
	 KosSUmhj8FADP798DUG1RaniMvlXxrlxJJe5wzZBfGxNxlS9qHYSjNevXGh01RuAMyLm3
	 7fGeuLtn8jD6toN1rEOGFfL3DqkeRpqtoyqs57h1B4c0Gwhja+KD/GfmYkgPbDKfVIMtS
	 9Mwg77HWjYxOPMBlt1vNuU73E3WZVNuP+r5MljY4rKpOUwCHcDhbdpTBeJHTVuNKjsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=cJ6w3nx5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D21606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D21606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=cJ6w3nx5
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso221479b3a.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:59:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797584356; cv=none;
        d=google.com; s=arc-20260327;
        b=IHNt1KkGW0r6Yy9E0+SQzzsViidRaBRNzRyRB0gSU4BsIJfL5yoXPrVq/SOMjG6I5R
         DamlGVKenypNjSa6voFn7Dx3823PGbzxAKgdIAUSgnS+Dn2zJIoEhge09BRIOVo/R8HC
         xb1EomlQ5Tgv///GQ6nHR+wbQeFXLBAr8W+wrforot9J13ppZfCCPXccNjf4tr+kGFGv
         INzGuQvr3YqSFBx1IcEe3w5hCHBqc085/OQOd17LVLy+xk3XpHRKqFE4XGIxrgetwuk6
         ej4sHw9aV2j6AD6jjdeDCU+33F9vrlJ0/nbrLv4XIWNAP0A9pJSSCqjbUgaIXTSez4kg
         6YPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2K+f0e7/UTvlcmZRFpBYFjAN7e294jxdPz72gHlmkl8=;
        fh=oSg89C5y7w9UbYvVI7EF2JJHBMuZKIv5SukA7wmv4KQ=;
        b=E5fE4yJpYSa8LBZx850OaRFUi3K3mBWprm1OkXx30pGLoNnwoKa2cVp7/08NJQSE0n
         7yPkMogfN1ljnS7idqV/C1VvoTZkyuGpccWrWKBQDpdZFmSCa0Cj/ihTgIrgtvRVPctV
         keeOVCPvlU24JkA4lWNalaUxu3FI/9uPWyPiYtIx6TOjaRi/AXUnfrcr3/Hqe11qXQu6
         YDJPcbqAXEzpHptZ+xPNyBJaw91yjWe5CcvAlA1uzmfeYJCbichtpcD5qcTCwxWDw4sr
         AO/I/fUgk0H0xx3LbwFUhAgRqMglluJvR0LhZAWe8TaeV8U4hmWg3wLR7sToosTS7n7b
         PTJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797584356; x=1798189156; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2K+f0e7/UTvlcmZRFpBYFjAN7e294jxdPz72gHlmkl8=;
        b=cJ6w3nx55WwNV7o4l/YMOYlpwL/gP0liMbCQj0UThlcywFPtFMSG5hBVTDz9m391kC
         8kWtTjvZWQ9qg6saaR1ZJn5+teJmbe9ZFKUVKm9E7J29nGKKtfdlpEjutHKrzgwBEj1+
         d2cq/jPzNVt4hlMPTfoOeSY5XKLFIIxaO55J8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584356; x=1798189156;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2K+f0e7/UTvlcmZRFpBYFjAN7e294jxdPz72gHlmkl8=;
        b=WJ9/XAnkDOejNCaEXVJqrD+tA/I7KwybEJlxpZt6bQCuXajmDYheMYPximN/aQ+IKF
         IJ+pqbYy7XcwMoyA/PrOXrEH6Gi9bkNs2ii8IjOUzjIHrjJG05O+ITkDlNSRgP6uwX+o
         +xisT/1z2HBmt6wegxvevhGRuH5UmliC+R6Z8diaVgjNuungR3QTOzgqyJ1/xXw5cQSf
         B0BHRloO5j8R95xtGGmD08pmz2MHq5EgF8Xr+GRpiixYGuVvaiRjCjK9VtcqLdZU5H1d
         FXD5y8Hi+irGxRtb4bTs8+EwbAOXvSdKqWayyrM0+c3cBQCpMJ2pOwfAFG0n8spHlNK/
         yQ6w==
X-Forwarded-Encrypted: i=1; AL+hErHW3rmzFedxjDoMCK9QD5Ru+041T74VRz9sx9P4gCi2MISbRmw1quncGNr1xYF/jSXCElb2zJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYB/+JAyySr2I/LwrZEwBsF9MBF4eoKD5ILjZ+8xCFFB0tr/LG
	iYwvDXeJhfbOZGvutxVFog0i8yQR8gy3WmoxkqijJnGCZO0z1wb4o1dOFhSGXT36livLhaak5Ea
	AVq+MggmAwBSDVeqA28LC6SdRXva6K6zTdbfMMl2x
X-Gm-Gg: AZFdTZcred1l8hYvvyF/oxPf/lookn4uXEgIQlnPNYqNgvl/b/gdcAEu89C1ASGdygB
	9MpD4oKUpc1suyDf5H19mjVnfkTeMjjXcd2z4pbcZ7WrLjuXwZNsx9DpyCBwE9bDnygDWyVCPK8
	LM2A7yUtbinzQsfOsHyZ2AXwhz7scgWhUbdoCR9VlNPdnblP1p8O+LOGCk22efkzboFVQlhbCFH
	SJqtFVWKaAk7PkCGAkxSqHEeKx2ifj6QsCPa94mqn0obZ8Nz/RUdKQaVTzOwdriCRhFGSxbST4r
	zYqgo97mVdm9B3/o5+Q4KavmMb9Tst43k7fQnGZmU5JoQmsTR+m+AEYQzRT6qbCrJgdr6q7hlj0
	h/wMjw6EWfIyjeFveIFIdijFr99s0L52VUltVtJWo1EkMrbZp7Ds2OyBvaaDjrXLZ73xfE/erO0
	yB6aMGR4B1hRpVWyVw/M3WDTT/s3F4H/LKOihwnhSfv0t/ymFTexbWyI5ThwNITrFqNE+HIhGZK
	VZojAryj9OWAV3ofnbiPM5bgpCw
X-Received: by 2002:a05:6a00:4654:b0:8e1:29fe:15f5 with SMTP id
 d2e1a72fcca58-8f187e10f7dmr3939868b3a.13.1797584355830; Fri, 18 Dec 2026
 00:59:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAM0EoMk56vKWNOSDHGC9hnmbEwpiBHDRS8u28tWCF7G5uUVeRA@mail.gmail.com>
 <20261218053613.140530-1-z2ad0nam@gmail.com>
In-Reply-To: <20261218053613.140530-1-z2ad0nam@gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Fri, 18 Dec 2026 03:59:02 -0500
X-Gm-Features: Aa3M54rdkIJn1S5wQFeBJkg9pnY6LtXNzoCpRFTvGOaIk_vSLgvd8w51N_LQ98c
Message-ID: <CAM0EoMk5DBv5TBbie0RGsjgEAKXtnh+DxQ30cfU6kCfZW28DFQ@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: act_ct: restore tc_at_ingress after defragmentation
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Paul Blakey <paulb@mellanox.com>, 
	Yossi Kuperman <yossiku@mellanox.com>, Ilya Maximets <i.maximets@ovn.org>, 
	Zero Day Initiative <zdi-disclosures@trendmicro.com>, Aaron Conole <aconole@redhat.com>, 
	Eelco Chaudron <echaudro@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:36=E2=80=AFAM Sanghyun Park <z2ad0nam@gmail.com>=
 wrote:
>
> Hi Jamal,
>
> Thanks for the patches. I tested them in QEMU on KASAN kernels. On
> their own they don't stop the use-after-free from my reproducer: the
> act_ct one recomputes nh_ofs but leaves tc_at_ingress as the first
> fragment had it, so the v1 change is still needed. With v1 and both of
> your patches applied, my reproducer and the cases your patches target
> all come out clean, and tc-testing's ct tests pass.
>
> So I'd like to send a 3-patch series: v1, then your act_ct patch, then
> your OVS patch. I made one change to the act_ct patch: it recomputes
> the offset only when act_ct pulled a link-layer header, and drops the
> packet when the reassembled skb has none. Otherwise an Ethernet first
> fragment that completes on a tun device's egress goes out with its
> Ethernet header in front of the IP header. The OVS patch only gained a
> skb_mac_header_was_set() check like the act_ct one.
>
> Since most of the code in 2 and 3 is yours, I'd put Co-developed-by and
> your Signed-off-by on both. Is that OK with you? I won't send the
> series before you say so. And should the OVS patch carry a
> Suggested-by for Ilya?
>

Sure. Send me your repro please as well - i will test what you post.

cheers,
jamal

> Thanks,
> Sanghyun
