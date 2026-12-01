Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093659;
	b=ZcjaEkBAncySUnXwlMCMkTtiZH9+ABZRrvjlAZZNv0QNbZWEkrDMZext6SA1BqHbibXn
	 UOzEN69IFmixlv+6xRfFAsSZh0XRQz4t/veE4TLlqNuBe+SIcRlDmc17qdHk1m4sxgRfE
	 crARsGxZdGeLfXS9zTIxz/ScYZO9hijA6CCIAUQT1WtEqEGN7qYZUnQUmqMcZHOuwkFUC
	 KHqA5bT/qgdh0z5cbRGYAJRS43/1Ky8Hy+F0LdPSR2iF4kVqH/4Ck8YCIi785pjalMCvV
	 uZP+0qgvmNMyRixKa+QHkpxweTEMwp2BqVHL3koF+AS4GB94itoWXPQWbh29z9IepVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XwkJzQrNBsB97OuYp4CajwQJej1UXwyZBQoW5J/cEFI=;
	b=RtT7eu11+GvvclSGqG2pB9eKOd6ksYESqn4PjoMBgrK1lFM+08L8vwrk18RTa94YlpE+
	 COFydfHrH50BIRfjMlqDU+hnQlA3/82bnWcH7c8kAIV149dgagrTX3BrmFMrFOqW1M7kt
	 /LHq64TxwwrZxvGFZanYGkchHjNyXCIkpOiymxKCbxatYQu+Ctb8XupZIPCLDMkxwWFsA
	 IPYJ4klGySULPPVOWUl+0VMHIhDcNrbNKTAe6LOqDnUc4xtxbaHd9LEGAJZtKckRIzQp0
	 bbngwifFl9q3jB76UIlMT+MGSaUq21GnfRmNmTBuiRZUBuJ1HgMHGQv0K+PxgcWAHdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KpDiTbWR;
	arc=none smtp.remote-ip=209.85.160.200
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EE6606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 02:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50EE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KpDiTbWR
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55db3f05536so93591581cf.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796093658; x=1796698458; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XwkJzQrNBsB97OuYp4CajwQJej1UXwyZBQoW5J/cEFI=;
        b=KpDiTbWR/PIzN/iogn/Sv/lSy8LCNjQrtK0/O52LR3QA1mCsR1IONehEuqciQoa7LN
         WGdyFsJQZALI79TDyJz3PZFObL08UYeogg55DpqWGypoNYR1TQvuTu0H9g91kroJWLTI
         Fl6E33X5duaT1U1T3wccDZ/bgxQj4MZ9ZEPmYozdy7LuufKNJzt352lil9K1v2cjf9Rw
         nhh4eb+NmWiN+FcXr85kd2aXxcoCwItssIbqi83mL5Q5267vDm79h09EsTJdMaD41264
         TzD4T8Z/pAEsZ4pxOH9zYQEIewWpgEsxWESRA2vKgGdqBoR333g8PKloL9QSrBNUQDAv
         +mag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093658; x=1796698458;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XwkJzQrNBsB97OuYp4CajwQJej1UXwyZBQoW5J/cEFI=;
        b=XQPTj1lAy5YKA/C91ePDIO1ySiLwp/I7lpiVReSRae91/dc13pk9U5rlyCbHXhFvvw
         GS1qUKlxHSdZJkRMHUfST+7VDM+55ERsokQM0SscPmCQjNFrjMRwEkWJ1oVR4TPdVqMm
         7K3jJUl991qICn44LQarAZRDoY+ATUxwzWwUOTs0Xfg3jlCQM15gWtzpiZOYIbTo5UTi
         aySYWRL25m9z2w9dTD27ymCk8Dda2JWUK1PzE1PchqN2zwDYx33MmjBWSkaICTfHpmcy
         WDamU4aJydqDUBxwWdmzTaAH7L+pKRbzicH6zY7S2pBvuVyJAfUObUl5p3z+IEgNrJzo
         XyQQ==
X-Forwarded-Encrypted: i=1; AL+hErGBvzs1zBuA1j8EBT+ZjNaBw+FM1+Byb5is2cv25VqPa8b2v+hN83MDbOVdf6qbudPBCle8y30=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vUDs18+14RRoU+ltqdWqqc8RmvFfH6YzVpiV6u8Is6We+/ltV
	WLSTtz94mct48njP2WjTWff2TJ5fx9yEuSHquZzIoG/cwQiAbJ6UHQKJ2h9n7CjyDllSElpCjoY
	gGvZEP7OPog==
