Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099195;
	b=N0HmaaWr3Q7FSipoSiNxCCHuUhc5lozUZ72jSszXQ5j7CMb7ztn80Rfjci8IGIKaTONK
	 ZXMkmRilrdyAK93YP53DnKkbvTJcVO+LmvQ/yMauKBCUjGWNXJfq+g6PLmATeE8Y4vWAS
	 lkO36artyJ+OEZUprzcHDW1153jz2A6gWavUtD6HkOA6YaEt2rJVrMIbztqIe4OM3P0pR
	 FOrtykde2Q9ZG2RQ4t1dttg1CDB8uwx4d9XQ1YmZG0HYWQM0g35KJKGhedho6e5vazkQr
	 aHb422KHH1g6nh08GKIhOO9IA48jQSp1biwuXPbSlO29+fUgm4sPYogfGLWMNVDOsAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099195;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/759ye6M4WdREHLRpoiWLamvBPz9CioOx9fWtrIrGb0=;
	b=Anjx7pRiYKmpBg/c0Oy7IdNZsnFTYr+48G8DkqlMbEggt5TWR4P81AoUkRbAJxosRWJ1
	 xoOYggriE2y4A9COWH2gtPqTGPSSqOpFk5kdoJ07nneuVk4KDFk1u1j15FU9k6UpfoyQ1
	 mDCptWWaUYF3RzpQ2uuXXCa0FzRn721jCHG9ol+jQ8OxB34dvWEWA5Ip3D7aRJSHzrF/J
	 fHxVdXrvh7FXwnRkTcpizG/c+VsmG4QwbhWpQcoF8vQGAZ1xjSwvoFsXeUumDL8plOz5M
	 Jr44O2ptMWBVIEVgruT1RpHSVKrE9qPKoTZFnrX2zIA7jNDENZq/HpyTtZyIODKHkzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Rs/ssgyP";
	arc=none smtp.remote-ip=91.218.175.208
Received: from out-208.mta0.migadu.com (out-208.mta0.migadu.com [91.218.175.208])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59578606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59578606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rs/ssgyP
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iHrZD/Z4obYp4H0d5Karpe3UDuq7g75HvgyNJsclfcY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798099192; v=1; x=1798703992;
 b=Rs/ssgyP2dbbi5EtCcVo6eJnPXI9kHTRrHr3PtjbxXUlyaeFvXsXpoyhf/rvrdxhF6WyF2lr
 h2UVzGnjvpnAo2/ETR5aj+Jeuih5q2X5XURmweqmGqWRrbrLAzGRzHOfqnAPyXKLgVHUk1ToLlV
 dymJaKyZGurZrQ148OXtBcXM=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ea564832952dd737;
	Thu, 24 Dec 2026 07:59:52 +0000
X-Mizu-Trace-ID: ea564832952dd737
X-Migadu-Flow: FLOW_OUT
Message-ID: <2ab3cd52-7a7f-4d6b-803d-a099c064bff5@linux.dev>
Date: Thu, 24 Dec 2026 15:59:44 +0800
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
Subject: Re: [PATCH net] tcp: enable the TCP_TX_DELAY static key before
 locking the socket
To: Wahid Khan <wahidzk0091@gmail.com>, netdev@vger.kernel.org
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com
References: <20261221171904.1152046-1-wahidzk0091@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261221171904.1152046-1-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/22/26 1:19 AM, Wahid Khan wrote:
> From: Abdul Wahid Khan <wahidzk0091@gmail.com>
> 
> do_tcp_setsockopt() calls tcp_enable_tx_delay() with the socket lock
> held, and the first TCP_TX_DELAY user flips tcp_tx_delay_enabled with
> static_branch_enable(), which takes cpus_read_lock(). That records
> sk_lock -> cpu_hotplug_lock.
> 
> On its own that edge is harmless, but when the socket is handed to a
> block driver such as nbd, its lock sits under the block I/O path:
> 
>   fs_reclaim -> q_usage_counter -> elevator_lock -> set->srcu ->
>   cmd->lock -> nsock->tx_lock -> sk_lock-AF_INET6-NBD
> 
> and cgroup_attach_lock() takes cpu_hotplug_lock before
> cgroup_threadgroup_rwsem, while fork takes cgroup_threadgroup_rwsem and
> then allocates (fs_reclaim). Lockdep reports the resulting cycle when a
> vhost worker attaches itself to the owner's cgroups:
> 
>   WARNING: possible circular locking dependency detected
>   vhost-6037/6076 is trying to acquire lock:
>    (cgroup_threadgroup_rwsem){++++}, at: cgroup_attach_task_all
>   but task is already holding lock:
>    (cpu_hotplug_lock){++++}, at: cgroup_attach_lock
>   ...
>   -> #8 (cpu_hotplug_lock){++++}:
>          cpus_read_lock
>          static_key_enable
>          tcp_enable_tx_delay
>          do_tcp_setsockopt
>   -> #7 (sk_lock-AF_INET6-NBD){+.+.}:
>          lock_sock_nested
>          inet_shutdown
>          nbd_mark_nsock_dead
> 


This is a nbd problem: it takes sk_lock in the I/O path while the fd
is still owned by userspace. I don't think we should reshape TCP for
it, and this only removes one edge anyway

Kuniyuki tried to fix it on the nbd side:
https://lore.kernel.org/netdev/20260325063843.1790782-1-kuniyu@google.com/

