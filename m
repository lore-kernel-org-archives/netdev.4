Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670704;
	b=qMFswHph0CsZ8p/cRlcK+3Zf8KA6E/+fHjkOkFvetYevkRsUmZwYzyvlpHYwsvJvcdwZ
	 HjxfPNbCPcnRx+ECH4Ffvk+1GQ813g2zD02dDjA78vRpJ89s5QkY9ozr8a05A2tpBlKEj
	 4e4AKSDSliT17FnDFPBfsGglf24VtZ6/3tDULV8LIxJGIdX0m49qwFm1wDS76w/D9gRO8
	 QY0BnCFmL3lmjHE5jSSc1CW9FkDb8QxfaYccd2HB3zlaz892uHs8nAf9DKk/FMCfuD8K1
	 0Bk6j/qP4pwe2rPrGQrLpvX2Iv7w31jA6Hh5RUl1vRWkaTweLLQjnpYfLA9S6pAyAcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6YXOvEmIeEskMosk00Hji91eP5YbjzUoBDjyjtHKpsc=;
	b=jXIOlM0q2TQnf/wH7Lu/p6HZ2UkwAulAHjy09i1v7Fbn+v4nHgGx9tG8hf7pPmebqwbN
	 zzqt9OfdtI25xAa0R8jaBogOjIpXomCi5HuCIDhxfRiATKmnytr/fm+WMSX2BmoYnDDhU
	 iPtNnf6VocjYI4Kn0KeBLHOwYZe7SITb74ezMq5x1LMZRWlAeS27WhVz0sVNfW89U9Vw+
	 u/t4kwx6DjUcISfHVPLpWTvYytVLKCgwj4pcy9WEnuUn99kQhYCcYaHmpaZa4rzPf7RYl
	 4hSpC53+dIW62WFUYrMwn2QoJgibx1BGBMJTtImua52P81TXDDgpJ2qpQWlM9SLFNgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NvfjcKZU;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA008606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA008606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NvfjcKZU
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03eeda984so21108475ad.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796670703; x=1797275503; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6YXOvEmIeEskMosk00Hji91eP5YbjzUoBDjyjtHKpsc=;
        b=NvfjcKZUa6HB5TQgQW5Wn+H5YPtbVkvqY6ap9ZJKP6PvIivwSasNGa55svGBDWVjEB
         LZH3rBrTZRWWtbJmtf9iY6YOSFMVPBA6tQQFT4it/szm/dKFKf5EVeCdT8Zod20ZMuCx
         UqkOl4dQwFhbZLb3nmtWjy3l7EBrxk1l8NCwcKgSsMNDJsY2bbghaobRCKI5toA9JuZC
         DMV3aVBGBXg6889Us66wEcdnvMYF7jhSdrMdkEdnc5XkTZIyGYv+s2oogGkI/bu1MkWk
         3ekdYSiOjAkOgMRE4DCqtiV8vXjgewfSCMvwM7sp0s6ND2maeDBrWiZIipPfWFdV6vcs
         BkiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670703; x=1797275503;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6YXOvEmIeEskMosk00Hji91eP5YbjzUoBDjyjtHKpsc=;
        b=nLPwfhVuGqCBy6Bw143s70nmXYEN629QSUBrHjtaghHUC5NptUdEX9RzsSOAzNmtPj
         xoK3j8PWeCA80lr0SvnV1iOwnqJ74xFi7aAnE9lHrMPruy/kBj1PRUwl9CWevnH+V4sh
         4PoMHJO5WxIGxcletrFLTtTYuuO9HjquBMYANb+NznP+Cb3C4Yn61EMjO0KdKwySxsI5
         Idszd4oeLT/Pwn7mnDO40NIOMpRjAg1GcVbGhZlB9sMjvv0H4mTjVEHfl576Q2p2ohu7
         uSL6Hc/ooBKxrupYZLEn2z/ov9fiyGv30bByLbJK+uPqo2oE2JUMDVXU6qXusI/z2bbd
         7YbQ==
X-Forwarded-Encrypted: i=1; AL+hErGv2eq7+Kl62Zj/lSUXdPigO3TgFcuFF8nMlzAlTn1Ji94vR8Rb+SsK2gU+WyfN/MUUqnNjS5s=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0G9GJEIksHi3n2rWJTnC75xuQuRcuhS73PcmIsO2CXpAjXv5Y
	YilmnBiEMLrGITSrtwwMQHIlotVIdFLahnIrd0BijKlyenGaQ4Nufpmi44lpQkJ+7Dk=