X-Received: from qvhh8.prod.google.com ([2002:a05:6214:da8:b0:920:f726:dc37])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1212:b0:535:a5fc:3b53
 with SMTP id d75a77b69052e-55d76b25bdcmr691071041cf.63.1796093657865; Mon, 30
 Nov 2026 18:54:17 -0800 (PST)
Date: Mon, 30 Nov 2026 21:54:17 -0500
In-Reply-To: <179550535135.21127.16258389542236461283@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179550535135.21127.16258389542236461283@gmail.com>
Message-ID: <willemb.db8d33da2b70@google.com>
Subject: Re: [PATCH net v2] net/smc: serialize clcsock release against CDC
 receive path
From: willemb@google.com
To: Qican Ma <goonsomeway@gmail.com>, alibuda@linux.alibaba.com, 
	dust.li@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com, guwen@linux.alibaba.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Qican Ma wrote:
> In smc_cdc_msg_recv_action(), receiving a close or senddone flag writes
> RCV_SHUTDOWN to smc->clcsock->sk->sk_shutdown while holding only
> bh_lock_sock(&smc->sk). Meanwhile __smc_release() drops the socket lock
> and calls smc_clcsock_release() (which clears smc->clcsock and calls
> sock_release() under clcsock_release_lock) before calling
> smc_conn_free(&smc->conn). Even on paths that call smc_conn_free() first,
> an in-flight SMC-R softirq that already looked up the connection in
> smc_cdc_rx_handler() can still enter smc_cdc_msg_recv() concurrently with
> smc_clcsock_release() and dereference or write through a freed clcsock.

> Free the SMC connection before releasing clcsock in __smc_release(),
> matching smc_close_active_abort() and smc_close_passive_work(). Because
> smc_conn_free() sets conn->freed = 1 while lock_sock(sk) is held and
> release_sock(sk) synchronizes on sk->sk_lock.slock before
> smc_clcsock_release() runs, checking !smc->conn.freed under
> bh_lock_sock(&smc->sk) in smc_cdc_msg_recv() guarantees that no CDC
> handler accesses smc->clcsock once smc_clcsock_release() can start.

> Found with an LLM-assisted code review tool and verified by inspection on
> v7.4-rc4 (b6a9fa34ce4). Build-tested only; not runtime-tested due to lack
> of an SMC-R/SMC-D setup.

> Fixes: b38d732477e4 ("smc: socket closing and linkgroup cleanup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Qican Ma <goonsomeway@gmail.com>
> ---
> v2: resend via direct SMTP to fix line-wrapping corruption in v1;
>      verified clean git am on net/main both standalone and on top of
>      Bryam Vargas's v9 CDC cursor bounds series.

>   net/smc/af_smc.c  | 4 ++--
>   net/smc/smc_cdc.c | 3 ++-
>   2 files changed, 4 insertions(+), 3 deletions(-)

> diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
> index bfc0c7e71a1..1d8a602729c 100644
> --- a/net/smc/af_smc.c
> +++ b/net/smc/af_smc.c
> @@ -313,13 +313,13 @@ static int __smc_release(struct smc_sock *smc)
>   	sk->sk_prot->unhash(sk);

>   	if (sk->sk_state == SMC_CLOSED) {
> +		if (!smc->use_fallback)
> +			smc_conn_free(&smc->conn);
>   		if (smc->clcsock) {
>   			release_sock(sk);
>   			smc_clcsock_release(smc);
>   			lock_sock(sk);
>   		}
> -		if (!smc->use_fallback)
> -			smc_conn_free(&smc->conn);
>   	}

>   	return rc;
> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df32..499a2473b79 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc,  
> struct smc_cdc_msg *cdc)
>   {
>   	sock_hold(&smc->sk);
>   	bh_lock_sock(&smc->sk);
> -	smc_cdc_msg_recv_action(smc, cdc);
> +	if (!smc->conn.freed)
> +		smc_cdc_msg_recv_action(smc, cdc);
>   	bh_unlock_sock(&smc->sk);
>   	sock_put(&smc->sk); /* no free sk in softirq-context */

     smc_conn_free() sets conn->freed = 1 (net/smc/smc_core.c:1287) under
     lock_sock(sk) without holding sk->sk_lock.slock, whereas
     smc_cdc_msg_recv() now reads smc->conn.freed concurrently under
     bh_lock_sock(&smc->sk). Even though release_sock(sk) synchronizes on
     sk->sk_lock.slock before smc_clcsock_release() starts, the concurrent
     write and read are not mutually excluded and will trigger a KCSAN data
     race. Use READ_ONCE(smc->conn.freed) here paired with
     WRITE_ONCE(conn->freed, 1) in smc_conn_free() (and WRITE_ONCE() in
     smc_conn_create()).

>   }
> --
> 2.50.1 (Apple Git-155)



