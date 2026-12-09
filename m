Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814191;
	b=SPgav54TifSkQCSSoqMMY08bvw8OI9wzgLXyRuZbGkkj4DG2wEQLNKsBEO4IB8NKMguj
	 kMZwQjdto58gBe04Rs/ooI0UiIZJr1p0S4ifqFaJX0JO0ZZmVhLioUFFd7KerI/RShvOk
	 Mcu3z6tTooPaZ33tQB808H8VGHdHp5aHZ4Jh9VxyfCkB5OTjTiOKA6ZeNzjr7LjAZMNlX
	 lkEpJ1EhdRFWy1aNFpehAYyF2ssdCHqQWgOoXjJyZSvgjZsRPhvSNpKJpEwLWV7EOj9oR
	 f48VQDqdqyTXONksRo6DDIJIkFdD6fp9BsCDd4g3pBaeAN0igTO6Y63MmEi9cZrOTQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814191;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
	b=GywFbYn3EpNS2SqrVnHr0MSQR33tKI1Eh9OFkHZsmVmqYGWhxRzjDLEGbdac0DvYIMhe
	 3ikzGwa8FneJs3qOc524IDLXQCqC1L2wKD69nOas7K9V3lwSCvMd9lK8XWE282MsH6L6j
	 5R56QegshnwdkBUEaGZZfqKT3a0BXyw5C0Qu7fkhHA7y4U3YKemk/05u9vB+hjkGQbPog
	 ImDc7hVluZzFZpBnfL7e+sSTzMWwXs4u2ECHmpXJpHn+HG5BJBo3KsSTD5d80nC9gXufM
	 YOmMEXHWX1+a3PXvLi5ZeYxL2548hllz7Se6ACwk8BrZrO1atczs41PONFXtVDeNtyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jQn+R1z2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="rlqGKd/9";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC4B606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC4B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jQn+R1z2;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rlqGKd/9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814189;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
	b=jQn+R1z2xvjLF3O2deqy4uPR5xdAKNKZ7zPPhkAATConk/rfQNfXpgpVsUhCpeaMPR+ddf
	tVaunnzICccQjyNV2ZZqAPNkjhcojAeEY70qGSZktrUAshjmfEqylJW4JaVJTBZoI1fPdq
	STfXhynhdP1HMmqB3CUt81zaddI3uJw=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-175-3jBgs0f2OZewXYM-XemSQQ-1; Wed, 9 Dec 2026 11:03:08 +0000
X-MC-Unique: 3jBgs0f2OZewXYM-XemSQQ-1
X-Mimecast-MFC-AGG-ID: 3jBgs0f2OZewXYM-XemSQQ_1796814187
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc0a182ed9so5954435e9.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 03:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796814187; x=1797418987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
        b=rlqGKd/9H0UX81vIDI71u3IQKu8lpd2cP+BZBkEMsuge1S3chDSMbSNb/myRdfb+Ji
         e7HEAbnicTq75izkgKBDVdyf2/XCeXv6EGcxB0Pj9o58x0UjJM7Fzwfn3Djlk6UAashM
         ptiyfF0PQJOtHc7TAur1lM0R22dYsHrmr7FsMK1fupj9gO+Bs0Hu5JLPFItEAlZQ6dlf
         qyhuJBXs2331VjOMem71oMVPPJsyrdtXzR3hCtrHOiWvl6ZZ4OUl0R9P+8+rgh6J0h1X
         5yuMVE4xFCZrAh9NF0tAAciH0RKFdNBv6f6wWOGt8Xcqlm0HzZ3opz7dLJIAw0v+cvLF
         O9GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814187; x=1797418987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
        b=qNzKy89eBSS62+4nHkSyibvjVt+rO9OulMCpffghlykKUiTnKHxm1djln52x3FHCzW
         3TKpl9zQhYD+gL8X8/IuvGiCNXSOYDcgd39fGB9fOGeCgYL1Olyl7l3Pb/Z5dUELr98/
         R4DX6+etulzhS6OKA0naafftTMyZpUhj01uCqXNWtYzUjeopQH0Mh7xoHLAfci0jxq+a
         ZieK43Dqy6upkJS6KUWyHCkOwFsME8+ZQW56HAJk0rmZhZPUus5gKqzNNI4DT9ZJhVUi
         rKwg4X8KjIHGMQ8oyLSAEkhr86m+bwpGvXi3BTfEEsxXflp9dHXmQnOZF8TrRVk7P4ZO
         Sc2Q==
X-Forwarded-Encrypted: i=1; AL+hErGpBfrdej4FGK/1nSLS4bT0TFwijX8CWK06QPsWLS5uaToygzAVZmcBJyM6UKXv4TR6RBahaq0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eWv41NjlBWwstujRP+cR2znK8NH6DGytlRlbrdvg7LCHLDQ7Q
	xwEx2n+yVAdhxuTjdJZFSMIvvts0nyNYLoNd/gG/b5ZYWSkwepcQun/LQl+UpLKjvHIZj/Cz0AA
	QFURnxYT09/RRH91qQcenrzO7AW8rvj3oAFt/SeQMfMYLoFa1FV0QhfwOIQ==
