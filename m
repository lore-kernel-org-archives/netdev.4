Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738493;
	b=YufyuCrnm1BxdqaG95ye60pNnu5DyLSkhZzJRyGkFW14X9pL1L8aRl9cdG5jPYGF6ENE
	 u4+q0I/FHiv+7gHQ+UYeTWkIKKOCV7G/NHaUGVWLH0iNbgLEXd1bvgDudG1Jp+nmJssiM
	 f5ty3WrWUzpn21Vs6Kpr5H4Lk+Ayat+6YZRK3F/9XUvbxgSo7AuCacefepgW4S+78V5Pa
	 GUn/LXRTGFQmdUQMRkSvDQ8OkT445IvRRXipqbfhAlbf72z6W6mDVsfenIiSjacsyYmo5
	 MiVPxx2tKFNiVwF2MmhHv9RHg2U7drRFf2Sb2vVNUriEm4GUf+csAy1o/tLO5cXzrZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nSA6N5+YjOJnDo9v3GK955Q8wMYYZBg/Mi7snLwb83c=;
	b=4Szq4YbqebvEMnBZNh+PvhS4mwkW/t9BUvSJdj/FIFxkKlEZy4inTVl+ilON80c732sL
	 9ZiJLAhEDF7/xRHKxR9M6C6dlY+u0gdlhuBbyXf2LY2G4EANynzC+Scgury4QAzpBYdXN
	 TE8NtJsyOxf7qiWOOuhFDqI230nM6xEWHMkBw1n8lj7BIaE43y/OOAjBmgNmggBPZUzDT
	 VDE3r9mk6dh+7rAH4j/QVGCA5JGUy7af5WvRkbUONO6mBH3vQMydO+6dmy7Mg6WcgzyIa
	 oLlhqRuTUQuB+ZCbxgiWafPEoaoGiF1JAZimEQ5FFaMsn0y+2r3oZeT2njFbfn7UKLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=fGI5cSBZ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AEF606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=fGI5cSBZ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c525b413cceso722284266b.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 06:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796738491; x=1797343291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nSA6N5+YjOJnDo9v3GK955Q8wMYYZBg/Mi7snLwb83c=;
        b=fGI5cSBZTRq7qMAOjNhSw5obeRtxfuKGZJsCMRVfVNXmlPvAzac9XGfCHx644vHqk8
         DvkLXzA4YOMhNL/F4YjR06grNsL3+waDzjp5rXo7xaXyMA88KTrVRJH5v9yuvvv06Sot
         PJzI+AOQReagCno2LjkqCI95B+SNiqcxhjyMfDKBMBwA+uqAl/V7MxTyxbwCvMjYd8wq
         LYySdcfDVuKy7HDXybavJJEqRN0c7pTBS2aFuY1RhypixvIUYrt5XeLP5Zj1LcTXusji
         +W3XFtFIeFxMvajDaFZKtF12aase6rdivMuiqw2N3ghd5a652B+0rk+ggjVYF+xcJMdg
         2YMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738491; x=1797343291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nSA6N5+YjOJnDo9v3GK955Q8wMYYZBg/Mi7snLwb83c=;
        b=H8lBTTIOhGkC2OX0gPLw2bgVwW9zU1pnXzd/IfZ1CqgMmxLDbc4iGL/OOS0zGI6cPK
         23L+KhSxpZL6t5vapODrVvzLP3ijlnLNljEa8KAhlFPPWY4tMdvP1T9P2Z6UpP60jCkN
         DR1SeLk/FnQaUcPWc6Mq907XwpwgQJAPHYWK1oQbap4greRcoBIZCmOjzeUSyxgjTtbV
         zt4WND4KldQWnx7SogC3JI8a7mnLTb/Hzmg4xBmLjbIhfVRoBRECjUbxkQjEpxZnRhdv
         ZjZAzK1o6A8hwMNMTBM6qMPkR4wWC//2PnkXzSss7xkgK5zqmdTTlQ6kpafCdm88qcke
         wDhQ==
X-Gm-Message-State: APuU4Z8ZErZR43pNgGCHXcFgYk7CvtD8hrHlBqgplX4NySWYPXkBKdyn
	rvq2KaVkJrFFO0QmEHhrJHdSBYkYXI4qJglkrgqfnuK7imALoArCgBvFTDO3VP26TCuNKMOlIks
	Py+8IW+0=
