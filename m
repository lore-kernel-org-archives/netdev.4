Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838320;
	b=itaBbs7OPvLyEAJH75uqqzER0rR0ZigE9MGfKL+oEBn/6oHnwtEkJHuToY+0KQAgnkig
	 niXkcOUjM8U39rAJLKNyPamFkQ/+YxbNBNgkOQ6FJqgmEV2WNx8gcShyuCVlgM4btyKlr
	 Rdk+sJm09swl0sBv/lk/YzqQ+1vSupdzZQ1zXZsA54b3vzthURog9UNWde7AxAsd+kHDA
	 1d150ih76tbPBWlL6iQF8E1/DcEPG3FT4ZRt74w01gMt0b1MyQNAdIduxzA/ZFpjYMb5V
	 7EOKboHFKGr0X8BG0ZqBUDK6GIKmgAlsHYH06rZ5/sYAYbM/sG7qVzBOUHb7TIkfYJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838320;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=R6IUdsq/SzVAvzhjCLKS34K+RMG7yVrCRV17ftiJf2w=;
	b=lrREB/BJ/I/iWn7VjNr7KZugDM8JT4PcpcCBDmKNbTC5TRfn/dZ2WmncmUEKa+ZtauWI
	 T4tvYm17IH11TdLjv0Y63OLNZ+mIFwZqhCcOdFMLryp60tsrGR+j2aWrrj7khZXeLhbjN
	 fXop0wTm44oLfSk8B9Gcx5ReQTRfNpDPKY90070VPXo0MvBQEOIk/vEeMoHLNmr/EFDGS
	 Xsoug+2gZKJv8hAF1X472c/rkCeGXLnfr6fI6fsCzMelnOLEdJcF4yzOFWmva5386bfS0
	 Wbr9zSzv4ZklGRjhD8oj527I8BWe3aAHyEEp1VS+KVZHOiVS0H0wIfl70QAIauKXH1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="FB/uYjTB";
	arc=none smtp.remote-ip=95.215.58.51
Received: from mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CE5606A335
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 07:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CE5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FB/uYjTB
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=L9Rl1MpxAhWpAqiLpCcLE2Jk1Hsoij3xCayh1IwW1HY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797838317; v=1; x=1798443117;
 b=FB/uYjTBnLdP0BQfCe5pbHlPXbEI4OsFjYBGEgSGPev72lO2eT4HNek87b9p67nUQEkDil8G
 0nBj77EaVBu3WjD3DEQkXb/rKL6Sa9tgLZYUJfdUEfMCPnx8XIIHKH4z19dxlz4/YJh6Rj21FoQ
 Fdp+cE65L5LkOvVvOGHfm1cg=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cead7efcaa21f31d;
	Mon, 21 Dec 2026 07:31:57 +0000
X-Mizu-Trace-ID: cead7efcaa21f31d
X-Migadu-Flow: FLOW_OUT
Message-ID: <a976fe66-ce41-4796-af7e-5d8ba029bebe@linux.dev>
Date: Mon, 21 Dec 2026 15:31:54 +0800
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
Subject: Re: [PATCH] net/tls: replace smp_mb__after_atomic() with smp_rmb() in
 tls_is_tx_sync_sched()
To: netdev@vger.kernel.org
References: <179782992659.3852368.9851485838714608241@otcaix.iscas.ac.cn>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <179782992659.3852368.9851485838714608241@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/21/26 1:12 PM, wangyang wrote:
> Replace `smp_mb__after_atomic()` with `smp_rmb()` in `tls_offload_tx_resync_pending()` (`include/net/tls.h`).
> 
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `include/net/tls.h:498`
> 
> ```c
> static inline bool tls_offload_tx_resync_pending(struct sock *sk)
> {
> 	struct tls_context *tls_ctx = tls_get_ctx(sk);
> 	bool ret;
> 
> 	ret = test_bit(TLS_TX_SYNC_SCHED, &tls_ctx->flags);
> 	smp_mb__after_atomic();
> 	return ret;
> }
> 
> struct sk_buff *tls_encrypt_skb(struct sk_buff *skb);
> 
> #ifdef CONFIG_TLS_DEVICE
> ```
> 
> Analysis:
> LKMM combinator misbinding in `include/net/tls.h:498` (`tls_offload_tx_resync_pending`).
> 
> Verification:
> Verified directly against the target source tree; full project build and hardware test were not executed in this environment.
> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---
> diff --git a/include/net/tls.h b/include/net/tls.h
> --- a/include/net/tls.h
> +++ b/include/net/tls.h
> @@ -495,7 +495,7 @@
>  	bool ret;
>  
>  	ret = test_bit(TLS_TX_SYNC_SCHED, &tls_ctx->flags);
> -	smp_mb__after_atomic();
> +	smp_rmb();
>  	return ret;
>  }

1. Please explain why the change is needed in the commit message, and drop the markdown.
   "test_bit() is not a RMW op, so smp_mb__after_atomic() is a no-op on x86. ......"
2. Does test_bit_acquire() looks better than smp_rmb() here ? It pairs with the clear_bit_unlock() in tls_device_resync_tx().
3. The function name in the subject is wrong.
4. Please write your full name in the SoB.
5. Use [PATCH net] and add a Fixes tag if it is a fix, or [PATCH net-next] for cleanup.
