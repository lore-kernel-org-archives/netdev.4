Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896304;
	b=JGK66IlKgqnd3Pck7a0NVcCI96CyumAxox4rkhd7zMn9SpfnMdbMoEZe9UbSSyZvrvST
	 blBoaA7/4qc9ZMRX1p2rrkgIBuYFViqgd2ycmd9FQV22zFodTg3zo5OIfKTo+7FKBwVYi
	 ZRrcvao2LL4FYD+3flP5njVlZg+zaddcTasVAZGFdf1lbQ82TN72k3g+IJzGBtBjZpQEm
	 YcCEv85OGmGH30drajhx0HzkE1XnIJyAgNXf2fXWYINvk/7zlyYKN0vvq8jvMKbRYViLe
	 xbCjUOeLUQzIsvbSWsAsV26EazxSIJaWxBpTuNxo/gziDOlEbRtxT49qwCQkxKZKWOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896304;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qS7wrD+P77LX/jP3kCJGS9iXBmvaMpvsc+10onxObsk=;
	b=JhnEo4+0lJYBVXylBSmFdsGxRUxqkMBq+PVeZRrWqC9nFPDGmvv12fN8afMmDJca/VV/
	 tFw8IjkwctvSovKgbpF3V7j00pdor1kAF3JEqn9ejpnoI2W5RrLfIpCG4qsQLfWNlFWz/
	 NvVnAFKt4sJvyfozF8oQQo52zb6VKMStwxYxmFT1lZ4ZxpYua06UEiAwXz72OxFxG6Uwn
	 xHbnUwE3d+hHTXsyX9b+DZD5Jd6S1D8TpWVriyagj3WN9pE3Xlh9kQe+JvzTnhFKR9SnD
	 XSkojnEkmBXyCfXC5/zUC6KdXz5n2B8FU/yNv32PxIog58149V+MS0atJenZu/vAeuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o8JbWh5v;
	arc=none smtp.remote-ip=95.215.58.211
Received: from mta1.migadu.com (out-211.mta1.migadu.com [95.215.58.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B19606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o8JbWh5v
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IyS6L+OecfHX3vu/sPHNbTv0j4CdgYkhgi/MHFPj98M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796896301; v=1; x=1797501101;
 b=o8JbWh5v/g7agS0bQBFDPH20GY4udjnYbok3wjbW419oOHFClVMd1evj7LztxEU+ICOX60hl
 WYsXNJQjzGhopxp3bB4VtjZuJVJTOdgcs5cHuEzteWdI/ak1jZfy+CeRujCs6+ISE1ReE9M95H6
 mOA5hUGkp40+fnBuzizJ6tXs=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id eb83295528659b8c;
	Thu, 10 Dec 2026 09:51:41 +0000
X-Mizu-Trace-ID: eb83295528659b8c
X-Migadu-Flow: FLOW_OUT
Message-ID: <e4f95848-0d39-4a0c-94e3-f1a418b807c2@linux.dev>
Date: Thu, 10 Dec 2026 17:51:32 +0800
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
Subject: Re: [PATCH net v2 2/2] net/tls: don't use the TX software fallback
 for RX-only sockets
To: Anant Garg <anantxgarg@gmail.com>, netdev@vger.kernel.org
Cc: john.fastabend@gmail.com, kuba@kernel.org, sd@queasysnail.net,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
References: <20261208173113.144471-1-anantxgarg@gmail.com>
 <20261208173113.144471-3-anantxgarg@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261208173113.144471-3-anantxgarg@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/9/26 1:31 AM, Anant Garg wrote:
> tls_device_down() installs tls_validate_xmit_skb_sw on every socket
> attached to the device. A socket can offload RX while using plain
> TCP or software kTLS for TX. Neither has the TX device context that
> tls_sw_fallback() needs to process an outgoing packet with payload.
> 
> Install the fallback validator only if ctx->tx_conf is TLS_HW. This
> relies on the preceding change publishing TLS_HW before releasing
> device_offload_lock. Without that ordering, device shutdown could
> skip the fallback for a socket whose TX offload just succeeded.
> 
> This issue was found during an LLM-assisted code audit and checked
> by manual code inspection.

netdevsim has already supported TLS. Let your LLM use it.> 
> Built net/tls/ with W=1 and CONFIG_TLS_DEVICE both enabled and
> disabled. All 965 software TLS selftests passed under QEMU/KVM with
> both patches applied. No TLS offload NIC was available to exercise
> NETDEV_DOWN on hardware.
> 
> Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anant Garg <anantxgarg@gmail.com>
> ---
>  net/tls/tls_device.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
> index f1457df2feb..fa59a3ad3da 100644
> --- a/net/tls/tls_device.c
> +++ b/net/tls/tls_device.c
> @@ -1357,7 +1357,9 @@ static int tls_device_down(struct net_device *netdev)
>  		/* Stop offloaded TX and switch to the fallback.
>  		 * tls_is_skb_tx_device_offloaded will return false.
>  		 */
> -		WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
> +		if (ctx->tx_conf == TLS_HW)
> +			WRITE_ONCE(ctx->sk->sk_validate_xmit_skb,
> +				   tls_validate_xmit_skb_sw);
>  
>  		/* Stop the RX and TX resync.
>  		 * tls_dev_resync must not be called after tls_dev_del.



The write has to move into the first loop so it runs under tls_device_lock:
that is the only window where ctx->sk is still guaranteed alive, since sk_destruct drops
the ctx ref and can free the socket under the same lock.


diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index a90ecfce597d2..ad79ea7c9d4f8 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1345,16 +1345,16 @@ static int tls_device_down(struct net_device *netdev)
                    !refcount_inc_not_zero(&ctx->refcount))
                        continue;

-               list_move(&ctx->list, &list);
-       }
-       spin_unlock_irqrestore(&tls_device_lock, flags);
-
-       list_for_each_entry(ctx, &list, list) {
                /* Stop offloaded TX and switch to the fallback.
                 * tls_is_skb_tx_device_offloaded will return false.
                 */
                WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);

+               list_move(&ctx->list, &list);
+       }
+       spin_unlock_irqrestore(&tls_device_lock, flags);
+
+       list_for_each_entry(ctx, &list, list) {
                /* Stop the RX and TX resync.
                 * tls_dev_resync must not be called after tls_dev_del.
                 */

