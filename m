Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515342;
	b=nFi+/81ts9W4UXOl4f88IEgPGZU1WvWmdeQPAeVSuWlKHGfBXFEB7gsf8SL0GjpAV+i9
	 0VmzXWnqyZMOcFjM6fGLH9uHPlowyBQ6+rBd8Z5kfEKm8eV54LdhQDBTJr9UMdJ+VCefg
	 HS/En5XpQ/MnitLJAt0zLneqkxscRYyNPQiof94/jW+fLHMd/0XYyMUzbHAHYzyRnBNSQ
	 1O7yS40Bo4tsnqNoztyqh+o7n0QxiuBan7NDYHMjVRm53ccSXfQtYKPzDlN6ZBni0rjn+
	 w3nM7qEERoNJk7hVtdjWQFyP7GKltkIEqbyYgWB/Fx7pJ7FVLrKqLllasRrTSPhLeVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515342;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=okwmJm9ji6FFMArIFQDWcd4Fvnb9YmHkRsRvpUUP1g0=;
	b=O1j/VkuwZobQ0XQDJzpximmas6eStwUUUBpiqaKbiYly9hqXANLaXxs+RbeUtCZhNS+x
	 L5KHWDG5DsBWjYAPY3gJgZUYPAB3iB38Sw+qOThWojBKkkbuzNYQKTzGHoJVV9dKZjGdA
	 x7wU9L2nH1LfCFWQfE2phWMATqjPD2K3ouxv+IQm6jtaFtaQUafr8VQlX1d1bei9PTF6g
	 2zl5JYIgtOyCZ7U2AItDZTQdGGj4Jx5dxUx7WCbQlPayhleXMxOklQGsf5DHKdbMLQkE6
	 bHyYxoWTFWZWakguIBBAw9UB/hpP27MEODOVzfzfrKOwCPrpeDl4Yup0Zdbi6QBID5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aHrnYsPI;
	arc=none smtp.remote-ip=91.218.175.12
Received: from out-12.mta0.migadu.com (out-12.mta0.migadu.com [91.218.175.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2BB606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 03:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB2BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aHrnYsPI
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5sup2rK0gB3ZjbmCAICUeRxt7kTKKOpg1ktAoasWWvw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798515338; v=1; x=1799120138;
 b=aHrnYsPIRH0LXUFAUeYDd0zvcC8ds5OKPcv8lHjqLglQ5bFmhnEOfo7QO2ym8cjgA3tm70Wj
 KYQwBHiutEFjC+egF3v6Aj4NTyGg8TOdHgNR8lySw1UqUZ0hykULODrlM3wEUxYzca2hoGP8aRU
 SkT0Lot09ggf6S4KeVMd8vJE=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 04bf5c2f937095e6;
	Tue, 29 Dec 2026 03:35:37 +0000
X-Mizu-Trace-ID: 04bf5c2f937095e6
X-Migadu-Flow: FLOW_OUT
Message-ID: <f5c8ef37-381f-4895-9812-1048e47c0053@linux.dev>
Date: Tue, 29 Dec 2026 11:35:29 +0800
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
Subject: Re: [PATCH v2] tcp: roccet: fix pre-init path and initial pacing
To: Ruiqiang Hao <haoruiqiang@kaihong.com>, Eric Dumazet
 <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 netdev@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Tim Fuechsel <t.fuechsel@gmx.de>,
 Lukas Prause <lukas.prause@ikt.uni-hannover.de>
References: <20261229020747.2605965-1-haoruiqiang@kaihong.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261229020747.2605965-1-haoruiqiang@kaihong.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/29/26 10:07 AM, Ruiqiang Hao wrote:
> roccet_control() can run before roccet_init() has initialized the private
> area.  On active open the SYN-ACK is processed by tcp_ack() before
> tcp_finish_connect() runs tcp_init_transfer(), so the control path sees
> zeroed state and trips the curr_min_rtt == 0 warning:
> 
>     TCP ROCCET: Recorded curr_min_rtt is 0


Is there any harm besides the message itself? If not, can we just drop
the pr_err_once() and fix the comment?

> 
> Put the pre-init check in tcp_cong_control() before invoking
> ->cong_control(), rather than adding a ROCCET-local check.  This also
> protects other ->cong_control users such as BBR from running on zeroed
> state.
> 
> The early return must not leave sk_pacing_rate uninitialized.  ROCCET
> enables SK_PACING_NEEDED in roccet_init(), but never sets sk_pacing_rate
> there; core TCP skips its generic pacing update for ->cong_control.
> Initialize the rate in roccet_init() from the initial cwnd and mss, with
> a 1 ms RTT fallback when tp->srtt_us is zero.
> 
> Other ROCCET callbacks can also run before ->init():
> - ->pkts_acked records RTT samples that roccet_reset() later replaces;
> - ->set_state(TCP_CA_Open) and ->ssthresh see the zeroed LAUNCH state;
> - ->set_state(TCP_CA_Loss) calls roccet_reset();
> - ->cwnd_event_tx_start has a slow-start-after-idle branch that can
>   rewrite snd_ssthresh, snd_cwnd and ca->state without checking
>   epoch_start.
> 
> Only ->cong_control drives the per-ACK state machine and updates the
> pacing rate, so it is the callback that must not run before ->init().
> 
> Reproducer:
> 
>     setsockopt(fd, IPPROTO_TCP, TCP_CONGESTION, "roccet", 6);
>     connect(fd, loopback, ...);
>     transfer data
> 

[...]
> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> index ac236ec958a8..60e6af3a43f7 100644
> --- a/net/ipv4/tcp_input.c
> +++ b/net/ipv4/tcp_input.c
> @@ -3909,6 +3909,13 @@ static void tcp_cong_control(struct sock *sk, u32 ack, u32 acked_sacked,
>  	const struct inet_connection_sock *icsk = inet_csk(sk);
>  
>  	if (icsk->icsk_ca_ops->cong_control) {
> +		/*
> +		 * The private area is zeroed until ->init() runs.  ACKs can
> +		 * reach this path before that, for example the SYN-ACK before
> +		 * tcp_finish_connect().
> +		 */
> +		if (!icsk->icsk_ca_initialized)
> +			return;
>  		icsk->icsk_ca_ops->cong_control(sk, ack, flag, rs);
>  		return;
>  	}


This is a lot of change just to silence a pr_err_once().
It also changes the behavior for BBR and BPF CCs


