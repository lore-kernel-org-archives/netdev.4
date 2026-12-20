Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759088;
	b=S2+43B1DVtJJ7TXXSz4YS6TmHFBDr97MsdvOCSh8vl4viOB/edk1cl7fhnZq+jPQPhIQ
	 WQCBgrRuVIXkhyqeTv5NDNpXeErZ1KLpvqyM6bSsW/8uOjUM/oPaAR9n7G4g+BJ1jitD/
	 JTlxSr2Rw7zueObUzZSLi+gzMNVew20gIv6m840+J4Gzn1vP1zU8epaPBbZnvR0OdSrlR
	 xC6o+kaq6B8jx7xlEeGDv/Jmc0WJoJHppYnYhb7UbqUF42ZlMkZFZz6Q2SLzCliK8s16y
	 pmDSqI0DeV6wxIfXXUeGBicWfrfrBp7IXjGE/uFuoXnB/2wkDUx7q4mM+Zuqj1+c1bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759088;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tVNnzm3tsOgL9a1BmYPrfB6mc92Xa1UR9KSCawAvbc0=;
	b=ntIi6lpWBtSYiE/JRsjRj7eRanwUA8vuPVhMAEtfFCr6GXeGiwUCAOqtuMZRvnPY6i74
	 w75Rj6qx8GfnBfW57LHkIPILr/pf4hd7CikndltdwDGxrPg92iyPfBej90NfmAOGAO8q2
	 Mg9g88lEM4C0VImTFHH29dAyOU0gpEFgrZPy4QdiiD8RbdjY716OZlOnxMAbDjSf4aC0I
	 q6o2VP1H4QNTQBpW4a7NyRoqdf0agoQ8Mv7XKHG0YM+Iaw5AS/c/x9AvZepxAep7RL9Hx
	 oeRObXU6IGTem2BsDf/AqPQv6oYg9qE5qIfmNhvK9NFQUKE7aRBE7UqD7R7kaBZetSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rr3IpB5E;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NBBpK3ec;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0E4606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0E4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rr3IpB5E;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NBBpK3ec
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797759086;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tVNnzm3tsOgL9a1BmYPrfB6mc92Xa1UR9KSCawAvbc0=;
	b=Rr3IpB5EwZyuN6Bzd/f8IBz/7/oeLIW4mv40TKirB0XuwUASYmIJUgMXcjvLOabt2TYI5i
	65EBjvs15aK7hhL4KSrbK0nXHwQsHVM6kDjhJgbJPp3sF+nuOrYHuNJWToC5bCh3Ttn7n3
	RvAAfrn1b1RLOWO8bsmLqEEl0vhfy8U=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-437-lu84jnQLNBGM0sEJhKhOMw-1; Sun, 20 Dec 2026 09:31:24 +0000
X-MC-Unique: lu84jnQLNBGM0sEJhKhOMw-1
X-Mimecast-MFC-AGG-ID: lu84jnQLNBGM0sEJhKhOMw_1797759083
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bdc05dbf05so867375e9.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797759083; x=1798363883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tVNnzm3tsOgL9a1BmYPrfB6mc92Xa1UR9KSCawAvbc0=;
        b=NBBpK3ec1Nc66+j4PQ3JSEgovDUaCtVCAURe0vufWM2CnyotlmgLdNpoO+rfaaVuEv
         cy5W2KjHJlymmLVKYfpHzjVOrcCfTf8l2z7Un+iMQJLuTJ8zbqeqzGfPPsn3oPltXurF
         AS6hhyA3MvBMW2SjgnBzp0rhDN/jW4wtxkBfsRJkjSk5/fqacU/yIg/aQXNyR3Ifr/CJ
         LO2rocGODy5B22639SEFkLyfI69rdyZ5kCER2p6KpAiYjj9WtmHxwbeu958qqSV2SbRY
         bBXlJSYCJINRa1yLGRLlSVn0SOpVuuH4d6TH31C/3KPyesUR5oYlSF8bpJNS/xjqvsB5
         Qpfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759083; x=1798363883;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tVNnzm3tsOgL9a1BmYPrfB6mc92Xa1UR9KSCawAvbc0=;
        b=R8q76aKi+d/3LVEDUReOmP+ezij26iOJF2fCBh231OGAEaR/twsag73BvF/Y9jIEY3
         z9g80bW6s8PBaAb0t6zthZfbVW4e9sQJ7BCXAIzfGiYN4i84SwV6fkSfIJ6lFYjDqHZt
         zHYZtUaDGZRzDHcZU5zwMY8rB9GNj626eVanU815+0Bamc8xJL+lqZezJGuUTriCDG3P
         p6lGOKr0roDXAAeAC1US+pGvzw2WvJvJETMgqRSJ7BBsSX3aCwI2dKJGeLC8y7XQhBJG
         0KAhK0SjlV8/W6WT9FohchsAHKeS0b2heBhrfQQkbWm1/xvaQsevzQwhhIn8JspQXlxV
         Qycg==
