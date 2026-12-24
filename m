Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079538;
	b=YjnvIgErwERWht+ONlwRjEXONYYzp4byopY1JFEOlSntUefsvPbkuTIVlQcfnsFv2kph
	 kVFRzs+8uYLCjRPBi1T1pFe/6CrjoU9HOXSBcn8Cu3zjiG4XDMQtJq4WfAUC77BtU4bXH
	 vEll/kObAv/rPm8CSHDCRRtDxCx9AG2Qg1JqRhVV1uTC8vT626LO3CyI2El6d5l6tmxtz
	 JF0LLm7wCTnE2KVZ7Y00LoVvQBmyfbyqZb14dyyCtRGvsYpZ0Y3ln2GKT7NdjLy5weRcb
	 4Y3T6qNdVjYfZt7V0q8doYjiZy8Iq9Rf3HWfylJYuAMrAJURQ7pLapW9N54fmJULpgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079538;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0zqs3Md6tr8TYBT/bcMulXj5zcaFjk/pezjdhsI/4AE=;
	b=uX3WLQd30w4wRfngmyLX08qpS4AErtHxFBwktHrZOlRqp8l7y/sPDjZPVw1gtoA8rLKJ
	 uBgoK/m2/iCcvZBCPnyM/Tc/3yHJYSV2s//2VrfEgGcNp8BV9pcQihQsuaGpQg+ahM0I6
	 YoTsBwslrPnsIXk14u4PJ/ik7Xjsj3TOwcg3hKi+GwwrvNS0SjAhl/Je2MWzVd47QRyeU
	 VxHBYRVry8OTP5nyv0tmGtAe4HRji4hEwp4Zo3VoW6A99ruCzNuo8n9/C7cLc4Ck0ystf
	 eOfccHz0SVMCkm5WG0F0XYH4ZQ/FwNmA3255TolTW7R8KG+sjeSsLnEKwhp5VpjM8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6Z7OgQ5;
	arc=none smtp.remote-ip=91.218.175.104
Received: from out-104.mta0.migadu.com (out-104.mta0.migadu.com [91.218.175.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC06E606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 02:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC06E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6Z7OgQ5
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=N0pI+8wMHUz3cFG3oXf3o7C5xd76XS4Xoj0vb92ZzyI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798079534; v=1; x=1798684334;
 b=w6Z7OgQ5JUtqEAr9zsg0kBqakXdoaLXH3k3OJlplmgbFNDF0ye7G8PcDBu/EGgcdI/+/32tg
 kyCL3uMqoUZuBX84a9NcErSyQ6XtA4xV+SYpIZ4Q6fmPAs/1ulc1WfyQQG/F1+WGvn3EXf7tMVq
 oKstzoC7dsZoxbBCTLb5Umug=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0c9564f7dc6bc32a;
	Thu, 24 Dec 2026 02:32:14 +0000
X-Mizu-Trace-ID: 0c9564f7dc6bc32a
X-Migadu-Flow: FLOW_OUT
Message-ID: <370d9094-92b0-4440-aa47-92ca7c652d79@linux.dev>
Date: Thu, 24 Dec 2026 10:32:09 +0800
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
Subject: Re: [PATCH net] sock_diag: add missing netlink_ns_capable() check for
 SOCK_DESTROY
To: Asterios Panoras <asteriosp98721@gmail.com>, netdev@vger.kernel.org
Cc: edumazet@kernel.org, kuniyu@google.com, pabeni@redhat.com,
 willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org,
 ncardwell@google.com
References: <179803980243.2731582.16893190841696331558@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <179803980243.2731582.16893190841696331558@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/23/26 11:30 PM, Asterios Panoras wrote:
> SOCK_DESTROY lets a process with CAP_NET_ADMIN close sockets that belong
> to other processes. The request is sent over a netlink socket, and this
> is what "ss -K" uses.
> 
> The permission check is in sock_diag_destroy(). It uses ns_capable(),
> which only looks at the process that sends the request. The netlink
> socket may have been opened by a different process with fewer
> privileges, and that one is not checked.
> 
> The same problem was fixed for other netlink code in 2014, in commit
> 90f62cf30a78 ("net: Use netlink_ns_capable to verify the permisions of
> netlink messages"), which also explains why both processes have to be
> checked. SOCK_DESTROY was added in 2015 with the old kind of check, so I
> think it was just missed.
> 
> Fix it by using netlink_ns_capable(), which looks at both. It needs the
> request skb, so pass it to sock_diag_destroy() from the TCP, UDP and RAW
> code.
> 
> "ss -K" works as before. It sets a destination address when it sends the
> request, and in that case only the sender is checked, see commit
> 2d7a85f4b06e ("netlink: Only check file credentials for implicit
> destinations").
> 
> I tested this on the current net tree with User Mode Linux. The test
> opens a netlink socket without CAP_NET_ADMIN and then sends the request
> with CAP_NET_ADMIN:
> 
>   before: the request is accepted and the target socket is closed
>   after:  the request fails with EPERM and the target socket stays open
> 
> The result is the same for TCP, UDP and RAW sockets. When both have
> CAP_NET_ADMIN, the request still works. I can share the test program
> privately.
> 
> I also ran "ss -K" on TCP (IPv4 and IPv6) and UDP sockets. As root it
> closes them, and without CAP_NET_ADMIN it fails, same as before.
> 
> I did not find a selftest for SOCK_DESTROY. I ran two that use sock_diag,
> net/af_unix/diag_uid and net/mptcp/diag.sh. The results are the same with
> and without the patch: no failures, and 3 checks of diag.sh are skipped.
> 
> An AI assistant (Claude) was used to help find and fix this. I reviewed
> the patch myself.
> 
> Fixes: 64be0aed59ad ("net: diag: Add the ability to destroy a socket.")
> Signed-off-by: Asterios Panoras <asteriosp98721@gmail.com>


Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>

> ---
>  include/linux/sock_diag.h | 2 +-
>  net/core/sock_diag.c      | 4 ++--
>  net/ipv4/raw_diag.c       | 2 +-
>  net/ipv4/tcp_diag.c       | 2 +-
>  net/ipv4/udp_diag.c       | 2 +-
>  5 files changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/include/linux/sock_diag.h b/include/linux/sock_diag.h
> index 110978dc9..76d3b9bf6 100644
> --- a/include/linux/sock_diag.h
> +++ b/include/linux/sock_diag.h
> @@ -95,5 +95,5 @@ bool sock_diag_has_destroy_listeners(const struct sock *sk)
>  }
>  void sock_diag_broadcast_destroy(struct sock *sk);
>  
> -int sock_diag_destroy(struct sock *sk, int err);
> +int sock_diag_destroy(const struct sk_buff *in_skb, struct sock *sk, int err);
>  #endif
> diff --git a/net/core/sock_diag.c b/net/core/sock_diag.c
> index f67accd60..0308b1df0 100644
> --- a/net/core/sock_diag.c
> +++ b/net/core/sock_diag.c
> @@ -309,9 +309,9 @@ static int sock_diag_bind(struct net *net, int group)
>  	return 0;
>  }
>  
> -int sock_diag_destroy(struct sock *sk, int err)
> +int sock_diag_destroy(const struct sk_buff *in_skb, struct sock *sk, int err)
>  {
> -	if (!ns_capable(sock_net(sk)->user_ns, CAP_NET_ADMIN))
> +	if (!netlink_ns_capable(in_skb, sock_net(sk)->user_ns, CAP_NET_ADMIN))

nit: Using netlink_net_capable(skb, cap) is simpler.


