Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296004;
	b=kRjmdnPndHIwORewynNAMEF2OFAvSs0chOkHai69dddBRkzddZw31l0MnIWXZh6Ujxs6
	 UXT4+jKmocdyFrfkafsXsrp9BKgPyQz0647sBoDwQ/x+zTbtk7/pNYEyHbfTiFHWTGAs+
	 KbRXLap3sBa319KUmNAdgKT1EIQJPQBwfOW56hdVsN85GCxH37n0M6QOyxZhz7y6ZPIrz
	 qDvUxbquBMyIv0V5Sn73SoYWTOcIWQ+Ljr66snfs+LcjhYoDWxqeDXrVqJ/pIacFDo5cQ
	 u+qmnTLJ+YhjifIv+oolaHwUyPcqb70oNxESMu0nE6ekHMYWsHrvtaXgDtMKJhdJjIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ljnHLAGY6Cm9Fjgyvt6j/HrQw4IGd0AvCMro/74UA0A=;
	b=mxi4QakgpUYm5l9dub00vQnlH2E5mS57AetnIU0naXph4wuq1yd6eU+9Eif3FvSUSVLn
	 /fiLdbCAhxOGXQ65Y4NUZHX4CLmnnELkfExDm8Gun7P8SbBcbfUOs0Ii/WLo77GVHSpJz
	 0P/aE98rUnaGpaCnZVkbd5EkhUyHy2TxQk4oZ//8/KL3v5M9QJRG7TowJVr+1JqLQikmO
	 RVulFMXTDKB/9Q9UWYhqfFGl3xuK5MKtc1LRQNORldEo70LioYxTefz7ECcQxbrREmvLV
	 WUABkrdmhCY/OQhOzRtmm3tCYuF0t/TOqozoTvo+sApu6DeUGGR1/4cUv/SgnTCoCFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZtLN2Arl;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF65606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 11:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF65606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZtLN2Arl
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a065e2933fso7151333b3a.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 03:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796296003; x=1796900803; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ljnHLAGY6Cm9Fjgyvt6j/HrQw4IGd0AvCMro/74UA0A=;
        b=ZtLN2Arlf5GbW1FoOua/QrudTrynbzwbb7T4++BWcWLao39B0g3jxadPFogwB4grP8
         mW2+a034k+8VZHQqewkZKQyfA1zpSVeqy4zxAn7UzbKhNmMLv5s02Dn3tVmSd0Y9gPFF
         eIvz0ptKcHiHq2NLqbypIKbetvN2FRU9/mpytIMbaJlfkyJU/Nh+bCHR/BstZXYmf3Da
         PipwJOfREHhmwgK+zEbnsNl5nQcFURoeFkMUUfgqnuRmp6/AXgYvz2kUR9ltQ0f3ek86
         7CzX3xiyABBcD985zi4gm0JKflUW2qTIoF3mFFXxpIy4jtj1yuhZhGcAzgvFi0aa3eV8
         tHhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296003; x=1796900803;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljnHLAGY6Cm9Fjgyvt6j/HrQw4IGd0AvCMro/74UA0A=;
        b=je1qzy3Q5UQaTLG7B/QXFJ90t6S6yC6bDh35uoRKKfCZ5+uA9GToAPLUlBXNJeVq7y
         OvP1ib1x2mJCFdlFNzmEgAt86/27MNZ4bEjubRVJ9A3GZ9PuD3cmf3GiES/Ak3mBbkrA
         1vqKt+bnR+Yv58gqPFEkIYjgPkkOsLoMzfih3E/3EfLxJyDen+q/PErT1D7HXwXyDcDA
         oKXFGXHb/Bqx0+h6J0kCh4vf6v6g8UAho8PD0X4mmW/b8wBncbRCiUOTbtPML0M6+H+j
         xps9JP7GTMbOGKDpfBiaZXwOtBbyKAnKbBZAc30PZYXSH3+p9LjZ8UKX8xnD9ui8eCrW
         zJBQ==
X-Gm-Message-State: APuU4Z9fPy8CsfFc3n0OQpnUzqzqtiMyrjLee1snIf+IUiuHHzU05h5K
	FpRNMeVnQ9b5eyWtGg1gceC2I/B211jKkyXXsGNntcbQVi6gDg4J5h6TZ+cz1Rf9NKk+vo6/FP1
	oPqnf4Q==
