Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798402369;
	b=vhWwKDxfzsmZANKT3eV8FHx22dgssDu8+5Y83n8BoexI8L2CLm01z4YY4TIBKrqfYhHm
	 v5GWdkKeasnttb+u99m5aREO3Tn98VJ6YTPNYM0z9sVLu5nGqCIafrr75UKZX+cMk/onO
	 Y03dUhB1a1lLhjgkACCNjq2let0hxprKfORic1DR7gRKSz175K5ArVaHTMP/6WG+sI9gV
	 5hdIn+Fr37vNzcl0MqooDSUb79dTzjOeUtYiAPUBAkCmNImLfvYOF7waurTvrQTRww6QA
	 x0lA6mTbZscvDGsfuC++DEV2QnpZ3wUAbKpjdSpQtR/a0qtyMp/jvnWTvrzmE+V4U3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
	b=xQ0HF1vdIw+BNg9z7E4nZn1b1Vwch2aMF+EU6PfqiolqytwSybT1/FiERDPbhMvfwUKu
	 1pCsiwVIfBfCUEmbLAsjzu9LAi0iZjatYKp5e86X46lNPgjiZGSnABhL05OZP4tSv1yHT
	 A8Ke6dD0RAWXbEwExvohkzngSV9wHFFC0yoEPwRcDX+zCJWUXoBIjeRyq7chYPkW+SlAy
	 RN3Ctdxk1gPT8OeSRy+DQfA057DjqSELuyst+JAfiiI891H0ObnqgR0MVjOwZ7k9gkX3M
	 dHLJR91MXljljWAoBiKmyD/HwkpkVhNt7iej2CFVTz1zLwMNIJ2yniNIoUDr2XMOHeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3jCMiSn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE2B606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 20:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3jCMiSn
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so1436700a12.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 12:12:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798402368; cv=none;
        d=google.com; s=arc-20260327;
        b=QhTRFseI6oP9xqrv8FfctFgoTuGY5cHLht2xd1pSq6ft1pnok9YlssBaAwrhDzBp9N
         87UJWYl6XaNO6AdMZX6AtsEARkPp9BWffzgOndz3DIjvKNMzjvHBo0KyCgsNRvmHP42T
         Eujkmyz0pZ3tfkb5JxtnXWId2YgkSENIbhwF5/rUqMn5kuU7kfYOdAcWwNzLr2j4L2NZ
         00tmVVeqh8k380HInyvoiDZ7Xaqto3/fK4fypH5PHZAtApaD4+6o9FJQNreGXW4ecEO/
         FL3qyjGdUiNVz6nLcLwWt3O2g4U/k8jtUvf/kmdhUMDPseGjmw5YmT1u4nVoCBQV5+bz
         JN+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
        fh=EZWmO8UuCxwtUUJ/BvdSu7sQmn5lQ6LHjNQSiAchOpI=;
        b=YcpBgNnohuzlHveqWSwRqsW6g0Bqd0BoGQqVlye76kdMtAbXNpwHnkBT7LpXTW1pu7
         cApR0Zn5l6mBq2EzM6fDsjq2Elv1ohsXkp4Fv8TRPeuKt/xRWXgieTWsF81Sa9itnsaC
         WgnqeR8EGaCmAediepbn+bX/qXn7xf00jLgwrpUU3m7JjXMeFmjVuH0ypJVldEps+ph+
         HjMLAAk3bamYC5cL/+fAUStxczkLEGWSfvK32NesHpDcBYZUViXTFc7xmfVtKx5vIeDc
         LyoJw7s0m9KkIBJZu/gHX55MMM8Gwj8tHOKSg//GF5oEUeqbJKqQ6rZVPMwaiRkk/w3o
         Yn2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402368; x=1799007168; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
        b=q3jCMiSnredX+w1x1VXroO0BtnUIL05robUwu8gsFUZc1jiUx3ceGPWvPCA3A8vpqW
         tubDfDVI0Ys4kIy1p3IUdgKnImok5HWV15+1S1WHGFLmjVKMDkasw9vjt+yGiBzAfpx0
         MnPanhs3oedAC48tIZrPClJYOLQzrcHIXNGVC9oGL90zqIdEdHJ0e2fUUEj1YZWEj2c8
         oT6RoS+IsltCGFkiPebmrNjHiQgGXZmygMkFgeGQunlpxYOOxBr0DZi/FZ1PROnRT9Mq
         RG35kYjp27d2ykcW7pR+G0tp8Kjwwbp81zfITsdYxY5ARR+9vpqqJyMXUYt4ATLptfyu
         t/bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402368; x=1799007168;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v1jMrhzYR6EzIQrGUyqtpVlV6eIEdIEa38/KI1KHa+c=;
        b=QTn9J4CqO9Ak7zLfPQlcbM5VkrVVoqDUc9x9+swMthx0ngmDWIos6amypVskYpebHj
         f0x67Tt5Md3wt452Nrl/8nKb5MBvPdiVfxj9mNd2RWI0DkkATHJeeKGmcU7PPpxeGd6Z
         1qcdydI1SmbnILBbLy2cLQvwV2lXkEry/VegdTIUCjR3HiC08nyPIt45IFsEkQk86wU5
         1Ji1DJx/IaW1AhjAhx3DqFXPuUKnNS/AVSRa75zwcAlXgcQIMxqjR7iKV6PO4VnaH4Qg
         kqLrUyy0jCwXbIwuYkf9SrJ828ycNX3oFl+/2gIRD1tR/vzn9ZZ9AYHFFQy0MSBkd0iH
         FlzA==
