Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113263;
	b=0NCg57MIX/+vU95gcGckGqAujKgd8R4oXorpkCDfT/SJDHCmOeuPQi6dDGp4bMvCF86c
	 h6aKNOwFcPIXANlIWlaTTGwE2e58vN/btmE1nnVvuaiJ1ONyVXKOJDOFaLGTuGt4jbZ7e
	 dknz4oNYbA7bPZ2gtSJKv6/uEalKkv5ajjHwvwDoc6PsIisbRSAY2WFHcFAYitWdZ0gdH
	 Cm3lunDIRZ2XStY0mi79zjmJtPFHTaIknkZ+O4swpJ2ojAB3PBzjhbyk27Kx869VxrBF3
	 EsyMzdIf6RnJzBO10yxzvycysTdxq88SzhYg2UHhrcq6/lGRM/mfYd0T3N5lhXNmAtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113263;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1rF5i7MX2zJZsVlGsFKQRq/BdvhdYJAcuhGic1kbOWQ=;
	b=zoCXOE+FBgIph3uFUTyDv/IxT6m/pR85ABFg+HJCNKNrCmvnVnzvoBEQMsp9oIxrSdjK
	 0PogrOeX5tx9ItcBxL9JHWaaiWPQ58HAkQnXYZyxXU5+ZU7qMTKhbsN9ND5hot5Qo5DXF
	 gmhq4GXrLSDh5bY16O2Le4eMfVM5+yysEEOn0XjKE2tLZAHktC7BXBlDHSek/yJ0dbimP
	 vYlLDk9opOYtI8tqwsN6dUZzbXyR2fEEfmY18MInG/i50Ms6ii8FI9rF57yfT0dCgtF/z
	 gmv5cvVSOxbI0WqTrD5irx3/E04MGSRzaSZcgyC2g6eWqMnTvZ1aO/Wo64+BeKiAy6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CpAraBt1;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HrNlQCqI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC05606A335
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC05606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CpAraBt1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HrNlQCqI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796113261;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1rF5i7MX2zJZsVlGsFKQRq/BdvhdYJAcuhGic1kbOWQ=;
	b=CpAraBt1uHzBz4Wn2rgDZBMAgNWv9kp/DLOrZi8mYS4tTYYs7duiTxMo37jcWLp62nHTIb
	K/idkYFaew7E8ZItkxXP7TygCvueM4uZObi7aQSxFCZL49tAt9S7cCl9sIgAgmlVUHOY+4
	5ieViFJqps+B90cYJgs3+gZBUU/smy8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-68-84wpjYG0PsuN58SFnMAkuA-1; Tue, 1 Dec 2026 08:21:00 +0000
X-MC-Unique: 84wpjYG0PsuN58SFnMAkuA-1
X-Mimecast-MFC-AGG-ID: 84wpjYG0PsuN58SFnMAkuA_1796113259
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-492b5408dedso2652618f8f.3
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796113259; x=1796718059; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1rF5i7MX2zJZsVlGsFKQRq/BdvhdYJAcuhGic1kbOWQ=;
        b=HrNlQCqIlUGw//0dA8EVwpp/jbqVNdvegvSMQuJ0m52s8ZtmOCKLzTCkgS3CN7SSwf
         u9Ewh5AeGMY4+vKpFwqmHVqyd1N5efkNc6M5QxbCi55IXcqPwdsPzjCVOyk1h1XoqkTX
         LSOLF44BjlNuLxItnsbVGoTaIN73akLm6pI8QDOo71rSgMLUpFqo7XW8SOU/14+vADqX
         WS3HiP38jJs9bnyF1/0l6NdvdG5sfVAl/FXsqfcInMPtvDyx32A9ASz5XOdhoFDd74cu
         fMNpjNKLde3e/h8WoWlMv3iGbs/uYFUGQz92xAMZrspOw1W1xjrTDIBs123qI5HTUwBU
         Zlog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113259; x=1796718059;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rF5i7MX2zJZsVlGsFKQRq/BdvhdYJAcuhGic1kbOWQ=;
        b=HuuOdWoq/0g39AlE0qFu8rAx9NdTPvOOWK2RqGKHXdCiB/KiKwX/cZd9Br9DXrZAB4
         UEDTZ9mOxUVFb6Gw/k06yPFF2j6VcMsvWzG7w785qss5rrANGe4uJHRUvJKd+8328xcU
         Cy403LE4Uy4krxBbEFdxWX8Lhnf2oR0h/HgQQRZktW6H+eAkIwzTrwx02KJKsoNk32n1
         dEEWQa6osR2dkeFPh4OhdagRH9wcTohFErUlkubw+DEqE5AuwuYd2BYBsUwd+YA66Vdp
         WlzOwxxOo9meQ3NcUWGDI+kEgDtnUsCoMI+brFTiBUvgmNn9BiENW869cc3mfM+GxhUg
         i0dw==