X-Gm-Gg: AZFdTZefy1ZZeMj6xz6fwCiRVRWnZgmcThkQiOO5/bQVGRt/qSk4F2cysZoVw8vWdos
	ItNlmjlhUaV6AXrAwbI1YWZz4O+9WB2Pe4xvfTKwe1JqoA/wwUSdl1FI3yJ0baU5IDTt2j0R6+8
	Mpyk+OwpaEnfcx72UiOxQN47Osoxucbj2TXTY1Tbay+n48N0+iUlyruBslyW5uJhojH42YzM0Ac
	7PC2hQ6yJFpGKOVZ8fePU6g7JeHJxygbn+Q0xLbpxxAsUpa8d8bEVBTqnYxbppyvOG9TnD8Fj/b
	oguU0w9B0UyCGQDpMxf7WYNLZeXIyXIJv4R3Fryw6E774xYm6I0BP63OlULrFuv3spaS5/rjK55
	u3I0PGcm9ny21zxg+AhgLqJDQTj7HRQ8+wnmdlWGW6oofoYqtDuquT5QOCECTqdo2tmRP7UccjH
	jvvjdNa1GXoDzSOeOhgz6LyjngWY950X0w7uPZJGt5GxOMJ7AGqjYESNj8pbWgY3w1bDZ3hgifF
	5fxbi6Lj31WRd/bujT9Q6n/Wpja/vrIy2htZ8MGqUpIk5IUDI7MF4AyMQnISW0aw3BRqkquuQaJ
	Ahf1fQ1W2BXKh2NJWov4Wiu+abA8X7N6FMvE
X-Received: by 2002:a17:906:7951:b0:c55:5de2:9e3f with SMTP id a640c23a62f3a-c555de29fc1mr462160466b.17.1796738490806;
        Tue, 08 Dec 2026 06:01:30 -0800 (PST)
Received: from cloudflare.com ([2a01:110f:4920:e500:4ec2:a158:8a32:5ee])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55788b1ba3sm81628366b.54.2026.12.08.06.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:01:30 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
To: netdev@vger.kernel.org,
	Andrea Parri <parri.andrea@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net] tcp_metrics: replace reclaimed entries under RCU
Date: Tue,  8 Dec 2026 15:01:25 +0100
Message-ID: <20261208140125.3781455-1-jakub@cloudflare.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111709.169014-1-parri.andrea@gmail.com>
References: 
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

On Tue,  8 Dec 2026 12:17:08 +0100 Andrea Parri <parri.andrea@gmail.com> wrote:

[...]

> Tested on net at 654084d994427, x86-64, in virtme-ng guests with
> 8 vCPUs, a "vng --kconfig" kernel with CONFIG_NET_NS and CONFIG_IPV6,
> and tcpmhash_entries=2, 10 runs per kernel.  In each run, entries of
> one namespace are reclaimed for another while the second namespace
> dumps its entries.  A run fails if a dump lists an entry of the first
> namespace:
> 
>   net + delay after the tcpm_net store              10 of 10 failed
>   net                                                 0 of 10 failed
>   this patch + delay before rcu_assign_pointer()      0 of 10 failed
>   this patch                                          0 of 10 failed
> 
> net/tcp_fastopen_backup_key.sh ran on the kernel with this patch, with
> 2 vCPUs.
> 
> In a refreshed entry, a reader can still mix old and new lock bits and
> values.  Commit fe72539089a58
> ("tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry")
> handles the zero cwnd clamp this can cause.  From reading the code, a
> refresh that locks a metric can also race with tcp_update_metrics(),
> which tests the lock bit before writing, and leave a learned value
> marked as locked.  Replacing the entry there too would add
> tcp_metrics_lock and an allocation to lookups that hold only
> rcu_read_lock(), so I left it out of this fix.
> 
> A reproducer and the test-only delays are available; I'm sending them
> to the maintainers privately, referencing this patch.

Not sure what's all the secrecy for. The recipe is given in the patch
description. LLMs can craft it based on that.

[...]

