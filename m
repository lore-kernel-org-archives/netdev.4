Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895303;
	b=J4khEzEourRWRlyJ4uyI3dyO40uwsJm88akHaUwg2fhjIiM0g8Mzat9QeDDEJyxcG2O0
	 yqe/EA90Z+VaCYMcBwleFzj+HtI2uejzvUzSXWFUZFJO7yXalwetOal24tVnygMI7h/Tb
	 Aa4JiYu/MzG3AJ/UcHAkJnPx0J+nHdwMF2JqLKrq6A/nP/54FbXz76P0G8IGhxcsAic9o
	 plXdTuc/2640tNZVpD5BZk931S8FL0ui+V36JZB5IzGXjj21WI5OZ0o5mUvTe0cwBoDr+
	 MVnNZeXIgLLXfELnmqpMeJelFvluXO2VnxKBs+wdMlOAq6IVIPlRTgLuAZP803sF7kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895303;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0iEVIo6UVeP4E1xL9EqikdkUh+eMHaaHYrrH39zeXWA=;
	b=YbQN6A9PA4pqx2b4oG+UElEJWyYlQdj7Duziy0YxYJCrHoh3glTeAPbzGIZNHki+Ovbu
	 BoYpGVichVdS5v9UreD7F9CjGM1N4dHHH82KBsDK7hCGKq0x5IRLVXt4zl6K8SQo4y4IF
	 URR3iPB/Tr0Pf6ZN886zWUwo3IpShlsIfna6YuYy3Zn2OzUm8nT8o2kNyI5FROtoV2kQT
	 Yi9XraC9eTZVQIpZXw+9QHgoiSC8jiG4Qejj2OtVI0bmYBKxRyDHCA+0Ngs1zZYuVME4Q
	 tzXrxo0a8fAmNztnhD5llwx6mXQL38o9mVQajobVOCQRlBBFWj628DsDo9sLEaDx+lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TcW7XmNm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=M8Ok5DXD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B878606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B878606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TcW7XmNm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=M8Ok5DXD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796895302;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0iEVIo6UVeP4E1xL9EqikdkUh+eMHaaHYrrH39zeXWA=;
	b=TcW7XmNmtt7/Bz/pJ4+OxYLCc7TWjjEC5rg3lN5SyXIurFzIUqlOwy42VYSAa73Fqz9pre
	y1kT4380jUYmIsDfCg6nBzEzXe/PeajQAKwZoBTv3o9GjbWSPvE2oDc1bwDrgtJUWE9Eav
	z0vw+krJ4itEETNIR6pgo73Qe8Fi4Ns=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-677-DloIzFgHMd--iB7MyShkEQ-1; Thu, 10 Dec 2026 09:35:00 +0000
X-MC-Unique: DloIzFgHMd--iB7MyShkEQ-1
X-Mimecast-MFC-AGG-ID: DloIzFgHMd--iB7MyShkEQ_1796895299
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso4368475e9.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796895299; x=1797500099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0iEVIo6UVeP4E1xL9EqikdkUh+eMHaaHYrrH39zeXWA=;
        b=M8Ok5DXD7AfTuGdiZEWUrCaUsBLfeytT0qfeTobWTWzIWZxU5FkbBKgCBm7EmEEOIo
         qqjOot1nDaUFU39ta8KvA6g69VcecsicHhi7gpEfb9Tjoj95JejwTvuXd7wZdmRGNkdh
         MJfOimIqbt0sDJ9yM2YcBMdx/nOfFlK6MmUsuRWCoIi9JbgQl8IjgSTburhbQ0IXXJqI
         SkzmdLC2hQR3oo2CqnKRAphxeF5IHT2zdCBq1y6b4ytTeZJVbgJuhYaZ9tEPF61Kp3/v
         x3gnq0LpSOdBSyowRdS2D/QkSS6joRvwhkPVxN4RvYbqOmraVpi/m6rYHqLTilfCSdR4
         zNaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895299; x=1797500099;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0iEVIo6UVeP4E1xL9EqikdkUh+eMHaaHYrrH39zeXWA=;
        b=fi+N2hhzxmbNxthhSk53kC0VsyCKvxIOepMOv37vIOODCmJbvayjlwIxPAM/KiIaVq
         PyEUAlLmKPqNpQgyRf0sP8WOWNsrgXII6Vy34pLBcxANkhwpfYpDjbThBy20S6+BDxeU
         iEI3g9t98eCB/38nY4kJRiSxCLOR6GrrTvdJwZKLMp8aakzVxzyjNhnHjTq4VmIwm2DM
         dXJkkLUQzka9OpcYshD+FD13e0ti0BxSmPQ0D8KBNWgmSJkxVqVds6pnO9gFbaUNzXJ6
         9S8RrBJSkI2r6Es2rncU2UWt/d8Gi3kGteak9wHghOShA9rm/XNQjtvswVm9SIS5mIke
         Z/qA==
