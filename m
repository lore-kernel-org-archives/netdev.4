Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635974;
	b=2vvSWLPZrcT25t0Ambn2F1OMDuTdZEepb3jrZFpgyh+druBEfrzyuEt5OqKEUxrJfTVd
	 7KLTTfMX0SPXH8Jgv5lTX8xU8CJt5BQ+z3U0P0ZFdVszty1K49Iw3p+fEgsF9VOdf2PdK
	 qDG1ACFe3LC0Jvz02kVP3szccAmFVH/NUcicbOhl2NBqUqYWzbwToOot2oFENugDbt7uD
	 d1qpNXAWCFAL87d9Y/TmvoF8DzS9sxXcyqcz4Ut1ZKR02QOwc6GZUdFQN2FD+Yfml+a4+
	 Ph1I/FdqZjcZiOYWvuVaTKKmZ7oLyQPxbLHKHpqHZOsQy2RUt6w6eW9xE9PYXuTD03A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635974;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=koigGx7wXoVGbdf8wazmXHXFVmmyf0gzcDSlHfubTPM=;
	b=ad0lK4pglXJlNkvotXMvFBB8HXMgiOEVINl9VhsyLGuUudZ8jdMvz8IEunYRfxTDkXnV
	 1VMfuqCsUpVKBr5urcF+lvM+sPLe/bd6eCCy5I2FAtWoCnjn+i0zLPpWuEJzh5oKN7tj4
	 UGs1BqIzuETtCsKvfZjF6Rlc8KWK+Zq1Ifn1UW34IiEJK9vkoIS/4kyTOnrPaSQRUM+jw
	 4noxVlMhsqirYBmVydTmXT09csD2WyIUv+U49f/wNB51WZJOfJxZwcjKeJFOrXzywOnpQ
	 5RjM1V4zXKcH/h2BGMeHKQTOeLSWpuHwX13IiKAUbKBjBPR12fD8DDckWCwjGpeBKHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PiCL3sgc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Uzi6FlRI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342F7606A33E
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342F7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PiCL3sgc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Uzi6FlRI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796635964;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=koigGx7wXoVGbdf8wazmXHXFVmmyf0gzcDSlHfubTPM=;
	b=PiCL3sgca3/MdxF0d3va/edVt5DW8AS11RqhpSvLb+TFko4CRIqs5t5zgAB0bE5nZp1b3y
	F4UEKmjrtRES2pHnkpt9xiMNOJR2eftZxA3ej7iLhX5kr7In97ndqf5Kc14+VasI4ZTPq/
	V7+UBmIAZ7HPP5DoW6towl0UKr892k0=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-138-_QEHrgvhMxe259PdK8jR_A-1; Mon, 7 Dec 2026 09:32:43 +0000
X-MC-Unique: _QEHrgvhMxe259PdK8jR_A-1
X-Mimecast-MFC-AGG-ID: _QEHrgvhMxe259PdK8jR_A_1796635962
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4b9f361d9b8so1796351f8f.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796635962; x=1797240762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=koigGx7wXoVGbdf8wazmXHXFVmmyf0gzcDSlHfubTPM=;
        b=Uzi6FlRIXWkbGUCmsKRCeIDCc6I3p3uclqjNHtLj8iL0gJf3jboVo6lsHdbjbLxJYB
         RqRqEVgegltDVSEgY3LCNK7j1wPnYD31oKmk8hwzk25mMaQ0pu+8BZmNpR1hyPLGXDjR
         2bkrCCf9vbeIsLynKOxrkPNiubNF7B4baFwh7ZVmxwuld1dOM96OfhM/YhRw6HxkIVho
         yA+T/X8Kw/7qtMgsRF2GPHqlYX2I9fwspDPFWjVJMQIjLkRl+hREzUPNvTALW5vo+mx5
         D+7IEQpXkkg1JoULdOn0MqwnDnBnCtXBdie2n5GYM8ljUMhZTKyIncKL2SKc9r9iqjfv
         0Etw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635962; x=1797240762;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=koigGx7wXoVGbdf8wazmXHXFVmmyf0gzcDSlHfubTPM=;
        b=QZ462mp5uo5k8X4u3a3/6Y+KHrP6oK+Cb9hZaxQd2mLt2pDNWJAn4EmjgvzUB+0SrU
         MB09tXVcP6rvCUYeR7Sb6wFgcDoQpiUGUrxrC+ikklEr23r9rz+iG4T7K0vSyfa6Bvb5
         C3QrayhwdPgsYbG3yoYnkugYSmrWaHlksFKojw7O5BquAlJNZUGS+4btLf7xB/lOynlT
         T8Ds68VvcRWyfrgVEQaV3xFlpDVj2RX0J8g3r4o1oUNSbtPvJOJsbck4FAjfhLAWRNps
         BlBbSSuTpeIYK/fml9OSgTu3rsXv2nR2YhiJIhaAFz1l2RmZEnN1F6lNYiod6G+Rks8P
         DefQ==
