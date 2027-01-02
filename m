Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798920696;
	b=M51IPS1rGBYzzR67hGdLlKFBGT8/Vm80PUijq48JHh7ZYn94kFeqpk5KsBZUOX66P+nG
	 S6HTH3puAP6BbJQixF2oZTPlkja80axqCmo+96kHReE4+74ZC1NPEhYJ5Bj7oB1m0hojB
	 PuBcPoXG0HjBNmoY+QB1qfaKunTwef4E22/vd70YF/GB592AzoxZFgSDvrR2mwuHWnOCC
	 JE82X1nq8NG9VTJ1uvWH4RKu9sKnvmzvpmg6n1OSABXgB7E2L7XzRz8Re/ORhCjJ61wYY
	 Mqe/qGzGD0TmXOybs+1FiNWhmu8UCwLC/EsoDiaOWN4hCDb+dpp9sR586yhIoJcmvQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798920696;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5QQ5q2nKxKGfhuG3FuearX3EidC7eQYvaL4dTpFqrYs=;
	b=diRn8mtE7fS+S10n0X9vaeR/vVQGO3nA8AMB5WPIeqp6QtQb/k40tN98BWQ2maZI54bv
	 tIWtzMCtPpj8ry/wNZGxxb3Kfs3MUUvHVyKHjQn6FaiiHTfOublqOOUQPgjeSvfMKxwrU
	 vyZB1xBmgGh+BEVW0mGJP/4JJYa7bggJaTV3/8V7MgnokB1qn4bpQISk92iR99KwLDJrh
	 P3Kl1voKjnCJ3ongJyYT6/8s3ZjZV/Fe2MRKzRgwek+svCiWhBavDlApz+KpvfcKxvGRE
	 m9N5+EVKP3TTramCVsIkCOE3vSy5jC0CjatwcC1aUExykWuejGsbJM6eRiwEqNh2rMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaRx7dl5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAC1606A31F;
	Sat,  2 Jan 2027 20:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaRx7dl5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87B661F000C4;
	Sat,  2 Jan 2027 20:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798920695;
	bh=5QQ5q2nKxKGfhuG3FuearX3EidC7eQYvaL4dTpFqrYs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LaRx7dl53Lz1aZdoo9FmHdqXE8gYzDT16qi7m+JmqeRLW1pmwXMomI88PndQ/OkcN
	 AN7mMPxUloYha6euSM5YVggBiJDx/3cxOe216u8IaV7lYD2ShS/YDRgWw5I1o35neC
	 09tMZEuOvuxtB4z8hNFO37RBjEnntTO7ftp0toRYpbkJ4BSgizR1Qse3fIFg9tBpoX
	 /xMm777RXihX5BNqNeJgEvuGmfVf8yV7dCFIE1hRCQD2Vz64qFDbwDMZ4GKlIxhOZp
	 26GsjOehz6IzrGC1rqvfaEXjz4rBYXdrZvkUGwJO5XU0eRzEz1/cR81qJ7c7Bl33Cg
	 18H3ehswdn9Qg==
Date: Sat, 2 Jan 2027 12:11:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, torvalds@linux-foundation.org,
 gregkh@linuxfoundation.org, bhelgaas@google.com, robin.murphy@arm.com,
 saeedm@nvidia.com, leonro@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
Message-ID: <20270102121134.44432d8e@kernel.org>
In-Reply-To: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon,  7 Dec 2026 20:58:46 +0000 Alexei Starovoitov wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> The goal is a more secure kernel. Most bugs in a NIC driver should no
> longer crash the kernel or corrupt its memory.
> 
> bpf_nic is sched_ext for NIC drivers. It is less than 2000 lines of C, it
> is off by default, and it does not change the stack.
> 
> A NIC driver handles input from the network and from the card. A driver in
> C can write to all kernel memory. One wrong pointer in it is a crash or a
> security hole. A BPF program cannot write to kernel memory. It keeps its
> rings and buffers in a BPF arena. So make the driver a BPF program:

I haven't kept up with BPF, is "BPF program cannot write to kernel
memory" still just based on the verifier or (inconceivably?) there's
some true address space isolation in place?

Because one can do formal verification of "vibe code what you need"
(VCWYN) OOT drivers with no kernel changes. What else of the BPF
ecosystem are we leveraging here? OOT driver modules are already well
understood, this feels like "rewrite X in BPF" much more than anything
BPF tackled previously. See more on BPF vs OOT at the end..

> The kernel copies a small frame into an skb. It lends a large one: the skb
> has a copy of the headers, and its frags point into the arena. The driver
> posts a spare buffer in place of a lent one. If the spare is still lent,
> the kernel copies the frame. So a slow reader never stops a queue.
> 
> There is no page_pool, because it assumes a driver without bugs. Such a
> driver has to return each page exactly once. One put too many is a use
> after free, and one too few is a leak. In bpf_nic only the kernel takes and
> drops references to pages. So the whole class of bugs with a wrong refcount
> is gone.
> 
> The IOMMU solves another class of bugs: the driver gives a buffer back to
> the kernel, but the card writes to it later. With a driver in C the buffer
> can have a new owner by then, and the kernel crashes. bpf_nic holds a page
> as long as the card can reach it. Late DMA lands in the arena, or is a
> fault in the IOMMU.
> 
> The kernel cancels an op that loops for too long, or that touches a page of
> the arena that is not allocated. When an op is cancelled or returns an
> error:
> 
>   carrier off -> stop the driver -> reset the card -> start the driver
> 
> An update of the bpf_link takes the same path with a new driver. On a 400G
> card under load, traffic stops for 0.8 seconds when the mlx5 driver is
> updated. TCP connections survive, and there is nothing to configure again.