X-Gm-Message-State: APuU4Z+M23AIJqwfCUwTr6UqBvoL6nHgisssVVTUONRj/w+YPp453STz
	JUz1N0Svlz9N/a84YvUCfVS8/umC6cQUCA32Zs0/U5UMsgXGDKt3NYeroPtt+Kt9D2TGkyM1bXL
	JkKq/I2/FflPFqzpDfGhiN2968X3s4FcXN1FVgBl8bbnXZPdq+ZqAMHGq4W0LhTRGVg==
X-Gm-Gg: AZFdTZcevTQ7z3mgxLfmGulCsQKDGD/+QkSp7HXFBex7XST4rMy1Ht1HwPY0M8jkDF1
	DGuX+Da618z9QEtqva8iX2tMpda6rAsW6VjhuAy4wSk0BjkWr2fKmysmZuo7eNC4PBFMDcvFazj
	KkSE1UmtzlV1p5d3hANOVGgP+CMeXm3ltn6z1qRmklcyCgJJgJMPhj+CadLssiGZN0DJv05ARDz
	I4AJyd8UD8seWuqw9uimUn6EEbm6WWvUYf5t5KUxqLwdkCX6TkchvCp/DFU3I43FWb9wZ3OO9Wo
	xI7W2ZFT44BmxchAde/7FGZfGm8H2xGmj8Vc+8eeIgpzn34R20Got4ayaSbp7mwDh4nNyGKR7kO
	H/7+7GsRMD3fpf2JyVmiFph92+gI0H0m6LxhleWuryAL11vNaccxYOrhmmnRO/ti2vIBeUttXga
	wGUdDQrbbs5lqWtQTygkZjeaCqoK+ixOTPOvM1AqJVDJ+o
X-Received: by 2002:a05:600c:3489:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bc0ecc5628mr83731525e9.2.1796895298812;
        Thu, 10 Dec 2026 01:34:58 -0800 (PST)
X-Received: by 2002:a05:600c:3489:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bc0ecc5628mr83731145e9.2.1796895298358;
        Thu, 10 Dec 2026 01:34:58 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm39186185e9.3.2026.12.10.01.34.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:34:57 -0800 (PST)