X-Forwarded-Encrypted: i=1; AL+hErEmFAujUONHm3xRcZZinwMCvjhwtemKXp/SL7EvNZ0Lm2BI6pnGapdSJMwI3CcLsTw2JiR3Awc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sAk2srBPzCwUbUI4XvGJYkeH82R58Mthn9Z4SWfC3VbdcMuSm
	jJe+zkjvljALzfEj8UKnZFst6GJQi8iuCH+p2RuPZs3O+EK3rKdfXczFEilDIy0UEatiHU/bwD6
	plGJII0Opaf4Q0aYR1SgAzHHB294WEG9iXassuJliCD/nL3oCQE9eY2WBpQ==
X-Gm-Gg: AZFdTZdMN/m1uNFiXGZhBTS4FNFaZMunxP3IJjf3gVNRMSRf+TGGoRb1f1sUzuQT1E+
	d1/PWFtX5ew688hqY8ptSa58U3lpqvZHA1EtwLxbSWM4r4XM7GMPYVMP9Alt1UU6Oi2hUFms+wT
	QBbTkSUqsocKT0U++ybOK+JEzbGRNEssWwb65pHV6VTReIncRWeCeXjes0AxCHxQTx78d5ZfcAu
	afUqXpOfLZlMk7fQQSKtj9hgSfgNwEmKtin07+EEtnJJYsd3eGN/y0Tpf1zHmMASWhk4Cg7t+aX
	/vQah78VPFihglSP53Wrv6Qgd5bY3z8PMd5vqQpyxUyxJ272kfYLQ1W9y858xOZapQ5pPoEmM77
	z2DYBtK1NjcB7Y0ypC6DVKQPCXrd8PUESdEWkurYdaMD0wsvUbH6LeXS+PfbFnh9mqB3mb7FhsT
	ChC8iZ84kDUyjULe1M3RCmWa54ydQKP+mum1McWRYRNTc=
X-Received: by 2002:a05:600c:e54a:10b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bbeb8d4973mr131183795e9.19.1796635961604;
        Mon, 07 Dec 2026 01:32:41 -0800 (PST)
X-Received: by 2002:a05:600c:e54a:10b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bbeb8d4973mr131183555e9.19.1796635961185;
        Mon, 07 Dec 2026 01:32:41 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm401973105e9.3.2026.12.07.01.32.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:32:40 -0800 (PST)
Message-ID: <fac2f4e5-e00f-4d71-9588-a34760ca6021@redhat.com>
Date: Mon, 7 Dec 2026 10:32:39 +0100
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
Subject: Re: [Linux Kernel Bug] INFO: task hung in ops_undo_list
To: Jiaming Zhang <r772577952@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>,
 linux-kernel@vger.kernel.org