True, but to be clear (for people who aren't experienced) - the "reload
in 0.8sec" should only be read as "we can recover after attack in
0.8sec". Blackholing traffic for 1 sec to apply a patch is impractical.
No serious application owner will ever accept that for their workload.

Current in-kernel drivers can be live-patched with no impact whatsoever.

> This is the difference to rmmod and insmod of mlx5_core. For the networking
> stack the netdev never goes away:
> 
>                            rmmod + insmod       update of a driver in BPF
>                            --------------       -------------------------
>   netdev                   removed, new one     stays, bpf_nic owns it
>   addresses, routes        gone                 stay
>   qdiscs, tc, bond ports   gone                 stay
>   cached routes of TCP     dead                 stay valid
>   driver                   replaced             replaced, with its arena
>   card                     reset                reset
> 
> The state of a TCP connection is in the socket: sequence numbers, timers and
> all data that the peer has not acknowledged. The driver has none of it. The
> socket finds its way out by a cached route, and that points to the netdev,
> not to the driver. So for TCP an update is a short loss of packets:
> 
>   carrier off -> frames are lost -> carrier on -> TCP retransmits
> 
> Frames that were received, but not read yet, stay valid too. The skb holds
> the pages of the old arena.
> 
> rmmod does not wait for the users of a netdev. It unregisters the netdev
> while sockets still send through it. They have no route until user space
> has configured the new netdev.

Not all problems have to be solved in the kernel. Keeping netdev around
across crashes is a terrible design. LLMs point out how it goes wrong
100 times a day during driver patch review. If you have to reinit, just
unregister the netdev. The device may come up with different
capabilities afterwards and you'll find yourself in partial failures
and loss of config.

Any user space worth a dime will reliably rebuild the state. Worrying
about netdev going away feels very pre-systemd.

It's not worth risking partial loss of configuration. Much better to
assert from the start that upper layers must reliably and quickly deal
with clean removal and recovery. 

> The verifier checks the new driver while the old one still runs. If the new
> one does not start, the old one runs again.
> 
> Each driver is built into a binary of its own:
> 
>   bpf_nic_igb 0000:01:00.0        # take the card from the driver in C
>   bpf_nic_igb.fixed 0000:01:00.0  # load the fixed driver
>   bpf_nic_igb 0000:01:00.0 off    # give the card back

Oh, that looks like a livepatch use case after all?

> The driver is trusted not to be malicious. Loading one takes CAP_BPF,
> CAP_PERFMON and CAP_SYS_RAWIO. Some bugs are not contained:
> 
> - A driver that drops or damages frames. The kernel does not notice.
> - A driver that posts a buffer while it is lent. The card then overwrites
>   payload that the stack has already checked or authenticated, and a user
>   can read frames of other sockets.
> - PCIe errors that the platform makes fatal.
> - Bugs in bpf_nic itself, less than 2000 lines of C.
> 
> The goal is to have bpf_nic and the drivers in BPF in the tree. A driver in
> the tree can also be built into vmlinux, as a light skeleton. Then no extra
> tools or binaries are necessary to run it. That is a follow-up. bpf_nic
> replaces no driver in C.

Carrying the BPF drivers upstream in the age of VCWYN seems.. fanciful?
to me. Could you explain why would we be doing this to ourselves?
Obviously no human will review this code. So let's spare yourself
the ML traffic and inference cost to Sashiko(s)?

Prior net BPF projects (TC, XDP, TCP CC) seem to suggest that
the development of the BPF extensions is completely independent 
of the kernel release cycle, and people who work on those projects
pay minimal attention to upstream if at all.

In fact, why tie yourself to the kernel development cycles with
the bpf_net shim and not load it as part of the rollout as well?

> The series is for bpf-next, since it depends on the recent improvements of
> the verifier. It will be a separate pull request in the merge window.
> 
> Questions and answers:
> 
>   Is the problem real?     In two years about 2100 fixes went into
>                            drivers/net/ethernet. More than 400 of them
>                            mention a crash, memory corruption or a hang.
> 
>   Does it get in the way   No. It has its own directory and its own
>   of anyone?               option in Kconfig, and replaces nothing.
> 
>   Why not Rust?            It is not one or the other. Safe Rust prevents
>                            most memory bugs, but a panic still takes the
>                            kernel down, and Rust does not stop an endless
>                            loop or a wrong DMA address. Soon Rust will
>                            compile to BPF, that is work in progress. Then
>                            a driver in Rust gets both.
> 
>   Why not VFIO?            It takes the card away from the stack. Here the
>                            sockets, TCP and all tools stay.

This is commonly solved with tun, so the question is really why not
VFIO+tun.

>   Why not reload a         After an oops a module cannot be reloaded. And
>   module?                  a reload removes the netdev.
> 
>   Will vendors ship        A driver has to be GPL, the verifier refuses
>   blobs?                   others.

Most if not all OOT drivers are GPL AFAIK. The GPL distinction is
irrelevant IMO. The practical problem is cross validation of OOT
drivers with gazillion downstream-patched kernels. BPF solves this, 
so let's accept that it will make shipping OOT drivers much easier 
(for vendors or anyone else).

>   Will vendors leave       The ops are not UAPI. A driver out of the tree
>   the tree?                can break in any release.

As you (probably?) know netdev is rather opinionated about drivers
adding arbitrary uAPI. Refer to the fight about fwctl/DoCA
integration. You haven't addressed the fact that the new driver 
is extremely friendly for creating uAPI, both on control path
and datapath.

Overall, I like the added security, bpf_nic needs some changes,
the OOT/uAPI weakening seems very bad and according to your
description unintentional. It needs to be answered.
