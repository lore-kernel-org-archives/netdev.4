Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598446;
	b=oIuOF3rRF+w3EEoy9L5eyn+dV7YXfLymPZFmHRxGqza3Db4WId0ImhIsJKX5lpa/lsjx
	 hbBoJAzX85WTd0seUW3oANyNxsGGAaOTwOWr+aux3gU60nSXp/84pLoKG2a7tqDUkUTiJ
	 4gAtCHSPlqrlYbI5RyINNa+TQIz7Qh1KbP+KW53SQ40GqU7UUh4LrhB7eL/cD7hAmXqjP
	 tmS8GK9iV+UXsY44ZxCOsXZQ3y6v7U3e7Q+0MshqaeqKRffu5Wvb/rpLtf/2QoQSG0l3z
	 lBy+auz33M/q8MM9eSOB8nDcGbno5iPSncky5Bf8P6z8v3SFYnGYSikn4TMEoU2P5CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TVCN2KtV19/S/6dKoL39A5WzoHPQCOkPiKJj2Y46/5w=;
	b=x1cLQb24jFnhrqTBksDr6/2gWL9OSzLy2HEMFIFmDEXkv7ICin0QhjgISemcaHbn7+8X
	 1dQzTL2V7d2tWqOx9nugDT2k5thfhzDTyBhXeGZ5cdsgvyy2XSkk5MunjRSHuYtCX3T3o
	 1PACCjfGmPmn+qcpJyJN/9xX0lUDbYu4hihUiznnD+HL9Fd7h/Ec8bgLUSttMF7F0nPVd
	 2CQnRhLgEp70fG4QMcaWHdo6xAQHjGobu5JHrnyEECEgkpQHrpx6W14Q2sH0xBpD+d1fG
	 seBsGf1oPlmE7b1XqO6Pe1csfwqNT89Vvu1CAYplWmzZfOrg84L6z58xD8vIThE/+Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jMq1Rqzu;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FC4606A68E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2FC4606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jMq1Rqzu
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so13003835e9.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598442; x=1798203242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TVCN2KtV19/S/6dKoL39A5WzoHPQCOkPiKJj2Y46/5w=;
        b=jMq1RqzuV0Rh002SZvQwz+307f8QOSsZMcFYwMokaTNJr0kR91zNSHXCmRB6PsdJva
         FLk6O4D5X9s5MpjSXoLLtfEuEU2aUGGUvwbVNH/dfJru5mmKJJy93m61wRFzYwpnepFD
         miGPdwb3WSADrne9Pt6oS3Mf5NrQX6kmUGbVeAvwTFq7R94CMkuEHv157+5Zww3AMiEW
         aJI33nqUZUITolh7bLTXrdDCrE9+QflUmn7EBgJ08TEcceMEK7WMk5x6TgHT6PRcQXDy
         4biqT9Nxx/0ffaZb4/MLE3lwU5ZrV4PrhNa0xSYecx1fNIAlcNgukfkDH9ZWiO/y+dL0
         tx/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598442; x=1798203242;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVCN2KtV19/S/6dKoL39A5WzoHPQCOkPiKJj2Y46/5w=;
        b=zl6EBO6pv475oH/kgz2dW+sbWJNgieinqGXz1JyVAfqNyeYPBt/3nMZb7lZnW0bxMP
         ZnY5UYyJqTHYLn9UnFuFvZw7MXtS4uBp/mq+kfIeEEgo+NLK8Ut4G+YcB8qit3/vd9He
         SI70k6BLJWg0LBbDSU8B/fEYJMUDUT/TjfkLCVE+IJ2Afg1GKfNviQJtqHy8pX1/pQ6L
         7n3PPXev21Ra6+SCRl6pp8Gur4i5nK617InSJD49GDnDl0rlf7sIHG2bHbamPBkd59uA
         CIemnCOIT4S1VIquhW90MQ0Nw5KfY5f3HJwuxrv8epGVjof4V7dvy2JdEVKIgI6DnPHC
         CGVQ==
X-Forwarded-Encrypted: i=1; AL+hErH+mWhvBEn3OCsKJcmzJsGc3rj2rxboIwut1T8vWk8f+U92PtElgkJoMf2KWEni6YnB3oUvkIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkVkdAiMDyVUEyludVqQ50vxFofARqgXW8WhUe4waZTEDKPLBK
	vslf0k11YjFtHii8OScpEbJf98gvU+10niY5bblrherNTZs6lURDL0+V