X-Forwarded-Encrypted: i=1; AL+hErEDE0ZbWhZFITYyDh/adKHHzCuvtc4LM4Q8fWpSK33U66RDpjBTV+pTejU8EjInWJqmwG4npeE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AMgCG1Vh+XNusiAadsPN8xkSXjQ9KLKnBO+c9Cr7IuOXOPSux
	hkquEE9Sj2NDN+56bPDaq7nQBOULC40t5qKr12nlZIdUX+6NFy593skbeoSwX6v+cTAz7vPJLCV
	32bqqt8/c/QxX/an48g8gfQPWbDt61cLHSFeMIovu2FD+Iar1TYcnXIEBtQ==
X-Gm-Gg: AZFdTZfRd8AQ2cHbxIFT2YkyjsTCsvacCAEeQ5z10sJZXrzg+tRYYS0QDZq9adPcijH
	gN1S3bF6Ri9Qv6yEcev1AsJPQdKhbC53Q20CjCqad5rhQibN0JbiPxZ0QInqd+Y4gODjjlJ6iwS
	lJlklM3xw8I2F2+5UBqBZoWLBPX+nAMTftn2wqS4zkLaLfQdN7oRv6W+bxtgg+AcFdA+xTclbzj
	fIHA5R8ntgcvk26EyxbXd/rERk0fORCGZh3W1vZpp7K+XD0ydmqcA5vHOC3FjxuTISfM0R6mO1I
	wnrjFFBWxPvYFVh6xqOPaiXQ19Y0E6njVygorXp2yzMKgLghMJS0vzhovAS10NwUAcgN6aVWjT1
	4Hp71QMqaklvOSpPOJLHLz3MDVXLp1MMx2HsvgibA6FpLzOmMNjr3AvmJRA/NQKmKqQU+cSYrFR
	L91x7BiW4Jhkqt+w==
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr778950135e9.24.1796113259170;
        Tue, 01 Dec 2026 00:20:59 -0800 (PST)
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr778949575e9.24.1796113258707;
        Tue, 01 Dec 2026 00:20:58 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm810153615e9.9.2026.12.01.00.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:20:57 -0800 (PST)
Date: Tue, 1 Dec 2026 09:20:54 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	George Zhang <georgezhang@vmware.com>, Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>, 
	Willem de Bruijn <willemb@google.com>, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Kyle Zeng <kylebot@openai.com>, Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net v3] vsock: only undo SS_CONNECTING when connect()
 fails
Message-ID: <aw6DWvasV41sBXC_@sgarzare-redhat>
References: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>

On Mon, Nov 30, 2026 at 04:52:53PM -0800, Bobby Eshleman wrote:
> vsock_connect() sleeps with the socket unlocked. Meanwhile the transport
> can complete the handshake, setting sock->state to SS_CONNECTED, and then
> reset the connection, e.g. in vhost_vsock_reset_orphans(),
> virtio_vsock_reset_sock() or vmci_transport_handle_detach(). When
> connect() gets the lock back, it finds sk_err set and moves the socket
> back to SS_UNCONNECTED. Userspace can then connect() the socket again,
> and a connect() to a CID on another transport makes
> vsock_assign_transport() release the transport the socket was connected
> on.
> 
> Only move the socket back to SS_UNCONNECTED if it is still
> SS_CONNECTING. A socket that got connected stays SS_CONNECTED, and
> another connect() fails with -EISCONN.
> 
> Likewise, only move sk_state to TCP_CLOSE if it is still TCP_SYN_SENT.
> Otherwise a second thread blocked in connect() on the same socket can
> time out after the first one failed and called listen(), and overwrite
> TCP_LISTEN.
> 
> Fixes: d021c344051a ("VSOCK: Introduce VM Sockets")
> Reported-by: Kyle Zeng <kylebot@openai.com>
> Link: https://lore.kernel.org/netdev/20260909-vsock-connect-reset-closing-v1-1-50298b9ccfbf@rbox.co/
> Suggested-by: Michal Luczaj <mhal@rbox.co>
> Reviewed-by: Michal Luczaj <mhal@rbox.co>
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---
> Changes in v3:
> - Explain why vsock_connect_close() undoes only the state that connect()
>   set (Stefano)
> - Pick up Michal's RoB
> - Link to v2: https://lore.kernel.org/r/20261117-vsock-connect-close-v2-1-db5388323770@meta.com
> 
> Changes in v2:
> - Only reset sk_state if it is still TCP_SYN_SENT, so a concurrent
>   connect() caller that times out late doesn't overwrite TCP_LISTEN
>   (Sashiko).
> - Drop Michal's Reviewed-by since the code changed.
> - Link to v1: https://lore.kernel.org/r/20261116-vsock-connect-close-v1-1-43fb125973dd@meta.com
> ---
>  net/vmw_vsock/af_vsock.c | 24 ++++++++++++++++++------
>  1 file changed, 18 insertions(+), 6 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