Message-ID: <6ce91f15-bc34-45b3-9074-febb506e43c6@redhat.com>
Date: Thu, 10 Dec 2026 10:34:56 +0100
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
Subject: Re: [BUG] net/tls: hold a socket reference during device down
To: =?UTF-8?B?6ZKx5LiA6ZOt?= <yimingqian591@gmail.com>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>
Cc: netdev@vger.kernel.org
References: <CAL_bE8KGUgBUcNsFPTnvfrFXAo+vW86N=MQ-VBsTJBO9W8vDmQ@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CAL_bE8KGUgBUcNsFPTnvfrFXAo+vW86N=MQ-VBsTJBO9W8vDmQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/10/26 04:34, 钱一铭 wrote:
> Hello maintainers,
> 
> I found a socket-lifetime race in the TLS device-offload teardown path.
> 
> The relevant current-source code is:
> 
>          /* tls_ctx_create(), net/tls/tls_main.c:939 */
>          ctx->sk = sk;
> 
>          /* tls_device_down(), net/tls/tls_device.c:1338-1350 */
>          spin_lock_irqsave(&tls_device_lock, flags);
>          if (ctx_netdev != netdev ||
>              !refcount_inc_not_zero(&ctx->refcount))
>                  continue;
>          list_move(&ctx->list, &list);
>          spin_unlock_irqrestore(&tls_device_lock, flags);
> 
>          /* net/tls/tls_device.c:1358, after dropping tls_device_lock */
>          WRITE_ONCE(ctx->sk->sk_validate_xmit_skb,
>                     tls_validate_xmit_skb_sw);
> 
>          /* Later in tls_device_down() */
>          synchronize_net();
> 
> That context reference protects struct tls_context; it does not increment
> the socket's sk_refcnt. If socket close runs concurrently, the socket can
> be freed while tls_device_down() still holds the context and is about to
> write through ctx->sk. The existing synchronize_net() follows this write,
> so it cannot protect the access that has already happened.
> 
> The socket destructor removes the context from the device list under the
> same tls_device_lock, but only after its TLS socket cleanup. The reference
> taken by tls_device_down() can therefore keep the context alive after the
> socket's final reference is gone. The KASAN trace below shows the resulting
> 8-byte write into a freed TCP slab object, with the close path through
> tls_sk_proto_close() and the write from tls_device_down(). This is distinct
> from the TLS-context use-after-free fixed by c55dcdd435aa; that fix kept the
> context alive for fallback but did not hold the socket referenced by ctx->sk.
> The free stack passes through slab_free_after_rcu_debug() and rcu_core(),
> which reflects deferred reclamation; it does not protect this dereference,
> because tls_device_down() has neither an RCU read-side hold nor a socket
> reference. Its synchronize_net() comes after the write.
> 
> The proposed change takes a nonzero socket reference while holding
> tls_device_lock, updates sk_validate_xmit_skb only if that reference was
> acquired, and drops it after driver teardown. If sk_refcnt is already zero,
> socket destruction is underway and the callback no longer needs to be
> switched.
> 
> Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device
> goes down and up")
> 
> ---
> 
> Testing and review notes:
> 
> I reproduced this on upstream base b83b037f934ea2bca81cc159e11e6814bb435ac7
> with CONFIG_TLS=y, CONFIG_TLS_DEVICE=y and CONFIG_KASAN=y built into the
> kernel. QEMU has no TLS offload NIC, so the test setup adds a test-only,
> built-in loopback TLS-TX callback to exercise the normal TLS offload core and
> NETDEV_DOWN notifier path. The TLS core was unchanged in the baseline. The
> userspace PoC verified TlsTxDevice=256 before racing socket close against
> loopback down/up. Changing the interface state requires CAP_NET_ADMIN; I have
> not established an unprivileged trigger path on a production device, so this
> is reported as a kernel bug without a claim of unprivileged exploitability.
> 
> The baseline run logged 2,786 instances of the same use-after-free before
> it was stopped. To keep the submission small, qemu-baseline.log contains the
> trigger confirmation and one complete KASAN report; repeated reports are
> omitted. With the proposed change, the PoC completed five down/close races;
> the first batch again confirmed 256 TLS TX device-offloaded sockets, and the
> fixed run had no KASAN reports. checkpatch.pl reported no errors or warnings.
> 
> KASAN report (one occurrence; write, allocation/free provenance, and
> object metadata):
> 
> [   58.656004] BUG: KASAN: slab-use-after-free in tls_dev_event+0xc4d/0xe40
> [   58.657007] Write of size 8 at addr ff11000105502028 by task
> tls_device_down/78
> [   58.659042] Call Trace:
> [   58.660656]  tls_dev_event+0xc4d/0xe40
> [   58.662422]  notifier_call_chain+0xff/0x2f0
> [   58.662647]  call_netdevice_notifiers_info+0xb9/0x110
> [   58.662917]  __dev_notify_flags+0x2a7/0x390
> [   58.664328]  netif_change_flags+0x109/0x170
> [   58.664555]  dev_change_flags+0xb4/0x180
> [   58.664805]  devinet_ioctl+0x1504/0x1d60
> [   58.665301]  inet_ioctl+0x35e/0x3a0
> [   58.666621]  sock_do_ioctl+0xdc/0x260
> [   58.666868]  sock_ioctl+0x411/0x640
> [   58.669136]  __x64_sys_ioctl+0x18f/0x210
> [   58.669402]  do_syscall_64+0xee/0x500
> [   58.672349] Allocated by task 76:
> [   58.673306]  sk_prot_alloc+0x5f/0x280
> [   58.673550]  sk_alloc+0x34/0x830
> [   58.673744]  inet_create+0x2e9/0xed0
> [   58.673921]  __sock_create+0x2a0/0x530
> [   58.674135]  __sys_socket+0x145/0x260
> [   58.674966] Freed by task 79:
> [   58.675776]  slab_free_after_rcu_debug+0xaa/0x1f0
> [   58.675984]  rcu_core+0x55a/0x18c0
> [   58.676996] Last potentially related work creation:
> [   58.677631]  __sk_destruct+0x57a/0x750
> [   58.677819]  sk_destruct+0xc1/0xe0
> [   58.678011]  __sk_free+0xed/0x3d0
> [   58.678201]  sk_free+0x6a/0x90
> [   58.678391]  tcp_close+0xce/0x110
> [   58.678592]  tls_sk_proto_close+0x355/0xaf0
> [   58.678819]  inet_release+0x13f/0x280
> [   58.679007]  __sock_release+0xb3/0x270
> [   58.679215]  sock_close+0x19/0x30
> [   58.679424]  __fput+0x3b8/0xb40
> [   58.679608]  fput_close_sync+0x10f/0x230
> [   58.679817]  __x64_sys_close+0x8e/0x120
> [   58.680519] The buggy address belongs to the object at ff11000105501e00
> [   58.680519]  which belongs to the cache TCP of size 2432
> [   58.680716] The buggy address is located 552 bytes inside of
> [   58.680716]  freed 2432-byte region [ff11000105501e00, ff11000105502780)
> 
> For transparency, AI assistance was used to audit this teardown path, develop
> the userspace reproducer, and prepare the proposed fix. The
> reproducer, patch, one complete baseline KASAN report, and fixed-run
> log are included in the accompanying material set.
> 
> ---
> diff --git a/include/net/tls.h b/include/net/tls.h
> index 0b001b8ab1c3..e646039b1bdd 100644
> --- a/include/net/tls.h
> +++ b/include/net/tls.h
> @@ -194,6 +194,8 @@ enum tls_context_flags {
>    * tls_dev_del call in tls_device_down if it happens simultaneously.
>    */
>    TLS_RX_DEV_CLOSED = 2,
> + /* tls_device_down holds a socket reference while using ctx->sk. */
> + TLS_DEV_DOWN_SK_REF = 3,
>   };
> 
>   struct cipher_context {
> diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
> index fa7170cd4fd1..c87965329f4c 100644
> --- a/net/tls/tls_device.c
> +++ b/net/tls/tls_device.c
> @@ -1345,6 +1345,12 @@ static int tls_device_down(struct net_device *netdev)
>       !refcount_inc_not_zero(&ctx->refcount))
>    continue;
> 
> + /* sk_destruct removes ctx under this lock; the context ref does
> + * not pin the socket itself.
> + */
> + if (refcount_inc_not_zero(&ctx->sk->sk_refcnt))
> + set_bit(TLS_DEV_DOWN_SK_REF, &ctx->flags);
> +
>    list_move(&ctx->list, &list);
>    }
>    spin_unlock_irqrestore(&tls_device_lock, flags);
> @@ -1355,7 +1361,9 @@ static int tls_device_down(struct net_device *netdev)
>    /* Stop offloaded TX and switch to the fallback.
>    * tls_is_skb_tx_device_offloaded will return false.
>    */
> - WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
> + if (test_bit(TLS_DEV_DOWN_SK_REF, &ctx->flags))
> + WRITE_ONCE(ctx->sk->sk_validate_xmit_skb,
> +   tls_validate_xmit_skb_sw);
> 
>    /* Stop the RX and TX resync.
>    * tls_dev_resync must not be called after tls_dev_del.
> @@ -1382,6 +1390,9 @@ static int tls_device_down(struct net_device *netdev)
> 
>    dev_put(netdev);
> 
> + if (test_and_clear_bit(TLS_DEV_DOWN_SK_REF, &ctx->flags))
> + sock_put(ctx->sk);
> +
>    /* Move the context to a separate list for two reasons:
>    * 1. When the context is deallocated, list_del is called.
>    * 2. It's no longer an offloaded context, so we don't want to
Please read the kernel process documentation and especially the networking
related guidelines and send a formal patch for the above.

Thanks,

Paolo