X-Gm-Gg: AZFdTZd6Yup/rKUWJlgm4lfpug4W1DumLgKVxAYx1a0py/C0oeceq9amJOiYepRNq56
	rRDWOrXk5MsTm1/pOhbef4tjVgeFJ7XSmIslayIc3yvK1la03NDTVrONaZRXu8YMrMlELxQxc36
	4xrqo87NCIxwW0FufPBL0bN8x4U4Qnq+zg+AxH86Obr8XMm6MPhYhY+X7c6c8FaOFDVnc/zSWwb
	iDqdn8hDblNTkF7uFP7LSD7NNhEisRGdPOv1Ox94aRbr9CEVy63X7v8xxaoLdUCOCX6NMOofDsj
	9BaEW0wQeuLKZZOxlBexx3o9yx7u45SaM6/4LL0gfZBaiPeSPOKz6vzCmLGH0YoTt+4sI7afQtF
	xM06Kd0pXj21G84VozAgEwQVHBmhSLUCSe0yHZfwPrOkEXhy6rzznc/LI3RpJ38jCH8/tc2BQCC
	VJfzP4XwOGLTgtYskmWb+FNfTg6zY8DQN7qFecO7amigUs3cMsZ+1nWqjdKNbVHCGEclebe0VAf
	ZrMf/d/SVH2aC6k+O8CapoM6oJkmkk7XkDe1kTyLXUAEq9FYT7vhKe4zOFXoiHZs0SvbZ1dE4mm
	SWw9jtdCmp7H8eR0AY8XquvVVIyi1v8m5BMVcIax
X-Received: by 2002:a17:902:e541:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f1ba1abab3mr118777665ad.38.1796670703235;
        Mon, 07 Dec 2026 11:11:43 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:9::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm55983125ad.48.2026.12.07.11.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:11:42 -0800 (PST)
Date: Mon, 7 Dec 2026 11:11:41 -0800
From: Joe Damato <joe@dama.to>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: Tahsin Erdogan <tahsin@meta.com>, netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Ray Zhang <sgzhang@google.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2] tcp: fix scheduler starvation in
 tcp_sendmsg_locked()
Message-ID: <axcE7UxW/ZPPvqQ4@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Tahsin Erdogan <tahsin@meta.com>, netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Ray Zhang <sgzhang@google.com>,
	stable@vger.kernel.org
References: <20261206112432.2391601-1-tahsin@meta.com>
 <dce8c962-396c-4ac8-aece-c27926dd6a54@linux.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dce8c962-396c-4ac8-aece-c27926dd6a54@linux.dev>

On Mon, Dec 07, 2026 at 06:48:33PM +0800, Jiayuan Chen wrote:
> 
> 
> On 12/6/26 7:24 PM, Tahsin Erdogan wrote:

[...]

> >  	__acquires(&sk->sk_lock.slock)
> >  {
> >  	struct sk_buff *skb, *next;
> > +	int last_resched_nb = 0;
> >  	int nb = 0;
> >  
> > +	/* Call cond_resched() at least once per non-empty backlog drain.
> > +	 * Space subsequent calls 16 SKBs apart.
> > +	 */
> 
> 
> 
> It also adds back a cond_resched() for small backlogs, which is what
> 16c610162d1f tried to avoid.
> 
> 
> 
> Since 7dadeaa6e851 ("sched: Further restrict the preemption modes"),
> PREEMPT_NONE is only left for ARCH_NO_PREEMPT archs (alpha, hexagon,
> m68k), and the plan is to get rid of cond_resched() eventually.
> 
> 16c610162d1f landed in 6.18, so in practice only 6.18.y needs this.
> 
> I'd rather look forward and not touch the cond_resched() policy in
> __release_sock() upstream. How about a 6.18.y only patch?

FWIW if you check the conversation [1] about commit c4e4056b2135
("net: count last skb of each sk_backlog pass in __release_sock()") a fix was
proposed that only impacts pre-7.x kernels and was accepted.

So, IDK. Assuming the code is correct (which I can't say for sure since I am
not an expert on the TCP code) it would seem the same reasoning would apply
for this code as the commit I mentioned above.

[1]: https://lore.kernel.org/all/20261101075145.698399-1-sgzhang@google.com/