X-Gm-Message-State: AB4q+uGf3MzmP6+VX+Ul0KPZVnHqTd6RHMybRQKyvSmv7IAazf7pvpCC
	MZNeilf6G9w+4LeQj8aab6hZuE3/DqLPFSv3AjRjtgFrvxDkrXh1VQ6K4EYUGlbwk53lAWFgwbT
	AyCktkig4e/AgpbrM7gX8cdLRlTOzLjiZloBqT3xd2u+ftGRln5sQvNtJLw==
X-Gm-Gg: AZFdTZcyT5iptM+88tB4/hF4LaDxzCahalfflcbNxWmAPrEDeFozffWfp5yHjwytycY
	Sn59u6Z+j9/trU6/0qw6kG9mnj91ZOtBh/AhN+OA3u8nYpgUt3p/kmZq8KYMmlJVRbjbY5y6VYA
	+hylW7BVCv1Noc1uWm9zj5cIWMtrYTUazGKNYr7T0Xe2YrH3PxSZJfL5ZdNqBOdWXACFgd28i2u
	LR4cEXo8N+yrWjqA4/eR8Ig4Om5FQK2IsLrWUxi2BJ831FKonHderaki0dmR5CsvEm2QhrnACmp
	ORprVHgBBes2HPzSnKh+6YIi1pO1Rohzjted0k1/ICpqo+p1JZTwChGvgv+vNZKzcwDN1/pgo0O
	4+zy90Nt443i5UwWdUsyAvCLxbUG7/L0HownwsdOc6UXihLjlQjx0VkjnOKvDm3bhmk9t9f0POV
	xPuzUi8Ve5S7vX6CCeMlq8NsLpRF/k9vZ3pBttMUyPXH+qLgNOIC2yayM=
X-Received: by 2002:a05:600c:83c6:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdb28a964fmr66733515e9.22.1797759083218;
        Sun, 20 Dec 2026 01:31:23 -0800 (PST)
X-Received: by 2002:a05:600c:83c6:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdb28a964fmr66733325e9.22.1797759082839;
        Sun, 20 Dec 2026 01:31:22 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm127335385e9.11.2026.12.20.01.31.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 01:31:22 -0800 (PST)
Message-ID: <5d0bfb45-b55f-4bc0-a2c2-85332f471abd@redhat.com>
Date: Sun, 20 Dec 2026 10:31:21 +0100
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
Subject: Re: [PATCH net-next v3 5/8] xsk: group the Rx read-mostly members of
 xsk_buff_pool
To: Jason Xing <kerneljasonxing@gmail.com>, willemb@google.com,
 magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 bjorn@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 horms@kernel.org
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org
References: <20261218021645.7963-1-kerneljasonxing@gmail.com>
 <20261218021645.7963-6-kerneljasonxing@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261218021645.7963-6-kerneljasonxing@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/18/26 03:16, Jason Xing wrote:
> Collect the members that only the Rx path reads into a xsk_pool_read_rx
> group:
> 
>    - fq, heads, chunk_mask and chunk_shift are read by xp_alloc() and
>      xp_alloc_batch() for every buffer handed to the driver, chunk_mask
>      through xp_aligned_extract_addr(),
>    - headroom is read by the same allocation path, by xp_get_handle()
>      for every received buffer and by __xsk_pool_get_rx_frame_size()
>      in xsk_rcv_check(),
>    - frame_len is read by xp_dma_sync_for_cpu() and
>      xp_dma_sync_for_device().
> 
> All of them are set up by xp_create_and_assign_umem() or
> xp_assign_dev() on bind and never written afterwards.
> 
> Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
> Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
> Reviewed-by: Björn Töpel <bjorn@kernel.org>
> ---
>   include/net/xsk_buff_pool.h | 17 +++++++++++------
>   net/xdp/xsk.c               |  9 +++++++++
>   2 files changed, 20 insertions(+), 6 deletions(-)
> 
> diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> index 0c8a5b9eb89f..2d1b39203932 100644
> --- a/include/net/xsk_buff_pool.h
> +++ b/include/net/xsk_buff_pool.h
> @@ -82,18 +82,23 @@ struct xsk_buff_pool {
>   	struct list_head xsk_tx_list;
>   	__cacheline_group_end(xsk_pool_read_tx);
>   
> +	/* RX read-mostly hotpath cache lines */
> +	__cacheline_group_begin(xsk_pool_read_rx);
>   	struct xsk_queue *fq;
> -	/* Protects generic receive in shared and non-shared umem mode. */
> -	spinlock_t rx_lock;
> -	struct list_head free_list;
> -	struct list_head xskb_list;
>   	struct xdp_buff_xsk *heads;
>   	u64 chunk_mask;
> -	u32 free_list_cnt;
> -	u32 free_heads_cnt;
>   	u32 headroom;
>   	u32 chunk_shift;
>   	u32 frame_len;
> +	__cacheline_group_end(xsk_pool_read_rx);

Since xsk_pool_read_rx and xsk_pool_read_tx are not aligned, the more
efficient layout should be:

__cacheline_group_begin_aligned(xsk_pool_read_rx)
__cacheline_group_begin(xsk_pool_read_rxtx)
__cacheline_group_begin(xsk_pool_read_tx)

Also it could be possibly useful to add an xsk_buff_pool file under
Documentation/networking/net_cachelines/, possibly LLMs could more
easily/strongly validated the assumptions.

/P
