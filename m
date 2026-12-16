Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461806;
	b=5FAZcO3fC2QM0f0FayExq8eyyTSvVUr7bXKyPpWhh8g/umyv88WYki3l0yZ85OmbOSKV
	 QqI6K5OcQ6sLAzVyDulIaZpj4YlO5FhCgWGcdKCmDpXlSvjTaMwGjCeo9jMbM62q9SXF6
	 Ks2xGjLS1Ne/fTf7+iLEEJKvyWVmdtVI/E5azPSB7hBTlrNQJrMHrV2+fjMNxMk+hTaFd
	 bYFlXe0MK9YPrLwdComHr14VNAF42hoVhK4OYpH2l6c1lZZ2ZPUcciU+y9IsWmtQtP45x
	 V6Yj7s2ADVC8cbmD6dToRZkLtaJm2rxJisXSrrfc5M9JSbKaROd19sbdkbDoLPD8TJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6LMlGogWVTknKi/MdOXandd1Lo3cUjUuAmue/6cTwlQ=;
	b=FWM7KT0Yj3PEes2VRwaoO1hgmBzO35TpD90Dk0eUhC9ODdfS3N4DzHs0LARKo/mT0KSU
	 iI6VN5fxs1NV8OASdMZhEBOaOC4Kk3hspTwgkz64TpAozHiKVRNnipi7MS+cCgUej5TFu
	 YLZMfXCUpWeaPu2JXSgt/vni7YqM+6h+fOM9WIky7dWajEM9DWRBcToVWK4dgy02iUVEk
	 zml9LrtOMCOLtpuJW35fpS0KNJzjmvGQszCYTO+YQjPRuIaGZBHkLfTj3gCfu9aFQ2vPE
	 4j+wGASwuVYtTzijQKuSXHjr3c15PSGoGkdyUBKhP5SUnchrMyM2s6v3r105Qda9hvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mM8QnJcK;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FCD606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0FCD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mM8QnJcK
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496ff065bcso25417385a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461805; x=1798066605; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6LMlGogWVTknKi/MdOXandd1Lo3cUjUuAmue/6cTwlQ=;
        b=mM8QnJcKa+bGncwTdw4wV7WIvhiC6IC4sms0KjxEgBT/grGPWKru9LXpHuowO3C9xl
         J8PFUpfkLG2H/L6Uohszn0ce9jmakDNgJmkAp7/DKSp9hOg7Mh4IpridpJVpL33OrSNv
         9njcZqEzmYu3HaLmz9XfTCFABzyQGjg0ElAbl1CZZoPlW9hg5r9S6MLjDaQewwhvtAP+
         TPONKROVnUvkI85rmYQcHRlAH/JwVSHmWbXGB6w4UrU5yrWr7kv5qSSA5vtCC+wcC0Ef
         g9/4nM/RYp0j7s+AgO2Vm6IujGXl70W1lLD7AW8YfOxZc2mWXRXG+mGmJJCA6YIpJZ7G
         1TAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461805; x=1798066605;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6LMlGogWVTknKi/MdOXandd1Lo3cUjUuAmue/6cTwlQ=;
        b=klfG1acuzJBs2sZCdHZGQqj/RHrkkZg4ZqgzrzUvMVSa/wAeLgpVF/1EXxN4aLq/oH
         giO/7UEu/6RKP3RyGy94Px2BHjGfb25EovrZeCMneG33PBkXriaZkGGrIJIgsdhZ1Amm
         L4owgfHIVRwzvfHISBr2oAAoxkdN8rUD1dWUrcQQ1VF4w21EOo6FL9C/mhRtZLu0crNR
         xA0QakrR7PF/4P4jJV/ZQ5WYsASiXJrurwyKGX0R8E/vMdEbyEBTtrjyGzkzSQs3HfKS
         vI2bu2NQBIx9DPoafm1nrOpeGOVRXm8QrHe+NhBD5ZCZqPK7dgvmnagdJuRnIODPEqJw
         2aBw==