X-Received: from pgv34.prod.google.com ([2002:a63:1562:0:b0:cde:4911:8355])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:c887:b0:3ff:f20b:d2ec
 with SMTP id adf61e73a8af0-4014dd66078mr51367304637.52.1796296003375; Thu, 03
 Dec 2026 03:06:43 -0800 (PST)
Date: Thu, 3 Dec 2026 20:06:42 +0900
In-Reply-To: <20261201100024.183043-1-jiayuan.chen@linux.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201100024.183043-1-jiayuan.chen@linux.dev>
Message-ID: <axFM0APnT45iKmR9@google.com>
Subject: Re: [PATCH net-next] tcp: rstreason: introduce SK_RST_REASON_TCP_LISTEN_OVERFLOW
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>
Content-Type: text/plain; charset="us-ascii"

On Tue, 01 Dec 2026 18:00:23 +0800, Jiayuan Chen wrote:
> In tcp_check_req(), the RST sent for accept queue overflow and others
> and the RST sent for a SYN in window both use
> SK_RST_REASON_INVALID_SYN, so the tcp_send_reset tracepoint can not
> tell them apart.
> 
> Add SK_RST_REASON_TCP_LISTEN_OVERFLOW for the former.
> 
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
>  include/net/rstreason.h  | 6 ++++++
>  net/ipv4/tcp_minisocks.c | 4 +++-
>  2 files changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/include/net/rstreason.h b/include/net/rstreason.h
> index 979ac87b5d994..05bcc84b740c3 100644
> --- a/include/net/rstreason.h
> +++ b/include/net/rstreason.h
> @@ -23,6 +23,7 @@
>  	FN(TCP_STATE)			\
>  	FN(TCP_KEEPALIVE_TIMEOUT)	\
>  	FN(TCP_DISCONNECT_WITH_DATA)	\
> +	FN(TCP_LISTEN_OVERFLOW)		\
>  	FN(MPTCP_RST_EUNSPEC)		\
>  	FN(MPTCP_RST_EMPTCP)		\
>  	FN(MPTCP_RST_ERESOURCE)		\
> @@ -123,6 +124,11 @@ enum sk_rst_reason {
>  	 * disconnecting, so we have to send an RST.
>  	 */
>  	SK_RST_REASON_TCP_DISCONNECT_WITH_DATA,
> +	/**
> +	 * @SK_RST_REASON_TCP_LISTEN_OVERFLOW: listener queue full
> +	 * Only sent when net.ipv4.tcp_abort_on_overflow is set.
> +	 */
> +	SK_RST_REASON_TCP_LISTEN_OVERFLOW,
>  
>  	/* Copy from include/uapi/linux/mptcp.h.
>  	 * These reset fields will not be changed since they adhere to
> diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
> index a05bb02e204c3..be467a0e13d19 100644
> --- a/net/ipv4/tcp_minisocks.c
> +++ b/net/ipv4/tcp_minisocks.c
> @@ -689,6 +689,7 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
>  			   bool fastopen, bool *req_stolen,
>  			   enum skb_drop_reason *drop_reason)
>  {
> +	enum sk_rst_reason rst_reason = SK_RST_REASON_INVALID_SYN;
>  	struct tcp_options_received tmp_opt;
>  	struct sock *child;
>  	const struct tcphdr *th = tcp_hdr(skb);
> @@ -960,6 +961,7 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
>  		inet_rsk(req)->acked = 1;
>  		return NULL;
>  	}
> +	rst_reason = SK_RST_REASON_TCP_LISTEN_OVERFLOW;
>  
>  embryonic_reset:
>  	if (!(flg & TCP_FLAG_RST)) {
> @@ -968,7 +970,7 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
>  		 * avoid becoming vulnerable to outside attack aiming at
>  		 * resetting legit local connections.
>  		 */
> -		req->rsk_ops->send_reset(sk, skb, SK_RST_REASON_INVALID_SYN);
> +		req->rsk_ops->send_reset(sk, skb, rst_reason);

these hunks conflict with 7e11cfaed2bd, so please repost
after it lands net-next, probably tomorrow.

---
pw-bot: cr
