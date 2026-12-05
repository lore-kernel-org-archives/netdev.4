Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444394;
	b=GCbRzW1bby/dWLUi54RMYdgPzQ1lUyzUZC4I34dWUQeAUmpmZjICUo6uQq8mV7/u5EJo
	 WNwiMidC2i2HpJ/abI1U3HN5qP2hzX/eAN1HAgeBA3fF2l28hhSCweS6ch5+HaqfL2d8H
	 zgPIy7ZmsnUlKHHUn+xll3BAbqFzHmKTDOXP6zm/5OjFgB/dQmO2+VS9mbNHHdGHlVbAr
	 c+eM9IPP1dsKzs/99vXKKJQWIuUNOieH8Pq5AcG7IKqWGO/CTjY43kZ+8HPcfrujUhiCH
	 qum9mwAm2SacIopcK2LCP64VAOWfFlKr/by5ShiO7BcPIjLYEU8e1uBlhQby93AmmMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=gBhn/6euVK81T0Mf4AyE5o0zt904TSAgUHhSBsburaM=;
	b=KS8wxXBl6N3Q2q6ERGas2BvZMYpUn1ypsn21nQ43l/SV96IpP89sqIwOqGAn6yiq64VJ
	 0XE6+HoFCdBubD/amK43JmxnK7fT5/clYeO2AcQvDxoj8yriqVvrrFP38U2EK0MA53wDS
	 EH6sk6CjUqXmh4sF7aLQJCl4Bv0JtzFGWBi38c7vaJThLUaBlIXyLkEHeJdSDrmlqWjSb
	 d1Q/3JyNizjPk3QjUXqDckhrLxkyhzgdNz32+6sJTKxidyWZ3RY0FjxyTokoiPDf0gVns
	 t8WaDV96gTCKaSyptY2J6iYw9Q1AxtYqNSDWK9sS8DzUCeJyintu7nnZtmVN3fiTfhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKnbgk9d;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD50606A697
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 04:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD50606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKnbgk9d
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1093763b3a.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 20:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796444390; x=1797049190; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gBhn/6euVK81T0Mf4AyE5o0zt904TSAgUHhSBsburaM=;
        b=TKnbgk9dJcvjuchG6SqEz8znvqQYB8NOHKj4ApPDpNWeSO3wZxfOqxD5Ggvj8WUWaD
         p65UjbCgtPGpeOPvvhddxHyAGtzS4/IPpAaLxjmzgpS+bqQ3wMblQQnH/DwXI1HzK7Br
         +51bIdOcYm8J45BnWR9NAuWvA/hhI0T+Rhg/kIdrRAJxTj1pYXGty498TFl+/F5ai8pT
         qmWI0yLniO7HdrKDQmg064PD2rZBFo66hhTQRq6MsRM6cTD9+GWQHBYL5EDEqX+BgNzS
         ljDpNdQcKXmGVdzfDc1IV2PHSXopZPrNuc7Beh6e1rYAre72h6PptyIn5g9dXTtELhSh
         6uFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796444390; x=1797049190;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBhn/6euVK81T0Mf4AyE5o0zt904TSAgUHhSBsburaM=;
        b=zrVQ9sIE8AcTw8v9BtBe+AasdRh9mhhIKXXnrqkJF/HGrTKj3MvAjVWQnO1v7ma8iO
         YCOgD5w9i0yCZmksg9NqABIqV8HKcgni3Y/BWhTCoTjwb6ouSuqLGgmnQLeNNVFauaaW
         SMTAz459qd5DOKRBrOiavtLSjHbhULT2FRaAZvMA0eo5RApC4nFEpQl/2stBsb41vOBF
         TzdNOV2H1YS0nOIwtr/C0XgJrG4KZCYdmgjuC5ml+UXAd7mtWq56cdkasm4SQEk4oSF7
         doVzNe61b0TLWQFNc4aAp2jivoiNSTcBn/nckw7LcXALVlQSIxyjQPBcvT8ZxCtji4Vq
         UmIQ==
