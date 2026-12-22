Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927639;
	b=mWHfp3gULn3YPYD6XnafDPf43gi61xY0Q1rZ43zFUUK2Prhlvvoaw3nSX9jTYPMg7EzM
	 2SfIWy5++6zSjvjv+jPVSDkHAbeVwIOHzHcF+009dt6BUfRUtOZNe17Z1vH8MbSkhvVVP
	 5CRrM6QU6MVVQ8W94rjhpPFhBgGujw3AY4Tanq309254R3p3zY3T6UqRvTjaVSNLcxb77
	 c8M518xgaN4dTgwpU5bLrzdVzqJMjZp+zyaTjEo8IJ9gz+b3DFlOrWT0t7oc716MTchhL
	 6HkZmjRXgqedylHAoTCJGBiYw5c7E/zmxXr+nJqGCs4LMyTEyI9odmfL6IcQqyfiUBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927639;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f1ZfkVB3rVbz5k6kHk9Ke8pb39TVpEa4Kdfu+gBKqY4=;
	b=0/18XhcMvG6o8YVyMMC61KWZNtvdqm9irJemeC2GDHfMw4n8JD1VFPKoKGJSFO/yKtd7
	 95F0Z2ONEoKAp2RZrf2tYRcUEC1O0V68wdLHK+QIVqADPe6QrXfzgjUoxLyRtnNAcbs7Q
	 fMMwOwH8+RsZtRrmotpahz1hdWvvGXPXRtb8XQEAC7u/anwh0ogCcZT5wc+sFrIIZu8+8
	 jo1CQStoW5O0rWMRQJQ0m8OWv8fHZovKKNjYZw9oLZV0N/c13hIF0GHCabDfJtpwPuhEP
	 IEjOUpHkuvAwzArBy8K6DQhpjTTumnw5UKMWtMcKwFyXuGN0nCFrWHTFiTKYkKh3zjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BkJFU+V6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RtIgqYeW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC44A606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC44A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BkJFU+V6;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RtIgqYeW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797927637;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f1ZfkVB3rVbz5k6kHk9Ke8pb39TVpEa4Kdfu+gBKqY4=;
	b=BkJFU+V6NAkxTOXuZ096uJ03HQ4bpcaX5Uwu8XmZRbbypQ2nQraqiSSH2sphLP/S2REo2k
	Y17Hvsjiu2VfvBA75nnamP6Kzyz1FmHMQ3OLd8wDnrL9nW3sp/Ds6PfLJAfTe7yU3m0EpT
	jgab1l8fEU3SgVp+jL3M8u+Q94tGCQ8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-640-QFUeOwtzO-S5tizWbN4N0w-1; Tue, 22 Dec 2026 08:20:36 +0000
X-MC-Unique: QFUeOwtzO-S5tizWbN4N0w-1
X-Mimecast-MFC-AGG-ID: QFUeOwtzO-S5tizWbN4N0w_1797927635
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4eff229ccb0so311796f8f.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797927635; x=1798532435; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f1ZfkVB3rVbz5k6kHk9Ke8pb39TVpEa4Kdfu+gBKqY4=;
        b=RtIgqYeWJG39Qnppcm9hq34IJMacJFnXvJ3qHeZJyH7Dfj+dyBmhuww6vVAMd2RITg
         qtBXwNKLzkF0lKgUpKZugBvHazd9RU9hKrVQYYXL1Xgazi7Tws5UDHN+cBh0pu3eNpPI
         xQ6V1jBGN3yln7vKesbVQtIFB5kFrW9zGge1Mv2tbkoBu0cVxsym+WT0GEVkw/2MeB+l
         LV7/DH1EVt59byhfYcF+tzkCRhEJwQtQb42ijcC4oig0eH8EL/uJHdx+NVe2IhIeOZA3
         IHTC3Cz5hpHGoE7U3/d5qhGbzzUOEyItqH9neI0xJMeE4BiNzXmhKND1yEA+SWWLfBBG
         VfmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927635; x=1798532435;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1ZfkVB3rVbz5k6kHk9Ke8pb39TVpEa4Kdfu+gBKqY4=;
        b=ZLhApVqnvJsmFLShgcX55LJAzQ/Kj2IzkLsfUo6MsL0Ldui1p5b8qI8V4bKoimmi/s
         AxX8NXISXtdnzhl7I/XOM20aAh3uy45d/ZYUp5jwgNJtD9bPmX72ZWUgJnckC0KVYYCx
         7QH3wbmspEaH6dktOf/GwwKzLfxjVjxVCveYY1ObiPAtXxHi/i9Yv1xHQArTVRwvzkwl
         WT1Ap3v50wq4dGdn6VoDI4PXNtrTV9OsgrFil/YBAUok35MWflms9NweabAlCGgdNbeQ
         AVeanccxer3rngeA4GynHvCTr8w5CbANWWIabPYfXp204mLRynsZQFV9QOryWUhGi/ki
         ecAg==
