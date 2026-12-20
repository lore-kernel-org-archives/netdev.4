Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759466;
	b=w8sujmoG93ipVfkEaenFzWlj8DbgqAI34EwG2U0vNxEnYZjtyelfqYC+1F/aYHzrkB8O
	 NWWeG+4vPIpWdg2QPcW59TvRpcOtnFFLC4Jg94f144NJo8yAKEf9anif+Wf1FPFTdIHvL
	 YWuQGy9+/KT2uzBCUP58e5lsJL0mERGVexEdNvudUNzATsBP9Ijc2MGCCJoYbZ/+X4365
	 hq2aDT1xmUgGlD9M6O3PWBoLFOCQzo09uv+/Vdx0pZf6ouvTIYk5/SI1WVTVQ+1NEMXGJ
	 fgdfqkKfhooVFFBVds1N3dEk5/Lzb4soOWOTPr2XrlFwHwQIUz41hCGRmiGEd8wcVNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759466;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Rj35cHHDYg3ZMxD3yH6LsUXuuT1Yvj+qTpNKE6dFII=;
	b=zjeSJ1ns/DJccoO5FQf5d6erGNxlQ5CLVaAp9YKaM7qjvCJGrBB2od1ROORMcFk4lS0E
	 FueYbErUcWpglHP+IBwH6XYqDuOl6RiP4IMTDcIKN/uBYB4BySRbH5GyQseQlaSM04c/Z
	 8EiE52NmFfqYast9SbKH524iUB+xiPztGbj5ZgwHYoGScqDPyyy6LPLGbO1qKk0KRSaNh
	 yOcVAJX29iSJ8i7au5LQeumTCc9XgkQf8L5En8UG+lDZDDfjzGPr8zcnVxqL1gv11ZAOo
	 UYEU3o63RfnvSrFQ2xTFDkbfc198Aio0T4sHJnTX67DPzpeiBdHnp6DLCEHmLQ4XT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f8whlQCV;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bWXtSveq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AE3606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f8whlQCV;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bWXtSveq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797759465;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+Rj35cHHDYg3ZMxD3yH6LsUXuuT1Yvj+qTpNKE6dFII=;
	b=f8whlQCVeQ1FC5VzYPFzQ0dXJYD88PjkO5bL5KAttK8vaFiR7Zk3FmiT3YDZsaiWZ5v2zp
	74k9uV8RbsfKes3M+OMwac7TiY4haZcYLoLZzwyWsmxdUdzRf44jXNelVVxrMu6q5nP6Jh
	aMTqSMVAlN8r0j5VkN5F20vFJjKOkGQ=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-608-vZpUuNXtO869lFYTd_5bRA-1; Sun, 20 Dec 2026 09:37:43 +0000
X-MC-Unique: vZpUuNXtO869lFYTd_5bRA-1
X-Mimecast-MFC-AGG-ID: vZpUuNXtO869lFYTd_5bRA_1797759462
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4efc287d1d4so63070f8f.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797759462; x=1798364262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Rj35cHHDYg3ZMxD3yH6LsUXuuT1Yvj+qTpNKE6dFII=;
        b=bWXtSveq/iHPtrWQoDQcVQ2w1B5+9EXd5IOlZJUh62lydaCbtRirIZRHlcP4QAY/7t
         NAzfe5/B3s3SrphBq0E52L5kvJ2PRbyC+ttdfATrRcsSYySKn8c7IRKxM83+uRefbk90
         2EfVX3VX4t45oY+jwCPgjB4aV06pvBzgyZkbyfKQYZVmlg02ZnGttqUkJT3dbLft53Gm
         mEjY92U9n4a5+TPp8N48eKKSECxNM2Bj/pMa7lZrQ2uDndtARPX0beWjBgtkPAKXyyBh
         y6u9sh43iv7W71DQGu3Mr8WoYAHjcI4EnoS3bvRqbVQmS9B1tCDPxlh/r+De/doW5ZvN
         CkOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759462; x=1798364262;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Rj35cHHDYg3ZMxD3yH6LsUXuuT1Yvj+qTpNKE6dFII=;
        b=VXa6BWbS+p/3RBV4Rxap++hYQvUvWT5QdcUSGgESCgLazvjA1i8RVUBsn3X2pf1FOC
         RYMpMD9sM8q2Ipacjjmd1ezpl1sod4A/mVcoZBgqLkI1qLV0VIdjWqCX8R55rOEz1ODP
         MlIMn6EmAdPDbHiB0JV+dp3zVqhK0cUBjjZkoTHhyne3EOZRG0pU3OVx5qsydc9h/C6f
         1ysVRCKucnnV11jnWGDxnHjMU7RuQocD55xsB4re16SzV0F8JIaA6lhybnhEaPQontYL
         mP4pxOdVXkLofQQE52RSGOoWOyD32hFceQUFtz5u2leOIyQ3aYWVYMjcuhjVWwtBk6RF
         T6hA==
X-Gm-Message-State: AB4q+uF+o1y7TJOLeHGt0MmAu9WF/VEMq2TAyj8c/TDqlVdFrthdjfmH
	MIyOtTBKH0VghVftR0p+PREc87HuhQnGiWUPTAg2iwNeGo14pbM/y4AQCTltqDCGYGVy2lmRDYf
	shuLRgRafqX1metlYMfWA+93rxagmjBJiHHSViGt/F0Hbz1Laf9gpYTxs2g==