X-Forwarded-Encrypted: i=1; AL+hErEwDSCKfgez+TA2L1GlxTypJ3863U8w8gjwd7u13+zVYRSUpJyf5SaOst1uTc1NVq8hl1o6W6s=@vger.kernel.org
X-Gm-Message-State: APuU4Z91pVCMz6JCG6PwMFO/SIU7sRxrUm7iBk47HLTTkA8AgTjniWI9
	qSGlXz4TXqvaOGimfvkCZPrwWzZR1pojO70M+RqPmg+X3dsY632Kr+RW
X-Gm-Gg: AZFdTZfAMw5YG81MSKEMQg/PB3o/l6n1dkMareoPiMkYMwTVFbsM8l5KNERftFt/o8j
	BmqTkvVu+sh9JqfMyPkLvDHAPzfw5wAP7yABsuniOI7hWnRLQvx95t7hNVyADaixzIy1QOu7rJ5
	pCq8AddtUp5UPllOvvqdkYile6eMCeG59HwFoZhfH7e9f66XyRTBqly/o1p07Lsb3DTVbtaKVI7
	pvSG1HU6RlSXXgx5pRmazBOe2dYydFvxvrVh0CwL71ojdMLyGBC/t3RNnezVS+CAqkX/NVcSU3r
	Hl6XIAfdJQuN5EZbYCL4AXE2ZuUDo4QCxeH0ICAAbAjJDesUudq6AN4w4JZ7Jch5KNP1EiJep2N
	94XRzngqVPKBNld3QphQAXR4Fk3ICD4HIM/h5T6zLXUFF40PwcSwbY5TdLcYl/aGWLemUu3SzPI
	MsFIQwvg9NrdmtBB52Jwannh63ZOU2XQgm6UdzVxliLG0PipRJO241wyCnSBbUir7rpcEV16pfE
	KaMEHEsO7EvEKatt9fUKEieA6X3vJU/BbYWSC8UYk+hiZhYTOu5BPiUs3voRcUPPsFTmtBuFHSq
	lgO8vX0L7ZQPM71SML1jxX0eSvZmO9KR8gJz7T5ARXjPr8byksF79dFOmdL9/DUS8kPFOPqTg4/
	x2hULK050Axf5JebMXJXU+bxrmvisLoIIp4+uIJquQPLZwVDho3aioYS6
X-Received: by 2002:a05:6a00:178d:b0:8dc:c906:5d9d with SMTP id d2e1a72fcca58-8de2cb4c35fmr3443250b3a.20.1796444389926;
        Fri, 04 Dec 2026 20:19:49 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm2665620b3a.15.2026.12.04.20.19.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:19:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 04:19:48 +0000
Message-Id: <DNCIDZ692S9D.2D3LOO21BE7PI@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <martin.lau@linux.dev>,
 <john.fastabend@gmail.com>, <jakub@cloudflare.com>,
 <jiayuan.chen@linux.dev>, <sd@queasysnail.net>, <kuba@kernel.org>,
 <edumazet@kernel.org>, <ncardwell@google.com>, <kuniyu@google.com>,
 <pabeni@redhat.com>, <davem@davemloft.net>, <horms@kernel.org>,
 <willemb@google.com>, <eddyz87@gmail.com>, <memxor@gmail.com>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>
Subject: Re: [PATCH bpf v2 1/2] bpf, sockmap: Reject a ULP on a socket with
 a psock
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sechang Lim" <rhkrqnwk98@gmail.com>, <bpf@vger.kernel.org>,
 <netdev@vger.kernel.org>