X-Forwarded-Encrypted: i=1; AL+hErFNmKcp5aPL5nly3xeT0BucTO6Stv+rBKI2Hu1/pA9Cz8HAN6fifpSSwP+cBCo6nS1v96kxLQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsqcozbQn75vPwNn/P6+tNxMhtwYT+JQ6yNOdE8o3tB2hk1sGk
	WGuMLm9yzcmJtrSAFUSSyVs/yVMe8wl5sSgkmYUq0XGceDQRKui8ajsH+XTnhTRyeg1GkLtkVFR
	7hwqXPZIqlJ1EcsAw+7EXmeTh2+59Jz99UOXDm2E1xMgDfAamGTQ6IDwXVg==
X-Gm-Gg: AZFdTZe5CIV2ZpKSqr8xC11YfsXKpzZ0UZkakRMa7klu9eQGbc31+0Es5P65r+6wms9
	EvLFpqLfYTbwhZssB1D0a9cYBMSR6upTKv3XAAytJY4DkVuRx32amE87UFGzFDRBI0kzb5ESJaY
	lqYLyZgNV5b9kQhZB9a+AutKCi1BSuYfuSC2x8SPMmXG5I+Nmgv7nGBPOxAAmFkcb4N1fMFupZ/
	QTzVDzrHCNv9ud2atPtc5msISgxE4tFR2e8CR84NUcsrtggGVRsV1cDLPSO31BrSotsdgKiwPHJ
	0Xkq6FSy10xP95EYwn3XgpT2mxD4U2GHKT5qz4muCnpRGdeNmvCqbJYoyRF0+urOlvbaKMkTVYC
	dVOV9RlKJqhChETbq3376AVayiC/dJVpLzSvueRrXlh2cTRL1my69UNTfAuUe4O2lFBUgli9B+0
	R4ESXnStGHmiDzJtiMydwE3/i+4z7RZXdlhIKCch3APpTS0QsYmZ6rVd0=
X-Received: by 2002:a05:6000:184d:b0:4ef:fb02:713b with SMTP id ffacd0b85a97d-4effb7a23cemr2094950f8f.2.1797927634762;
        Tue, 22 Dec 2026 00:20:34 -0800 (PST)
X-Received: by 2002:a05:6000:184d:b0:4ef:fb02:713b with SMTP id ffacd0b85a97d-4effb7a23cemr2094905f8f.2.1797927634281;
        Tue, 22 Dec 2026 00:20:34 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm21249695f8f.30.2026.12.22.00.20.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 00:20:33 -0800 (PST)
