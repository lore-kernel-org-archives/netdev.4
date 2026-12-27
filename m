Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388032;
	b=tS4BBIOy3m/06Y16aSRIZHiyj23oLVVBlUcqfFeV2tSdzbrEg4EqL+5PbgIO8cPd2MtM
	 lsEhsLjGpK3jXqnku6vwQhda5hWcvJszsmk5Cp46L6Uw4Foe11a3OEe5jTZGnGBBPKuHQ
	 70OyjA+b5jNwLlJ+FWJv/45clB7xZREzofWEKij3Ij9X0bAyY3oXpyTbTaJ9NClMCi16r
	 bxqJHxhKnuZd2vq//TvDcCIf0pyHFFDMZGTEQ/2sL/CGVJxX4ai/EafWnCJ2uvt96O6AI
	 WV070CrdP0nh5HieqP9V2BUwcbaS8RhxVNsQ12yl+6QRZk88FufANBid7ITF7WuEpuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lRLRHlQOCt+iVeUUKYClIflC1I71YSmeHgKvPljRnEQ=;
	b=T9lkykAjaW06nTcC1Ky0uO3OJdr+A3MNINEy6892loGdahOMb24DnCdw1KbLFAws4XMu
	 5E6BUxr5Nj9OKLvP6gmgofwDWpgbpHHbIHRFX0gwKNj2MBoJkdYT1Rf+6L7D69PtfiHj5
	 ZuQc3kQR5rVfoJhM69idkcWTs6nlLtoDXVdtnzL99e9RyuA9efE/R52GnAY6blGSyZ+uR
	 rXc2jcJr9B3bdfO8rBbZgKJSGZTVE7/U5jKEDFJoC4r5nrjnSyAyrd3VD8l6FMgOaQLjC
	 4vv0wQ9D0xxa7ncCIj1DXUDgxmqx4xImQgvGZllmg3qZ+6tUnC0P8kDJZhYh/oraHlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/YWQwIJ";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB11606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 16:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/YWQwIJ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so38080685e9.3
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 08:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798388029; x=1798992829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lRLRHlQOCt+iVeUUKYClIflC1I71YSmeHgKvPljRnEQ=;
        b=e/YWQwIJruY94cO74asezzAGE//6Rz7FPi/a1WivZWeLTUymFkH2o28wBvFoDwR6dz
         RxlpgmgEEAjBhLWQLr4kgESzsrA7Mu+9JY29HZlmZf6VaXuHW9bPGBmiKCZbQG9JNhDZ
         vRQ/kt/BAnOWH4wBUw9VbgZ7bf4V6lMFtCPU/nTE0McyAapvmmj7KHaJ44qoJkqyp0hW
         vHyag3ZpO2K2mLmzVYKXISTYsiBPA6efxH+KT7lswW9bDNHW1yUQM+1sOYvpjHecJRy1
         R4dro6MpSg25r+y5HmnBRuOGaqYh39nKEImpBYa6fuedKXdh49zYpz51Dc716gdQNg32
         07LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798388029; x=1798992829;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lRLRHlQOCt+iVeUUKYClIflC1I71YSmeHgKvPljRnEQ=;
        b=pRza4y1Ek6ClPy/Zz/1Ir4rOAyaF1zyec7CfWPZbtXtZtxsClXkkR1+2d7mpbSb1r2
         PK0oUo8IVIayYru8V+bPmihDyQPDnOYiYiM/mb/tfXn35d88nZxPoEwLPMtGfHCwvKLi
         TMLKo8tqvz/iZQGbxMCluxLkko+jOGkAnPsCo9Nx8DmascEvtQY1IqpVzcCa6xf2P9oL
         Oe7ZSFmRnm+9HFE7PIBiJVzv8QKx4jX6vknksTiSw5NWwXKxsA4PZsc0/PGcPk3Gwpue
         W5p572vos7E6+pGhOk62nKzr83nr+/ylXICunRbpD733PcnEa+TBKMUnwuwhQQHBGXIr
         wzYQ==
X-Forwarded-Encrypted: i=1; AL+hErHJK0xgNFTvrdii16yn68ekjOGIZmot5g8Zuc4lrITN5nNZvOOGLCS+PMYzmHyS3xslFeL2DP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOBef1dvArT0+iWi5mZNKEpew4NZk9pUounX3EsH4+etmMl5jY
	pQwDGXVoid78MDXZs3cNOdVLrQYO2/s5VQvLoLQy8XwXbGZv5VVaQrMQ