X-Gm-Gg: AZFdTZc+w9P5utDD60aZ7v/BfSy+EVCppY6ad1PaUniFZyNI6kNm8O2bkrXmA536m9G
	jG5YdoRKyrFxPBZfNWggnxOu+I8F3YIFBR1voxzzxufIBWzBqpJXZXF6h1vVUS9Y6XtxyX17JWs
	FPhNgD5JY5I7FBTr21jmabxQ3DExv+7lpfQ9LkAQiOkgA51Lyis3AhzXROyZHHb9GJyh3Vin/P9
	FPZpYYdorpL37U2jz/zkfWuIsZgCIVTCCdp6JCYLT+p5cJDPh45/5SYfbtIoJ9lidoCy/HIi3Ua
	/qF/82BTvACi+keWs6pEx80RyKq1R5szshCaDhDO/OJzBP6ZrnQFCadmJvjCZr8bFjsKHRH8mX3
	VUxIfNuKqK4+6DaY158FKWzUi7GYuQQrkfaE7SA7KttYc5ulk7rShelwCP+8KT8+E00f/PlNjjc
	CdkeyfM/EuhnvsHsFsUN31+HXjjk/FeL11kXgFaoWIDdisCosZZ9g7Juk=
X-Received: by 2002:a05:600c:4ecc:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdb28b8133mr71105035e9.31.1797759462067;
        Sun, 20 Dec 2026 01:37:42 -0800 (PST)
X-Received: by 2002:a05:600c:4ecc:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdb28b8133mr71104775e9.31.1797759461637;
        Sun, 20 Dec 2026 01:37:41 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3704aaasm201864575e9.1.2026.12.20.01.37.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 01:37:41 -0800 (PST)
Message-ID: <75f3e05e-048d-4d13-bcd3-cc2e0c9d52ef@redhat.com>
Date: Sun, 20 Dec 2026 10:37:40 +0100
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
Subject: Re: [PATCH net-next v3 7/8] xsk: put cq_prod_lock of xsk_buff_pool on
 its own cacheline
To: Jason Xing <kerneljasonxing@gmail.com>, willemb@google.com,
 magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 bjorn@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 horms@kernel.org
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org
References: <20261218021645.7963-1-kerneljasonxing@gmail.com>
 <20261218021645.7963-8-kerneljasonxing@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261218021645.7963-8-kerneljasonxing@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/18/26 03:16, Jason Xing wrote:
> In copy mode the skb destructor takes cq_prod_lock for every completed
> packet.  Which CPU runs it is up to the driver: drivers that
> skb_orphan() in ndo_start_xmit(), such as tun, loopback and virtio_net
> without napi_tx, run it right in the sendmsg() thread; virtio_net with
> napi_tx runs it from the sq NAPI or from virtnet_poll_cleantx() in the
> rq NAPI; veth runs it when the peer consumes the skb, in a softirq
> scheduled on the sending CPU. In none of these cases is it tied to
> the Rx softirq of the bound queue.
> 
> The Rx softirq takes rx_lock and updates the free list for every
> received packet, so the two must not share a line.  Nor can
> cq_prod_lock join the zero-copy NAPI writers, next to
> cached_tx_need_wakeup which sendmsg() reads on every call.
> 
> Give it a ____cacheline_aligned_in_smp line of its own.  It is not
> made a group: there is nothing to group it with and no size to assert.
> 
> Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
> Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
> Reviewed-by: Björn Töpel <bjorn@kernel.org>
> ---
>   include/net/xsk_buff_pool.h | 11 ++++++-----
>   1 file changed, 6 insertions(+), 5 deletions(-)
> 
> diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> index e393ec631bb8..b176bafb0be0 100644
> --- a/include/net/xsk_buff_pool.h
> +++ b/include/net/xsk_buff_pool.h
> @@ -100,6 +100,12 @@ struct xsk_buff_pool {
>   	u8 cached_tx_need_wakeup;
>   	__cacheline_group_end_aligned(xsk_pool_write_txrx);
>   
> +	/* Mutual exclusion of the completion ring in the SKB mode.
> +	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
> +	 * destructor callback.
> +	 */
> +	spinlock_t cq_prod_lock ____cacheline_aligned_in_smp;

This should be basically __cacheline_group_begin_aligned(xsk_pool_write_tx),
right?

So the current layout is:

	__cacheline_group_begin_aligned(xsk_pool_write_rxtx)
	__cacheline_group_begin_aligned(xsk_pool_write_tx)
	__cacheline_group_begin_aligned(xsk_pool_write_rx)

Note that an alternative alignment could be:

	__cacheline_group_begin_aligned(xsk_pool_write_tx)
	__cacheline_group_begin(xsk_pool_write_rxtx)
	__cacheline_group_begin(xsk_pool_write_rx)

have you experimented with that? could give better perf if
the distance between xsk_pool_write_tx and xsk_pool_write_rx is
more than one cacheline (not to be enforcement with alignment, but
possibly checked at build time, or with padding between
xsk_pool_write_tx and xsk_pool_write_rxtx.

/P