Message-ID: <342ed668-783d-4697-bb35-50611a5a2648@redhat.com>
Date: Tue, 22 Dec 2026 09:20:32 +0100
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
Subject: Re: [PATCH net] mptcp: diag: fix use-after-free in subflow_get_info()
To: whipsee@icloud.com, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, horms@kernel.org
References: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 20:51, whipsee@icloud.com wrote:
> tcp_diag_dump() collects the sockets of an ehash bucket under the bucket
> lock, takes a reference on each of them, drops the lock and fills the
> netlink reply afterwards. For a subflow, tcp_diag_get_aux() reads
> icsk_ulp_ops and then calls subflow_get_info().
> 
> subflow_get_info() takes the subflow socket lock first and enters the
> RCU read side only after that. If the subflow is closed in between,
> tcp_cleanup_ulp() runs subflow_ulp_release() under the socket lock. That
> queues the context for freeing, but leaves icsk_ulp_data pointing to it.
> tcp_cleanup_ulp() then clears only icsk_ulp_ops.
> 
> When the reader waited for the socket lock, or was delayed before it,
> the grace period can end before the reader calls rcu_read_lock(). The
> read side does not protect the context in that case, because the free
> was queued before it started. The reader loads the stale icsk_ulp_data
> and reads freed memory, which is then returned to user space in the
> netlink reply.
> 
> Check icsk_ulp_ops again once the lock is held and the RCU read side is
> entered. A cleared pointer means the ULP was already released, so report
> no subflow info, as is done when the context pointer is NULL.
> 
> The window is narrow. To reproduce it reliably, add mdelay(1) before
> lock_sock_fast() in subflow_get_info() and dump MPTCP subflows with
> sock_diag while short-lived MPTCP connections are created and closed.
> KASAN then reports, on a kernel with that delay (line numbers include
> the added delay):
> 
>   BUG: KASAN: slab-use-after-free in subflow_get_info (net/mptcp/diag.c:40)
>   Read of size 1 at addr ffff888003aa6864 by task poc/38
> 
>   Call Trace:
>    <TASK>
>    subflow_get_info (net/mptcp/diag.c:40)
>    tcp_diag_get_aux (net/ipv4/tcp_diag.c:103 net/ipv4/tcp_diag.c:138)
>    inet_sk_diag_fill (net/ipv4/inet_diag.c:333)
>    sk_diag_fill (net/ipv4/tcp_diag.c:284)
>    tcp_diag_dump (net/ipv4/tcp_diag.c:538)
>    __inet_diag_dump (net/ipv4/inet_diag.c:823)
>    netlink_dump (net/netlink/af_netlink.c:2366)
>    __netlink_dump_start (net/netlink/af_netlink.c:2481)
>    inet_diag_handler_cmd (net/ipv4/inet_diag.c:983)
>    netlink_rcv_skb (net/netlink/af_netlink.c:2591)
>    netlink_unicast (net/netlink/af_netlink.c:1342)
>    netlink_sendmsg (net/netlink/af_netlink.c:1927)
>    __sys_sendto (net/socket.c:816)
> 
>   Allocated by task 46:
>    subflow_create_ctx (net/mptcp/subflow.c:1938)
>    subflow_ulp_init (net/mptcp/subflow.c:2077)
>    tcp_set_ulp (net/ipv4/tcp_ulp.c:150)
>    mptcp_subflow_create_socket (net/mptcp/subflow.c:1899)
> 
>   Freed by task 12:
>    kvfree_rcu_cb (mm/slub.c:6897)
>    rcu_core (kernel/rcu/tree.c:2919)
>    handle_softirqs (kernel/softirq.c:669)
> 
>   Last potentially related work creation:
>    call_rcu (kernel/rcu/tree.c:3395)
>    mptcp_subflow_free_ctx (net/mptcp/protocol.h:819)
>    tcp_cleanup_ulp (net/ipv4/tcp_ulp.c:124)
>    tcp_v4_destroy_sock (net/ipv4/tcp_ipv4.c:2491)
>    inet_csk_destroy_sock (net/ipv4/inet_connection_sock.c:1305)
>    __tcp_close (net/ipv4/tcp.c:3319)
>    __mptcp_close_ssk (net/mptcp/protocol.c:2764)
> 
> Fixes: b8adb69a7d29 ("mptcp: fix lockless access in subflow ULP diag")
> Assisted-by: Claude:claude-sonnet-5-5
> Signed-off-by: Mihalis Haatainen <mihalis.haatainen@bountyy.fi>

You sent the same patch 3 times in a few mins, every time with a different
formal error. Please read carefully the process documentation, experiment
locally till you are sure to get it right, and wait at least 48h more
before re-submitting.

/P