X-Gm-Gg: AZFdTZfqHaSRGq0KV8VcbC9tes8ZeMGD6M5P5FMb1psDoP40Am+wYVPu6C2F103p0dc
	nWQbciczZuFtu4Imv18hhRX159cSJNbyuuUAFedHzWUfuipgqLJum7zoG0zmnCDPkWKDtfFX9B1
	ePrpx7YHXaUihKZU0fu4VSuppAoERS0XClEzjzercZSFqjYY9k1IElWQ+ad/R8606hkWVekNLnX
	fKwLOPQuvkjlja7Yx89WQ5kx4CdaEe/ddgGnqzkLDVu+hhS8I/rJEPYrgoDZWxi5A9UqeDtVfK6
	PPFEmsHNsBPtmuquwfiqX6XkKbsUDLu+Zk4A0mwMP1ZFeih30HFoLfc1q5Ixt5aFVxkD0F0K4WW
	EeLeghxjaH7DMaV4O0/vW+5Tg3sLAyf8bQOPTidUXRbpZuJhyiETqRXJK1Ttwq2fX1ds/Vyv1Ed
	JX/2cCOTXsiXSw+prDCQuT0bP/j7rZZzcHsM3To3V0rIk=
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bc0ed2802emr46170535e9.9.1796814186847;
        Wed, 09 Dec 2026 03:03:06 -0800 (PST)
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bc0ed2802emr46170125e9.9.1796814186448;
        Wed, 09 Dec 2026 03:03:06 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm4744692f8f.0.2026.12.09.03.03.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:03:06 -0800 (PST)
Message-ID: <595c7b2b-ddf7-4ef4-8e90-ecb878dbf19d@redhat.com>
Date: Wed, 9 Dec 2026 12:03:04 +0100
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
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation
 failure
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com,
 Jakub Kicinski <kuba@kernel.org>, stable@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 John Fastabend <john.fastabend@gmail.com>,
 Jesper Dangaard Brouer <hawk@kernel.org>, Alexei Starovoitov
 <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Frederick Lawler <fred@cloudflare.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 00:01, Frederick Lawler wrote:
> In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
> NULL when it cannot allocate an skb head. ICE currently clears
> xdp->data before checking for that failure, then passes the buffer to
> libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
> find and recycle the page-pool buffer, so the NULL pointer can cause
> a page fault instead.
> 
> Leave xdp->data intact on the failure path so the helper can recycle
> the buffer; it clears the pointer afterward. On success, clear the
> pointer only after the skb has taken ownership of the buffer.
> 
> Observed on a real machine. Patch not yet tested on a real machine.
> 
> BUG: unable to handle page fault for address: ffc0e085fa000010
> PGD 0
> Oops: Oops: 0000 [#1] SMP NOPTI
> RIP: 0010:libeth_xdp_return_buff_slow+0x33/0x50 [libeth_xdp]
> Code: 53 48 89 fb f6 47 34 01 74 16 8b 47 30 48 8b 57 18 31 f6 48 8d bc 02 c0 fe ff ff e8 d7 fd ff ff 48 8b 3b e8 bf ed ff ff 31 d2 <48> 8b 78 10 48 89 c6 e8 61 fd ff ff 31 c0 48 89 03 5b e9 a1 3e 5b
> RSP: 0018:ff80ef514ccb7ba0 EFLAGS: 00010246
> RAX: ffc0e085fa000000 RBX: ff80ef514ccb7c20 RCX: 0000000000000000
> RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000080000000
> RBP: ff80ef514ccb7ca0 R08: 0000000000000246 R09: 0000000000000000
> R10: ffbe1c5fb6497e01 R11: 0000000000000003 R12: ff4ef6240d34a6a0
> R13: 0000000000000000 R14: ff4ef62bd9abe400 R15: 0000000000000536
> FS:  0000000000000000(0000) GS:ff4ef629f203f000(0000) knlGS:0000000000000000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: ffc0e085fa000010 CR3: 00000034082dd004 CR4: 0000000000771ef0
> PKRU: 55555554
> Call Trace:
>   <TASK>
>   ice_napi_poll+0xd6f/0xf10 [ice]
>   __napi_poll+0xbf/0x200
>   bpf_trampoline_6442499332+0x79/0x123
>   __napi_poll+0x5/0x200
>   net_rx_action+0x325/0x7c0
>   handle_softirqs+0xd3/0x270
>   run_ksoftirqd+0x25/0x30
>   smpboot_thread_fn+0xf3/0x220
>   kthread+0xfd/0x240
>   ret_from_fork+0x12e/0x190
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
> 
> Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
> Cc: stable@vger.kernel.org # 6.18+
> Signed-off-by: Frederick Lawler <fred@cloudflare.com>
As per recent process discussion, I'm taking this one directly
into the 'net' tree.

/P