In-Reply-To: <20261204061110.1929596-2-rhkrqnwk98@gmail.com>
References: <20261204061110.1929596-1-rhkrqnwk98@gmail.com> <20261204061110.1929596-2-rhkrqnwk98@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 10:11 PM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
> @@ -147,11 +139,26 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
>  	if (!ulp_ops->clone && sk->sk_state == TCP_LISTEN)
>  		goto out_err;
>
> -	err = ulp_ops->init(sk);
> +	/* A ULP and a psock exclude each other. sk_psock_init() checks
> +	 * icsk_ulp_ops and sets the psock under the same lock.
> +	 */
> +	err = -EBUSY;
> +	write_lock_bh(&sk->sk_callback_lock);
> +	rcu_read_lock();
> +	if (!sk_psock(sk)) {
> +		icsk->icsk_ulp_ops = ulp_ops;

My diff had this bug and the next one, sorry.

TCP clones a listener without lock_sock().
"mptcp" has ->clone, so it passes the TCP_LISTEN check.
Any user can call setsockopt(TCP_ULP, "mptcp") on a plain TCP listener:

  CPU 0                              CPU 1, last ACK of a handshake
  icsk_ulp_ops = &subflow_ulp_ops
                                     tcp_check_req()
                                      inet_csk_clone_lock()
                                       sk_clone_lock() copies the ops
                                       subflow_ulp_clone()
                                        old_ctx is NULL
                                        mptcp_subflow_tcp_fallback()
                                         ctx->tcp_state_change <- oops
  subflow_ulp_init(): -EOPNOTSUPP
  icsk_ulp_ops = NULL

Without the patch icsk_ulp_ops of that listener stays NULL.

No ULP needs a socket that listens already.
mptcp_subflow_create_socket() calls tcp_set_ulp() on a new socket.
Lets refuse TCP_LISTEN for every ULP.
"mptcp" on a listener then returns -ENOTCONN, not -EOPNOTSUPP.
mptcp_connect.c makes that call and checks for -1 only.

> +	err = ulp_ops->init(sk);
> +	if (err) {
> +		icsk->icsk_ulp_ops = NULL;

icsk_ulp_ops of a live socket can go back to NULL now.
getsockopt(TCP_ULP) takes no lock and loads it twice.
The socket is not connected:

  thread 1: setsockopt(TCP_ULP, "tls")   thread 2: getsockopt(TCP_ULP)
  icsk_ulp_ops = &tcp_tls_ulp_ops
                                         if (!icsk->icsk_ulp_ops)
  tls_init(): -ENOTCONN
  icsk_ulp_ops = NULL
                                         icsk->icsk_ulp_ops->name <- NULL

Lets copy the name under rcu_read_lock(), like TCP_CONGESTION does.
tcp_unregister_ulp() calls synchronize_rcu().
So the ops stay valid after module_put() in the error path.

Both fixes are below, against the bpf tree without your patch.

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376..ba38480 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -4609,22 +4609,29 @@ int do_tcp_getsockopt(struct sock *sk, int level,
 			return -EFAULT;
 		return 0;
 	}
-	case TCP_ULP:
+	case TCP_ULP: {
+		const struct tcp_ulp_ops *ulp_ops;
+		char ulp_name[TCP_ULP_NAME_MAX] = {};
+
 		if (copy_from_sockptr(&len, optlen, sizeof(int)))
 			return -EFAULT;
 		len = min_t(unsigned int, len, TCP_ULP_NAME_MAX);
-		if (!icsk->icsk_ulp_ops) {
+
+		/* __tcp_set_ulp() clears icsk_ulp_ops when ->init() fails */
+		rcu_read_lock();
+		ulp_ops = READ_ONCE(icsk->icsk_ulp_ops);
+		if (ulp_ops)
+			memcpy(ulp_name, ulp_ops->name, sizeof(ulp_name));
+		else
 			len = 0;
-			if (copy_to_sockptr(optlen, &len, sizeof(int)))
-				return -EFAULT;
-			return 0;
-		}
+		rcu_read_unlock();
+
 		if (copy_to_sockptr(optlen, &len, sizeof(int)))
 			return -EFAULT;
-		if (copy_to_sockptr(optval, icsk->icsk_ulp_ops->name, len))
+		if (copy_to_sockptr(optval, ulp_name, len))
 			return -EFAULT;
 		return 0;
-
+	}
 	case TCP_FASTOPEN_KEY: {
 		u64 key[TCP_FASTOPEN_KEY_BUF_LENGTH / sizeof(u64)];
 		unsigned int key_len;
diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
index b58045d..a1c17d1 100644
--- a/net/ipv4/tcp_ulp.c
+++ b/net/ipv4/tcp_ulp.c
@@ -144,7 +144,7 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
 		clear_bit(SOCK_SUPPORT_ZC, &sk->sk_socket->flags);

 	err = -ENOTCONN;
-	if (!ulp_ops->clone && sk->sk_state == TCP_LISTEN)
+	if (sk->sk_state == TCP_LISTEN)
 		goto out_err;

 	err = ulp_ops->init(sk);

But the fixes to sockmap don't seem to end.
So let's disable it in kconfig.

pw-bot: cr