References: <CANypQFb9VpwKA2ipZ32fddoehVvn5fBKqMYGOwXPjNQ7j3N_RA@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CANypQFb9VpwKA2ipZ32fddoehVvn5fBKqMYGOwXPjNQ7j3N_RA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/6/26 15:09, Jiaming Zhang wrote:
> Hi Linux kernel developers and maintainers,
> 
> We are writing to report a hung-task issue in the netdevsim driver,
> reproducible on the latest version of Linux (v7.4-rc5, commit
> fe6ff8d5d675) and net-next main branch (commit 76c4fde24582).
> 
> It is triggered by a privileged process (requiring root write access to
> sysfs) creating a netdevsim device with an oversized queue count and
> chaining ethtool channel updates while a concurrent network namespace
> exits.  Below is the kernel report:
> 
> INFO: task kworker/u8:0:13 blocked for more than 143 seconds.
>        Not tainted 7.4.0-rc5 #78
> task:kworker/u8:0    state:D stack:25416 pid:13    tgid:13    ppid:2
>     task_flags:0x4208060 flags:0x00080000
> Workqueue: netns cleanup_net
> Call Trace:
>   <TASK>
>   context_switch kernel/sched/core.c:5615 [inline]
>   __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
>   __schedule_loop kernel/sched/core.c:7514 [inline]
>   schedule+0x165/0x2b0 kernel/sched/core.c:7529
>   schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7586
>   __mutex_lock_common kernel/locking/mutex.c:726 [inline]
>   __mutex_lock+0x814/0x1680 kernel/locking/mutex.c:821
>   ops_exit_rtnl_list net/core/net_namespace.c:173 [inline]
>   ops_undo_list+0x2a4/0x990 net/core/net_namespace.c:249
>   cleanup_net+0x55e/0x7e0 net/core/net_namespace.c:713
>   process_one_work kernel/workqueue.c:3497 [inline]
>   process_scheduled_works+0xca5/0x1900 kernel/workqueue.c:3580
>   worker_thread+0x8a3/0xda0 kernel/workqueue.c:3661
>   kthread+0x38c/0x480 kernel/kthread.c:436
>   ret_from_fork+0x509/0xb70 arch/x86/kernel/process.c:158
>   ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
>   </TASK>
> 
> Showing all locks held in the system:
> locks held by kworker/u8:0/13: 4, last CPU#0:
>   #2: ffffffff8fc23788 (pernet_ops_rwsem){++++}-{4:4}, at:
> cleanup_net+0xed/0x7e0 net/core/net_namespace.c:684
>   #3: ffffffff8fc32360 (rtnl_mutex){+.+.}-{4:4}, at: ops_exit_rtnl_list
> net/core/net_namespace.c:173 [inline]
>   #3: ffffffff8fc32360 (rtnl_mutex){+.+.}-{4:4}, at:
> ops_undo_list+0x2a4/0x990 net/core/net_namespace.c:249
> locks held by repro.out/75048: 5, on CPU#1:
>   #0: ffffffff8fc32360 (rtnl_mutex){+.+.}-{4:4}, at: __dev_ethtool
> net/ethtool/ioctl.c:3637 [inline]
>   #0: ffffffff8fc32360 (rtnl_mutex){+.+.}-{4:4}, at:
> dev_ethtool+0x38d/0x2870 net/ethtool/ioctl.c:3680
>   #1: ffff888054bf8e98 (&dev->lock){+.+.}-{4:4}, at: netdev_lock
> include/linux/netdevice.h:2885 [inline]
>   #1: ffff888054bf8e98 (&dev->lock){+.+.}-{4:4}, at: netdev_lock_ops
> include/net/netdev_lock.h:42 [inline]
>   #1: ffff888054bf8e98 (&dev->lock){+.+.}-{4:4}, at: __dev_ethtool
> net/ethtool/ioctl.c:3638 [inline]
>   #1: ffff888054bf8e98 (&dev->lock){+.+.}-{4:4}, at:
> dev_ethtool+0x46e/0x2870 net/ethtool/ioctl.c:3680
>   #2: ffff88801bebc2a0 (&root->kernfs_supers_rwsem){++++}-{4:4}, at:
> kernfs_remove_by_name_ns+0x3f/0x140 fs/kernfs/dir.c:1790
>   #3: ffff88801bebc180 (&root->kernfs_rwsem){++++}-{4:4}, at:
> kernfs_remove_by_name_ns+0x4e/0x140 fs/kernfs/dir.c:1791
> 
> Following is the root cause analysis for this issue.  Note that the
> analysis was performed with the assistance of an LLM, and we have tried
> our best to ensure its accuracy.
> 
> The hung-task report triggers because the network-namespace cleanup
> worker sleeps uninterruptibly in ops_exit_rtnl_list() waiting for
> rtnl_mutex, the global routing netlink lock.  Meanwhile, concurrent
> ethtool channel updates on a netdevsim device hold rtnl_mutex while
> tearing down and recreating thousands of sysfs queue entries.
> 
> Since commit d4861fc6be58 ("netdevsim: Add multi-queue support"),
> new_device_store() parses "id port_count num_queues" from sysfs, but
> checks only that id does not exceed INT_MAX.  Unlike rtnl_create_link(),
> which caps transmit and receive queue counts, netdevsim leaves both
> port_count and num_queues unbounded.
> 
> When userspace creates a device with tens of thousands of queues, both
> initial device registration and subsequent channel-count changes in
> nsim_set_channels() run under rtnl_mutex.  Each change adds or removes
> every transmit and receive queue kobject in sysfs without releasing the
> lock.
> 
> Queuing repeated channel updates keeps rtnl_mutex busy for minutes at a
> time, exceeding the default hung-task timeout.  Similarly, an unbounded
> port_count loops in nsim_dev_port_add_all() creating arbitrarily many
> ports under bus and devlink locks.
> 
> As a result, concurrent callers waiting on rtnl_mutex, including network
> namespace teardown in cleanup_net() and routine netlink queries, block
> in uninterruptible sleep and trigger hung-task warnings.
> 
> To fix this issue, we can bound port_count and num_queues in
> new_device_store(), matching rtnl_create_link()'s queue limit while
> still allowing zero ports as used by devlink trap selftests:
> 
> diff --git a/drivers/net/netdevsim/bus.c b/drivers/net/netdevsim/bus.c
> index b792ee10b1c1..39bcca0cd2b9 100644
> --- a/drivers/net/netdevsim/bus.c
> +++ b/drivers/net/netdevsim/bus.c
> @@ -175,6 +175,14 @@ new_device_store(const struct bus_type *bus,
> const char *buf, size_t count)
>    pr_err("Value of \"id\" is too big.\n");
>    return -EINVAL;
>    }
> + if (port_count > NSIM_BUS_DEV_MAX_PORTS) {
> + pr_err("Value of \"port_count\" is too big.\n");
> + return -EINVAL;
> + }
> + if (num_queues < 1 || num_queues > NSIM_BUS_DEV_MAX_QUEUES) {
> + pr_err("Value of \"num_queues\" is out of range.\n");
> + return -EINVAL;
> + }
>    break;
>    default:
>    pr_err("Format for adding new device is \"id port_count num_queues\"
> (uint uint uint).\n");
> diff --git a/drivers/net/netdevsim/netdevsim.h
> b/drivers/net/netdevsim/netdevsim.h
> index fd5599cd3bb9..550681106290 100644
> --- a/drivers/net/netdevsim/netdevsim.h
> +++ b/drivers/net/netdevsim/netdevsim.h
> @@ -474,6 +474,8 @@ int nsim_setup_tc(struct net_device *dev, enum
> tc_setup_type type,
>     void *type_data);
> 
>   #define NSIM_BUS_DEV_MAX_VFS 4
> +#define NSIM_BUS_DEV_MAX_PORTS 256
> +#define NSIM_BUS_DEV_MAX_QUEUES 4096
>   struct nsim_bus_dev {
>    struct device dev;
>    struct list_head list;
Please send a formal patch for this, after reading carefully the process
documentation.

Thanks,

Paolo