> @@ -160,6 +149,25 @@ static void tcpm_check_stamp(struct tcp_metrics_block *tm,
>  #define deref_locked(p)	\
>  	rcu_dereference_protected(p, lockdep_is_held(&tcp_metrics_lock))
>  
> +/* Return the link to the least recently updated entry of a full chain. */
> +static struct tcp_metrics_block __rcu **tcpm_oldest_link(unsigned int hash)
> +{
> +	struct tcp_metrics_block __rcu **pp, **oldest_pp;
> +	struct tcp_metrics_block *tm, *oldest;
> +
> +	oldest_pp = &tcp_metrics_hash[hash].chain;
> +	oldest = deref_locked(*oldest_pp);
> +	for (pp = &oldest->tcpm_next, tm = deref_locked(*pp); tm;
> +	     pp = &tm->tcpm_next, tm = deref_locked(*pp)) {
> +		if (time_before(READ_ONCE(tm->tcpm_stamp),
> +				READ_ONCE(oldest->tcpm_stamp))) {
> +			oldest = tm;
> +			oldest_pp = pp;
> +		}
> +	}
> +	return oldest_pp;
> +}
> +
>  static struct tcp_metrics_block *tcpm_new(struct dst_entry *dst,
>  					  struct net *net,
>  					  struct inetpeer_addr *saddr,
> @@ -195,31 +203,25 @@ static struct tcp_metrics_block *tcpm_new(struct dst_entry *dst,
>  		goto out_unlock;
>  	}
>  
> -	if (unlikely(reclaim)) {
> -		struct tcp_metrics_block *oldest;
> -
> -		oldest = deref_locked(tcp_metrics_hash[hash].chain);
> -		for (tm = deref_locked(oldest->tcpm_next); tm;
> -		     tm = deref_locked(tm->tcpm_next)) {
> -			if (time_before(READ_ONCE(tm->tcpm_stamp),
> -					READ_ONCE(oldest->tcpm_stamp)))
> -				oldest = tm;
> -		}
> -		tm = oldest;
> -	} else {
> -		tm = kzalloc_obj(*tm, GFP_ATOMIC);
> -		if (!tm)
> -			goto out_unlock;
> -	}
> -	/* Paired with the READ_ONCE() in tm_net() */
> -	WRITE_ONCE(tm->tcpm_net, net);
> +	tm = kzalloc_obj(*tm, GFP_ATOMIC);
> +	if (!tm)
> +		goto out_unlock;
> +
> +	tm->tcpm_net = net;
>  
>  	tm->tcpm_saddr = *saddr;
>  	tm->tcpm_daddr = *daddr;
>  
> -	tcpm_suck_dst(tm, dst, reclaim);
> +	tcpm_suck_dst(tm, dst);
> +
> +	if (unlikely(reclaim)) {
> +		struct tcp_metrics_block __rcu **pp = tcpm_oldest_link(hash);
> +		struct tcp_metrics_block *oldest = deref_locked(*pp);
>  
> -	if (likely(!reclaim)) {
> +		tm->tcpm_next = oldest->tcpm_next;
> +		rcu_assign_pointer(*pp, tm);
> +		kfree_rcu(oldest, rcu_head);
> +	} else {
>  		tm->tcpm_next = tcp_metrics_hash[hash].chain;
>  		rcu_assign_pointer(tcp_metrics_hash[hash].chain, tm);
>  	}

I'm not sure if I'd extract the traversal into the helper.

It was previously folded in and it reads alright (you can simplify it a bit):

	if (unlikely(reclaim)) {
		struct tcp_metrics_block __rcu **pp, **oldest_pp;
		struct tcp_metrics_block *next, *oldest;

		oldest_pp = &tcp_metrics_hash[hash].chain;
		oldest = deref_locked(*oldest_pp);
		for (pp = &oldest->tcpm_next;
		     (next = deref_locked(*pp));
		     pp = &next->tcpm_next) {
			if (time_before(READ_ONCE(next->tcpm_stamp),
					READ_ONCE(oldest->tcpm_stamp))) {
				oldest = next;
				oldest_pp = pp;
			}
		}

		tm->tcpm_next = oldest->tcpm_next;
		rcu_assign_pointer(*oldest_pp, tm);
		kfree_rcu(oldest, rcu_head);
	} else {
		tm->tcpm_next = tcp_metrics_hash[hash].chain;
		rcu_assign_pointer(tcp_metrics_hash[hash].chain, tm);
	}


