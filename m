Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730386;
	b=spWd3GWoaZPkDT2OuDHfOoynjycZUPIdnzWtjep/SWTAqpyLvgv2RNdaQQHgGdLBVwnV
	 nj4cqsMyBbgYfY2TFHoRqeG0Wn9NnjZVP/vcOJH9cmMRCQrdZgM/E7BaFJuCQnKATY4gl
	 t53vhaVW6CWdiz/wu1z7TvcwYEexg7TiTB4SHQf/7RXORUFETeGA9NDl39UTogLbPPgar
	 giiaM+VwLuVFA7Ycoep+uVuvpzTAOZZ3uWvOYz+V1CO5RS6s+8pN/wZODydPqFV9pfabW
	 gSH5vhTYbBh08BDc+ajnh5yZRzPqUC8K4DlVU1CQlq3Iuixj2VjlsjRJR3ua5TmbOIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yefzVQs9ZplmZeDko6wIAjof1MIONkCrnSk8I5MYmUc=;
	b=x32avNAXF+JCEw7cWmA0HB+nFPJAbH4zmOAwERouGGZdlLHfeYmuRSLzKHTNeYxlTh6y
	 vvHiJSAFOHuNtQpwNudErDnfe1OUkleUaBqOwpGQwzqsl6APCpC9vYFh5E0qmfOzONF7b
	 PXn6GXLKhA5SP1kscsF+Ezq2L3PlKNB4I2GR/Cqt9dfLrgXj8hU+U+o2vSg+IDZOp6Gko
	 BexACBu+nA9aTmtrRYnvxfoh9PSqDOg1BNdpBSJ4eLwfAeUrWrR3IyhPvUGp66bwL5nYh
	 0ig7KQ6Pu43IEKFngilxOeAn/jGTBjXFH/P2ckFel/WYRLEcpq264aeo5+pCUywT/pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z45FSCFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A054D606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 11:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z45FSCFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67BC61F0092B;
	Tue,  8 Dec 2026 11:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730386;
	bh=yefzVQs9ZplmZeDko6wIAjof1MIONkCrnSk8I5MYmUc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z45FSCFcoYCvPKThR55weHIs7W+X8+S9nRuUOPXj3Dlm+ulzGR1PqaARaDlg+XX+l
	 bdVqnH3Ien0aVBkbU0JKqNkLyzW7NohXOx5jUuJH1NcjV3LzzqIFxD/pfM/xmrp1X0
	 mv8IHLk7oNPuyYYhjt6COJwULNM70oMqeUylhdC5crZIK/d88GJEo2RMrRyBJXiFBF
	 mmn/Q6/8qUXwWAdyHJyrH9ItImGQ2EdyoLYN46golAXyZjT5sXaHYVDR66VdizRZ1+
	 DbWzjpLAGhRPI804uvpUkvOfn0so80HnO1X//PjGWy3lUiel64Lls546aZrKy8EC8x
	 VOHA7HeHUiZ4Q==
From: Simon Horman <horms@kernel.org>
To: anantxgarg@gmail.com
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Subject: Re: [PATCH net] net/tls: publish offload state inside device_offload_lock
Date: Tue,  8 Dec 2026 11:45:59 +0000
Message-ID: <20261208114559.521705-1-horms@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128084137.94590-1-anantxgarg@gmail.com>
References: <20261128084137.94590-1-anantxgarg@gmail.com>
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

This is an AI-generated review of your patch. The human sending this
email says "This seems like a legitimate point, please split the
patch in two."
Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261128084137.94590-1-anantxgarg@gmail.com?part=1
---
net/tls: publish offload state inside device_offload_lock

In tls_set_device_offload() and tls_set_device_offload_rx(), this patch now
sets ctx->tx_conf / ctx->rx_conf to TLS_HW and installs
sk->sk_validate_xmit_skb while device_offload_lock is still held. This
closes a race with tls_device_down(). The patch also changes
tls_device_down() so it only switches sk_validate_xmit_skb to the software
fallback when tx_conf is TLS_HW.

> diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
> index fa7170cd4fd10..fa59a3ad3da25 100644
> --- a/net/tls/tls_device.c
> +++ b/net/tls/tls_device.c

[ ... ]

> @@ -1355,7 +1357,9 @@ static int tls_device_down(struct net_device *netdev)
>  		/* Stop offloaded TX and switch to the fallback.
>  		 * tls_is_skb_tx_device_offloaded will return false.
>  		 */
> -		WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
> +		if (ctx->tx_conf == TLS_HW)
> +			WRITE_ONCE(ctx->sk->sk_validate_xmit_skb,
> +				   tls_validate_xmit_skb_sw);

[Severity: Low]

This isn't a bug, but should this hunk be sent as its own patch?

It fixes a different problem from the device_offload_lock race described
in the subject, and that problem needs no race to trigger.

Before this patch, every ctx on the downed netdev got
tls_validate_xmit_skb_sw, including sockets with only RX offloaded. On
those sockets priv_ctx_tx is either NULL (TLS_BASE) or a struct
tls_sw_context_tx (TLS_SW).

The next transmitted skb with payload then goes through:

validate_xmit_skb()
  sk_validate_xmit_skb()
    tls_validate_xmit_skb_sw()
      tls_sw_fallback()
        fill_sg_in()

net/tls/tls_device_fallback.c:tls_sw_fallback() {
    struct tls_offload_context_tx *ctx = tls_offload_ctx_tx(tls_ctx);
    ...
    if (fill_sg_in(sg_in, skb, ctx, &rcd_sn, &sync_size, &resync_sgs)) {
    ...
}

fill_sg_in() then calls spin_lock_irqsave(&ctx->lock, flags) and
tls_get_record(ctx, ...). With a NULL priv_ctx_tx that is a NULL
dereference. With a tls_sw_context_tx it is type confusion.

It looks like one NETDEV_DOWN on an RX-offloaded device is enough,
followed by any later transmit on the socket. That could be a TCP
retransmit after the device comes back up, a route change, or traffic
moving to another bond slave.

The commit message covers this in a single sentence:

  "Additionally, tls_device_down() unconditionally writes
  tls_validate_xmit_skb_sw to ctx->sk->sk_validate_xmit_skb even when only
  RX is offloaded (tx_conf != TLS_HW), causing subsequent outbound packets
  to enter tls_sw_fallback() with priv_ctx_tx being NULL or
  tls_sw_context_tx."

It doesn't say that the result is a kernel crash, and the subject line
doesn't mention this fix.

Would it be clearer as a separate patch with its own Fixes: c55dcdd435aa
tag and a description of the crash? Stable could then take it without the
lock-ordering change, which may not apply as cleanly to older trees.

>  
>  		/* Stop the RX and TX resync.
>  		 * tls_dev_resync must not be called after tls_dev_del.

[ ... ]
-- 
pw-bot: changes-requested