X-Gm-Gg: AZFdTZeeBuRqW8y09+PuVQ1jMVSTUOf2FJPS9MZivgbVt5R06M51JdlbDp5pSs0RaVo
	jKY9KIX3dEmwPuq+ec+69+p/Db3DyoMVa3hIg+t+k3fK9EeDzuxJT8+gy3lnzCvNc9yYQKDY6vv
	9DUxrA12bPbkTRf8FF6xpcO6zQ4qc6D93O61Ofv17WNUhzZXyxudVgYKnoaOgNB9v/1EKgJGsLI
	58yPSA1a6/OGR/y1kQCzKUmqFkgOhVlp4WUzdf8UlH7VoF81CHgi0h4/vncYICKZHeerr3tXqtw
	DnYUgs7eKDseqiM+p3R1XVvHCrhm7kvGmbekYfWOAiaGgoxgSknqYWENjs9TqYfVNRBUCCe63U2
	WqSSWGOEe4O0KGk+nxxBJgb9jna2hXyoA2di2XmvgzLos8xq2iN3Yu1HcEEjnyR3KZ0wdIY1AeB
	HhVJ7m4ngyOn6Z5MLcmdVkMWBQ2XHPtCfqQwThNXsgwda/hZqOPCg30+r9WJk6VY8Gc3Qa7E0a0
	C5wKHE0xJSb19dm/4G/S2hOx/kQMNpaRw7ArIkCEqH2vk1jrn6lmh6rXjlj19WGFSvFXxq1Hn2R
	Mm2gklchinbts97gelieocZO6BTWD6dgWzz/8fAHp0Cg2clqaj+BIr/UWLLjuPl0iYYWtu89qXq
	EJgeXDZ7mrjY=
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr207532365e9.13.1798388029318;
        Sun, 27 Dec 2026 08:13:49 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm209230835e9.0.2026.12.27.08.13.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:13:49 -0800 (PST)
Date: Sun, 27 Dec 2026 16:13:48 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Austin Schuh <austin.linux@gmail.com>
Cc: Xin Long <lucien.xin@gmail.com>, Marcelo Ricardo Leitner
 <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Willem de
 Bruijn <willemb@google.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] sctp: take the RCU read lock in
 sctp_bind_addr_state()
Message-ID: <20261227161348.670a663e@pumpkin>
In-Reply-To: <20261226235438.466890-1-austin.linux@gmail.com>
References: <20261226235438.466890-1-austin.linux@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 26 Dec 2026 15:54:38 -0800
Austin Schuh <austin.linux@gmail.com> wrote:

> With CONFIG_PROVE_RCU_LIST, an ABORT that arrives while the application
> is using the socket can trigger this warning:
> 
>   WARNING: suspicious RCU usage
>   net/sctp/bind_addr.c:419 RCU-list traversed in non-reader section!!
>   1 lock held:
>    #0: (sk_lock-AF_INET){+.+.}-{0:0}, at: sctp_setsockopt
>   Call Trace:
>    sctp_bind_addr_state
>    sctp_sf_do_9_1_abort
>    sctp_do_sm
>    sctp_assoc_bh_rcv
>    sctp_backlog_rcv
>    __release_sock
>    release_sock
>    sctp_setsockopt
> 
> sctp_bind_addr_state() used to take the RCU read lock itself.  That was
> removed because its callers were thought to always hold it, as the
> packet receive path does.  But if the application owns the socket when a
> packet arrives, the packet goes on the socket backlog.  release_sock()
> processes it later, without the RCU read lock.
> 
> We found no way for this to cause more than the warning.  The backlog
> runs with the socket lock held, and addresses are only removed from an
> association's list under that lock.
> 
> Take the RCU read lock in sctp_bind_addr_state() again, as
> sctp_bind_addr_match() and sctp_bind_addr_conflict() do.

Performance-wise it would be better to take the RCU lock in this path
to avoid the cost of the extra atomic? inc/dec in the much more common
paths.

David

> 
> Found by the tests of our userspace SCTP message bridge application, on
> a kernel with lockdep.  A small program that aborts associations while
> other threads call setsockopt() on them triggers the warning on net/main
> in every 20-second run, and in none with this patch.
> 
> Fixes: 3cab2afb149c ("sctp: remove rcu_read_lock from sctp_bind_addr_state")
> Signed-off-by: Austin Schuh <austin.linux@gmail.com>
> ---
> The fix and this message were written by an LLM coding agent (Claude)
> working with me.  I reviewed them before posting.
> 
> Tested on net/main in a virtme-ng VM with KASAN, lockdep and kmemleak:
> the reproducer above, sctp_ifwdtsn.sh, sctp_vrf.sh, lksctp-tools
> func_tests (v4 and v6) and the bridge's own tests pass without reports.
> 
>  net/sctp/bind_addr.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
> 
> diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
> index 31737f144c7f..0b20dac2df1e 100644
> --- a/net/sctp/bind_addr.c
> +++ b/net/sctp/bind_addr.c
> @@ -411,19 +411,24 @@ int sctp_bind_addr_state(const struct sctp_bind_addr *bp,
>  {
>  	struct sctp_sockaddr_entry *laddr;
>  	struct sctp_af *af;
> +	int state = -1;
>  
>  	af = sctp_get_af_specific(addr->sa.sa_family);
>  	if (unlikely(!af))
> -		return -1;
> +		return state;
>  
> +	rcu_read_lock();
>  	list_for_each_entry_rcu(laddr, &bp->address_list, list) {
>  		if (!laddr->valid)
>  			continue;
> -		if (af->cmp_addr(&laddr->a, addr))
> -			return laddr->state;
> +		if (af->cmp_addr(&laddr->a, addr)) {
> +			state = laddr->state;
> +			break;
> +		}
>  	}
> +	rcu_read_unlock();
>  
> -	return -1;
> +	return state;
>  }
>  
>  /* Find the first address in the bind address list that is not present in
> 
> base-commit: d1073e098336e9e00a8621ca7b39ea029e87bc31