X-Gm-Gg: AZFdTZc81e+WbKUrRzL3qz93V2SRRZUi2lB6kTLYPYMnPFJpk0taSFdXjiVU1+taBId
	G+7KKO/0N5CXjuYTVDisyJNzge4aUWH60rEzRQEeoIWAL9oH0WWeXlf7mOqXMb09/iBS6s2D9w0
	4nqa3oftSzlZkOpBDSU9fjlC1k8FCu3C8AIb3pztHVfs0I8dOBrgqjcEAT54q9c/2FIZfRsWbeO
	4B59Hgp2Pjyz8VTrTQVEKWTJPBM57MN20q7pGoCx0DAcsAThgLWL7dPQ+ngnsUbr4jZYL9sGWRH
	yZFObTaoy5OMY/1tqtLRf9BKArHSw5WojH0AtSQPdHGMB/OgkpWUWwS/aC+CbyasnBIFG3NoZmX
	SHrlVcdkpSuPQ3P/wCtHvG64l0DFkERbp1+kLbse8DH0q/MGo3BvNOQpmtFTCSi9Bk9lS9x8WxM
	9+p7vncX2GjQlEnz5ZaUsy8BO+3am95zLO2X4XCkyiEkwCXpZmAnCamFVzybJKam2/3Nr+z3ms8
	y4DwGmd8FBrD1B3MVRVwhtjDOqhkUS5Guq+2/AfNlJ4YF3aPHLpnMDTnR5+5FAOJaCGPReoD9Oz
	twD4Vg+jjwWZcq9AXjszSbnmqpJSK2b5LKi7LBEQFYL6P4uOX1phGFL+2XKhYNbemURuzOWLaFo
	4IKj58PEg+ng=
X-Received: by 2002:a05:600d:18:b0:4bd:a053:c821 with SMTP id 5b1f17b1804b1-4bda053ca58mr64975075e9.33.1797598442006;
        Fri, 18 Dec 2026 04:54:02 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm265293085e9.5.2026.12.18.04.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:54:01 -0800 (PST)
Date: Fri, 18 Dec 2026 12:54:00 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell
 <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Kuniyuki
 Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, "Paul E. McKenney"
 <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, Neeraj
 Upadhyay <neeraj.upadhyay@kernel.org>, Joel Fernandes
 <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, Boqun Feng
 <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt
 <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>
Subject: Re: [PATCH v1 net-next 5/6] tcp: Sort reuseport groups in lhash2.
Message-ID: <20261218125400.1a2950f5@pumpkin>
In-Reply-To: <20261216072809.1914227-6-kuniyu@google.com>
References: <20261216072809.1914227-1-kuniyu@google.com>
	<20261216072809.1914227-6-kuniyu@google.com>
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

On Wed, 16 Dec 2026 16:27:13 +0900
Kuniyuki Iwashima <kuniyu@google.com> wrote:

> inet_lhash2_lookup() and inet6_lhash2_lookup() immediately return
> a socket from a reuseport group once a matching SO_REUSEPORT listener
> beats hiscore, without scanning the rest of the lhash2 bucket.
> 
> Currently, inet_hash() only appends AF_INET6 SO_REUSEPORT listeners
> to the tail of the bucket and prepends all other listeners to the
> head.
> 
> As a result, listener selection depends on listen() order and does
> not always pick the highest-priority listener.
> 
> For example, if sk1 and sk2 below both enable SO_REUSEPORT and sk1
> calls listen() before sk2, sk2 is placed ahead of sk1 in the same
> lhash2 bucket:
> 
>         addr            sk->sk_bound_dev_if
>   sk1 : 192.168.0.1:80                 eth1
>   sk2 : 192.168.0.1:80                    0
> 
> Then, packets to 192.168.0.1:80 arriving on eth1 match sk2 first
> and immediately return from inet_lookup_reuseport(), even though
> sk1 has a higher score.
> 
> The same issue happens when a lower-score SO_REUSEPORT listener
> is prepended ahead of a higher-score non-reuseport listener.
> 
> Let's store a group score in struct sock_reuseport and sort
> reuseport groups in lhash2.
> 
> The order is non-reuseport to reuseport, and reuseport groups
> are sorted by the score in the descending order.
> 
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> ---
> Cc: "Paul E. McKenney" <paulmck@kernel.org>
> Cc: Frederic Weisbecker <frederic@kernel.org>
> Cc: Neeraj Upadhyay <neeraj.upadhyay@kernel.org>
> Cc: Joel Fernandes <joelagnelf@nvidia.com>
> Cc: Josh Triplett <josh@joshtriplett.org>
> Cc: Boqun Feng <boqun@kernel.org>
> Cc: Uladzislau Rezki <urezki@gmail.com>
> Cc: Steven Rostedt <rostedt@goodmis.org>
> Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: Lai Jiangshan <jiangshanlai@gmail.com>
> Cc: Zqiang <qiang.zhang@linux.dev>
> ---
>  include/linux/rculist_nulls.h | 21 +++++++++++++++++++
>  include/net/sock.h            |  6 ++++++
>  include/net/sock_reuseport.h  |  5 +++--
>  net/core/sock_reuseport.c     | 18 ++++++++++++++++
>  net/ipv4/inet_hashtables.c    | 39 +++++++++++++++++++++++++++++------
>  5 files changed, 81 insertions(+), 8 deletions(-)
> 
> diff --git a/include/linux/rculist_nulls.h b/include/linux/rculist_nulls.h
> index a97c3bcb1656..89373063442b 100644
> --- a/include/linux/rculist_nulls.h
> +++ b/include/linux/rculist_nulls.h
> @@ -152,6 +152,27 @@ static inline void hlist_nulls_add_tail_rcu(struct hlist_nulls_node *n,
>  	}
>  }
>  
> +/**
> + * hlist_nulls_add_before_rcu
> + * @n: the element to add to the hash list, which must be private.
> + * @next: hlist node to add it before, which must be non-NULL.
> + *
> + * Description:
> + * Adds the specified element @n before the specified hlist_nulls_node @next,
> + * while permitting racing traversals.
> + *
> + * Same rules with hlist_nulls_add_head_rcu() and hlist_nulls_add_tail_rcu()
> + * are applied.
> + */
> +static inline void hlist_nulls_add_before_rcu(struct hlist_nulls_node *n,
> +					      struct hlist_nulls_node *next)
> +{
> +	WRITE_ONCE(n->pprev, next->pprev);
> +	WRITE_ONCE(n->next, next);
> +	rcu_assign_pointer(hlist_nulls_pprev_rcu(n), n);
> +	WRITE_ONCE(next->pprev, &n->next);
> +}
> +
>  /* after that hlist_nulls_del will work */
>  static inline void hlist_nulls_add_fake(struct hlist_nulls_node *n)
>  {
> diff --git a/include/net/sock.h b/include/net/sock.h
> index cf1aa5750cb6..3ce20e517217 100644
> --- a/include/net/sock.h
> +++ b/include/net/sock.h
> @@ -933,6 +933,12 @@ static inline void __sk_nulls_add_node_tail_rcu(struct sock *sk, struct hlist_nu
>  	hlist_nulls_add_tail_rcu(&sk->sk_nulls_node, list);
>  }
>  
> +static inline void __sk_nulls_add_node_before_rcu(struct sock *sk,
> +						  struct hlist_nulls_node *next)
> +{
> +	hlist_nulls_add_before_rcu(&sk->sk_nulls_node, next);
> +}
> +
>  static inline void sk_nulls_add_node_rcu(struct sock *sk, struct hlist_nulls_head *list)
>  {
>  	sock_hold(sk);
> diff --git a/include/net/sock_reuseport.h b/include/net/sock_reuseport.h
> index 5fe60bb1c47a..edcb9bcafcc8 100644
> --- a/include/net/sock_reuseport.h
> +++ b/include/net/sock_reuseport.h
> @@ -23,8 +23,9 @@ struct sock_reuseport {
>  	unsigned int		synq_overflow_ts;
>  	/* ID stays the same even after the size of socks[] grows. */
>  	unsigned int		reuseport_id;
> -	unsigned int		bind_inany:1;
> -	unsigned int		has_conns:1;
> +	unsigned short		bind_inany:1;
> +	unsigned short		has_conns:1;
> +	unsigned short		score;

There is no need to change the the first two to 'short'.
The structure layout will be the same.
Indeed, changing them to u8 could well make the code smaller/faster.
(But it wouldn't be obvious that there are 14 spare bits.)

David

>  	struct bpf_prog __rcu	*prog;		/* optional BPF sock selector */
>  	struct sock		*socks[] __counted_by(max_socks);
>  };
> diff --git a/net/core/sock_reuseport.c b/net/core/sock_reuseport.c
> index 7fe23859d871..382d465d534b 100644
> --- a/net/core/sock_reuseport.c
> +++ b/net/core/sock_reuseport.c
> @@ -187,6 +187,19 @@ static struct sock_reuseport *__reuseport_alloc(unsigned int max_socks)
>  	return reuse;
>  }
>  
> +static unsigned short reuseport_compute_score(struct sock *sk)
> +{
> +	unsigned short score = 0;
> +
> +	if (sk->sk_family == AF_INET)
> +		score |= REUSEPORT_SCORE_IPV4;
> +
> +	if (sk->sk_bound_dev_if)
> +		score |= REUSEPORT_SCORE_IFINDEX;
> +
> +	return score;
> +}
> +
>  int reuseport_alloc(struct sock *sk, bool bind_inany)
>  {
>  	struct sock_reuseport *reuse;
> @@ -215,6 +228,8 @@ int reuseport_alloc(struct sock *sk, bool bind_inany)
>  		 */
>  		if (bind_inany)
>  			reuse->bind_inany = bind_inany;
> +
> +		reuse->score = reuseport_compute_score(sk);
>  		goto out;
>  	}
>  
> @@ -235,6 +250,7 @@ int reuseport_alloc(struct sock *sk, bool bind_inany)
>  	reuse->bind_inany = bind_inany;
>  	reuse->socks[0] = sk;
>  	reuse->num_socks = 1;
> +	reuse->score = reuseport_compute_score(sk);
>  	reuseport_get_incoming_cpu(sk, reuse);
>  	rcu_assign_pointer(sk->sk_reuseport_cb, reuse);
>  
> @@ -280,6 +296,7 @@ static struct sock_reuseport *reuseport_grow(struct sock_reuseport *reuse)
>  	more_reuse->bind_inany = reuse->bind_inany;
>  	more_reuse->has_conns = reuse->has_conns;
>  	more_reuse->incoming_cpu = reuse->incoming_cpu;
> +	more_reuse->score = reuse->score;
>  
>  	memcpy(more_reuse->socks, reuse->socks,
>  	       reuse->num_socks * sizeof(struct sock *));
> @@ -400,6 +417,7 @@ static int reuseport_resurrect(struct sock *sk, struct sock_reuseport *old_reuse
>  
>  		reuse->reuseport_id = id;
>  		reuse->bind_inany = bind_inany;
> +		reuse->score = reuseport_compute_score(sk);
>  	} else {
>  		/* Move sk from the old group to the new one if
>  		 * - all the other listeners in the old group were close()d or
> diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
> index 95b577224c6e..bcfd4b51ad4f 100644
> --- a/net/ipv4/inet_hashtables.c
> +++ b/net/ipv4/inet_hashtables.c
> @@ -794,6 +794,32 @@ static int inet_reuseport_add_sock(struct sock *sk,
>  	return reuseport_alloc(sk, inet_rcv_saddr_any(sk));
>  }
>  
> +static void inet_reuseport_hash_sock(struct sock *sk,
> +				     struct inet_listen_hashbucket *ilb2)
> +{
> +	const struct hlist_nulls_node *node;
> +	struct sock_reuseport *reuse;
> +	unsigned short score;
> +	struct sock *sk2;
> +
> +	reuse = rcu_dereference_protected(sk->sk_reuseport_cb, 1);
> +	score = reuse->score;
> +
> +	sk_nulls_for_each_rcu(sk2, node, &ilb2->nulls_head) {
> +		if (!sk2->sk_reuseport)
> +			continue;
> +
> +		reuse = rcu_dereference_protected(sk2->sk_reuseport_cb, 1);
> +		if (reuse->score > score)
> +			continue;
> +
> +		__sk_nulls_add_node_before_rcu(sk, &sk2->sk_nulls_node);
> +		return;
> +	}
> +
> +	__sk_nulls_add_node_tail_rcu(sk, &ilb2->nulls_head);
> +}
> +
>  int inet_hash(struct sock *sk)
>  {
>  	struct inet_hashinfo *hashinfo = tcp_get_hashinfo(sk);
> @@ -829,13 +855,14 @@ int inet_hash(struct sock *sk)
>  		err = inet_reuseport_add_sock(sk, ilb2);
>  		if (err)
>  			goto unlock;
> -	}
> -	sock_set_flag(sk, SOCK_RCU_FREE);
> -	if (IS_ENABLED(CONFIG_IPV6) && sk->sk_reuseport &&
> -		sk->sk_family == AF_INET6)
> -		__sk_nulls_add_node_tail_rcu(sk, &ilb2->nulls_head);
> -	else
> +
> +		sock_set_flag(sk, SOCK_RCU_FREE);
> +		inet_reuseport_hash_sock(sk, ilb2);
> +	} else {
> +		sock_set_flag(sk, SOCK_RCU_FREE);
>  		__sk_nulls_add_node_rcu(sk, &ilb2->nulls_head);
> +	}
> +
>  	sock_prot_inuse_add(sock_net(sk), sk->sk_prot, 1);
>  unlock:
>  	spin_unlock(&ilb2->lock);