X-Forwarded-Encrypted: i=1; AL+hErG508R9OrKbiXcOQzASPGZersDQJHXG5L2c8axpuwa5nHUonAJctlznYJkACMPCHnrnWY3zle4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCs/tVKGon0SieNr+ht/oWhwwKHePf5GjlKKejG73bNw3i1mUG
	aOmtDxL1hGCIZcbgXGmuPjmZpqJhzkI6HmyZ6bYqEuB6jBR9BaZCDYKit+Ec/LP0k6KKg5gAd7O
	6eXRN3IMfG0YGHTVUtWsruHzwEGNNt9Y=
X-Gm-Gg: AZFdTZe8CXHNVZi0x2BoixRFDzdAUeHVIsnhskhVYAeT9xepIK5ma3ews/2VFG+DFvV
	ipdTuguvENCiSY6Y+JLYYZX+EoAPLVEDtVcqD/PxnnhU7I/T1Rz5YuaOnK9m2lBnwTRzvFmXngR
	/BlZZuDSXbhbCD37f0PpeBeYVnab8Zh83FdBDHieZFn+kRMz+yGTyUMD86AjX16nsWu3qGpRLrM
	nhTOQHJO5TZNlhdJHJQZY2tJvFWKgGY9eTXPLF8OINNqgMHmxmBCPI0K3Dpw0RSvFXYuxYv9c7R
	4EneGpSDRNgomijeQMny5fKdByeMHZXfGOAOd+iTTk1gcCSp0qkfesP6uVwTFm0Dh32cUa/ZLHJ
	R68J3r02v5Ty2mciFbfD15cp3fo8schQceT44mmermRaJzTwFMa6JNdesi3w=
X-Received: by 2002:a05:6402:3646:b0:6bc:ab23:9871 with SMTP id
 4fb4d7f45d1cf-6d2ff9c74bcmr8795877a12.21.1798402367354; Sun, 27 Dec 2026
 12:12:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223212209.39051-1-juanagusnicco@gmail.com> <willemb.3230431235903@google.com>
In-Reply-To: <willemb.3230431235903@google.com>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Sun, 27 Dec 2026 15:12:36 -0500
X-Gm-Features: Aa3M54pMzTXijYWHHbTV8IS6j4mbg3npIIoHju7mOsq-uxyZXer-Wy73HmIeYBs
Message-ID: <CACQ4AcjkT+QFBUWa9Ue0C+ek-n+F-OQjz+HnqNxcF4hYuG2sdQ@mail.gmail.com>
Subject: Re: [PATCH net] net: drop wrong family routes to fix 43 type
 confusions in 14 subsystems
To: Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Ido Schimmel <idosch@nvidia.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Alexei Starovoitov <ast@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>, 
	Ilya Maximets <i.maximets@ovn.org>, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	Simon Horman <horms@kernel.org>, Phil Sutter <phil@nwl.cc>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	bridge@lists.linux.dev, bpf@vger.kernel.org, dev@openvswitch.org, 
	Sabrina Dubroca <sd@queasysnail.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Steffen Klassert <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>
Content-Type: text/plain; charset="UTF-8"

Willem de Bruijn wrote:
>
> Juan Agustin Niccolini wrote:
> > A packet can carry a route of the other IP family, because code that sets
> > the packet's type does not drop the route it already has.
> >
> > 14 subsystems are affected by this bug: IPv4/IPv6, UDP, VRF, tc, BPF/XDP,
> > HSR/PRP, MACsec, batman-adv, rmnet, netfilter, Open vSwitch, bridge, IPsec,
> > and ovpn.
> >
> > I found 43 type confusions causing 41 KASAN reports, a KMSAN report and a
> > kernel BUG [1]. An unprivileged user can reach 36 of them through a
> > user namespace. There are both reads and writes.
> >
> > Fix this by dropping a route whose family does not match the packet's
> > type. Do it once for every received packet, in __netif_receive_skb_core(),
> > and wherever the type changes on a path that can send the packet without
> > going through there.
> >
> > Link: https://github.com/agusnicco/very-confused [1]
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
>
> This combines a lot of code in a single fix.
>
> Can it be split up, a patch per root cause.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
>
> > @@ -6299,6 +6300,9 @@ another_round:
> >
> >       __this_cpu_inc(softnet_data.processed);
> >
> > +     /* A device may have changed the type of a packet that has a route */
> > +     skb_dst_drop_wrong_family(skb);
> > +
> >       if (static_branch_unlikely(&generic_xdp_needed_key)) {
> >               int ret2;
> >
>
> This patch introduces checks in the hot path. It is preferable to detect
> and address issues at the root. I think the patch includes a few of those
> already, such as in OVS.

I don't think the same mistake in 14 different subsystems has 14
different root causes. The root cause fits in one sentence, it is in
the commit message. It looks like one flaw with no clean fix to me.

Also, is the code diff really that big? It adds a new function and
puts it in a bunch of places. It does touch a hot path but it is only
4 extra instructions on the common case, and I tested L1 or L2 cache
hit rate to be 99.9%. It is not the most elegant, that's for sure.

A serious option I have been thinking of is to add some quick and
dirty padding to rtable so it is the same size of rt6_info. This would
reduce the impact of most of these into a crash at most. I have been
finding these type confusions all around.

> Additionally, the current checks only detect type confusion when the L3
> protocol switches between IPv4 and IPv6, which is a subset of the class
> of bugs of stale routes.

True

Let me know your thoughts.