X-Gm-Message-State: AB4q+uFQbfzHCRE4mg7Gx1Cp5Ed1djJ8nADGt3BiQpeILlpnDWOlB5H8
	rNK37CBYVuB263EPQjCnRcR4v8cbvc0EwznBoPCXbPhf87aOfaMoKjoYETnpHRVB1hNqi0yhoUj
	mPu9Mq9rosg==
X-Received: from qvmz8.prod.google.com ([2002:a0c:e608:0:b0:921:f066:62e1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:400c:b0:93e:c12c:f121
 with SMTP id af79cd13be357-94d48e6a8d6mr746935785a.77.1797461804427; Wed, 16
 Dec 2026 14:56:44 -0800 (PST)
Date: Wed, 16 Dec 2026 17:56:43 -0500
In-Reply-To: <20261216113212.GA1917794@shredder>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261213142444.4623-1-fmancera@suse.de> <20261216113212.GA1917794@shredder>
Message-ID: <willemb.332bb7b19078e@google.com>
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
From: Willem de Bruijn <willemb@google.com>
To: Ido Schimmel <idosch@nvidia.com>, Fernando Fernandez Mancera <fmancera@suse.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org
Content-Type: text/plain; charset="utf-8"

Ido Schimmel wrote:
> On Sun, Dec 13, 2026 at 03:24:05PM +0100, Fernando Fernandez Mancera wrote:
> > The primary goal of this patch series is to enable the compilation of an
> > IPv6-only kernel by decoupling the core networking infrastructure from
> > the IPv4 protocol.
> > 
> > Historically, IPv4 has been intertwined with the generic socket and
> > transport layers. By untangling these dependencies, this series allows
> > systems to be built with CONFIG_IPV4 disabled. This configuration
> > targets strict IPv6-only deployments, constrained environments, and
> > specialized appliances where removing the IPv4 subsystem reduces the
> > network attack surface. To provide some numbers, 0.3% (32) of the
> > released CVEs since 2025 were strictly related to IPv4 code. While the
> > number is low, it is good for users to be able to disable it if they do
> > not depend on it.
> 
> These numbers are not very impressive considering the fact that CVEs are
> assigned very loosely ("the CVE assignment team is overly cautious and
> assign CVE numbers to any bugfix that they identify" [1]).
> 
> There are also runtime mechanisms that users can use to reduce the
> attack surface. For example, dropping ARP/IPv4 packets with XDP/TC/NFT,
> preventing the creation of IPv4 sockets using
> BPF_CGROUP_INET_SOCK_CREATE, disabling user namespaces, etc.
> 
> Were these options considered?
> 
> One could argue that with TC/NFT (but not XDP) the IPv4 GRO code is
> still exposed, but AFAICT CONFIG_IPV4=n doesn't disable it.
> 
> If anything, I think this series is going to weaken the security /
> stability of most systems due to failed automatic backports. See [2] for
> an example of a patch that wasn't even automatically backported to 7.3.y
> because of a trivial conflict.
> 
> [1] https://docs.kernel.org/process/cve.html#process
> [2] https://lore.kernel.org/stable/20261109200127-failed-7.3-7308ef8b4a67@kernel.org/
> 
> > To achieve this, subsystems with hard dependencies on IPv4 were modified
> > to use conditional compilation guards. When CONFIG_IPV4 is disabled, the
> > affected packet manipulation routines and routing hooks evaluate to
> > stubs returning standard error codes. The INDIRECT_CALL_INET macros
> > within the transport layer were adapted to safely bypass IPv4 function
> > pointers without penalizing the dual-stack fast paths. In addition,
> > there has been several code splits for UDP, RAW, ICMP or Ping isolating
> > the IPv4 specific code.
> > 
> > Every Kconfig symbol that gained a new depends on IPV4 was audited
> > against the code it guards, distinguishing genuine hard link-time
> > dependencies from options that were only conservatively gated.  Where a
> > symbol never depended on CONFIG_INET before, depends on IPV4 || !INET is
> > used instead of a bare dependency, so pre-existing CONFIG_INET=n
> > configurations remain buildable as before.
> > 
> > Finally, CONFIG_IPV4 is exposed in Kconfig as an explicit boolean,
> > defaulting to 'y' to preserve existing configurations.
> > 
> > The bloat-o-meter diff and size output for x86_64 with dualstack and
> > IPv6 disabled:
> 
> s/IPv6/IPv4/ ?
> 
> >    text	   data	    bss	    dec	    hex	filename
> > 31608053	8913174	1145484	41666711	27bc897	vmlinux.dual
> > 28809691	8183494	1101724	38094909	245483d	vmlinux.ipv6
> > add/remove: 53/19751 grow/shrink: 65/601 up/down: 740100/-3490467 (-2750367)
> 
> Please provide the output of:
> 
> $ scripts/diffconfig ipv6.config dual.config | grep ' y'
> 
> A fair comparison should only enable in the dual-stack kernel options
> that cannot be disabled today. Otherwise, savings that are not the
> result of this series are attributed to it.
> 
> With:
> 
>  IPV4 n -> y
> +CIPSO y
> +NET_SELFTESTS y
> 
> I see:
> 
> $ size vmlinux.dual vmlinux.ipv6
>    text	   data	    bss	    dec	    hex	filename
> 29297648	8280542	1101868	38680058	24e35fa	vmlinux.dual
> 28972134	8236478	1098092	38306704	2488390	vmlinux.ipv6
> 
> A reduction of less than 1% in size.
> 
> And:
> 
> $ scripts/bloat-o-meter vmlinux.dual vmlinux.ipv6 | head -1
> add/remove: 5/1436 grow/shrink: 30/177 up/down: 50858/-373899 (-323041)
> 
> > Performance testing:
> > 
> > Basic TCP performance validation was conducted using iperf3 on an AMD
> > Ryzen 9 9950X between two bridged virtual machines. These benchmarks
> > verify that there are no obvious performance regressions.
> > 
> > Kernel / Configuration            Traffic Type    Offloads ON     Offloads OFF
> > ==============================================================================
> > net-next (Dual-Stack Baseline)     IPv4            20.8 Gbps       7.22 Gbps
> > net-next (Dual-Stack Baseline)     IPv6            20.4 Gbps       7.55 Gbps
> > net-next (IPv4-Only Baseline)      IPv4            20.9 Gbps       7.86 Gbps
> > Patched (Dual-Stack)               IPv4            21.8 Gbps       7.77 Gbps
> > Patched (Dual-Stack)               IPv6            21.7 Gbps       7.35 Gbps
> > Patched (IPv4-Only)                IPv4            20.9 Gbps       7.91 Gbps
> > Patched (IPv6-Only)                IPv6            21.1 Gbps       8.06 Gbps
> > 
> > Follow-up for this series:
> > 
> > Future work decoupled from this initial series includes expanding
> > Kconfig adaptations across remaining kernel subsystems to support an
> > IPv6-only environment. This includes patches for network bonding modes
> > that assume dual-stack availability and analyze Netfilter nftables
> > expressions and connection tracking to ensure pure IPv6 operations are
> > fully independent.
> 
> CONFIG_IPV4=n doesn't seem to be very usable with this series. No
> firewall / XFRM / NFS / MPTCP / multicast snooping, etc. IOW, even with:
> 
> 104 files changed, 6824 insertions(+), 6331 deletions(-)
> 
> more code movement is expected.
> 
> > The main structural cost of this series is the code movement from
> > splitting IPv4-specific logic into new files, which will make git blame
> > and bisection across the affected files more cumbersome than a purely
> > additive change. Where possible, IPv4-only branches were expressed as
> > runtime IS_ENABLED() checks relying on dead-code elimination rather than
> > ifdef blocks, to keep the preprocessor-guard footprint as small as
> > possible.
> 
> Not only. As I mentioned above, this series will most likely increase
> the number of failed automatic backports, which will reduce the
> stability / security of existing systems.
> 
> Is this series motivated by an actual production use case that cannot be
> addressed otherwise? So far, neither the security nor the size argument
> seems to justify the churn. TBH, it looks like the goal came first and
> the motivation later.

Thanks for asking these questions, Ido. I've had similar concerns.

This is a significant amount of churn and needs a matching utility.
