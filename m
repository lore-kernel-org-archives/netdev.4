Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024482;
	b=zEdYXPcvYC3QrD5Ay9uv6WgnDEADHpiwcGameIOLgcv+JXKSspM1ZFn//VKX/jK9p/W0
	 w5PZEFTlcI7DSM3i7JuIHz+kPUPFO7tC4R2I0ayINDig39zCUaSoh9ZtvacZe4jylfqTq
	 yTqYIZR76kQCESHDy86nHabRgr7oDMH0rpIuDsWZyJUaiNoBogazpz2ZeyXSEFmTH76KP
	 OjKNCcO7onAw26z0doth4sP83fC/f5HZLqrxsczSa7x4MCzvCxOXB9sYaqboJYsMQKcNV
	 Fj6CVra8tN/AuhH8TsM/T/TtjIby4hGmzPDMJV/RWBC1X5IKXpo7E5TiZefcUyES2fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KxUdJkuhI2mf/9HAHBmPmHPLPybnOK6hIByAckVafR8=;
	b=OiVXNOHcXX/35BpS1/GwxgjeOssPUH2IufXo/JTGI4V/dnHWW97wbTkmrEZCc4saKfpl
	 B6ruGMp4719HJkjxyiZCLiX/A1pKxHyx3yTdILFur8+tqoEV0bT51Zfh18KGM8sIsZLbd
	 uFB6jQK2RKSeMoV2Ha0tinHgil8+JhnzFfR3NI/XQeH+MBH9jgYjTDwoZTEaeudpasP8O
	 7UkQMPkbJqn5y/5RPk6Jj3UdfKEhKrl8Le+XVi9S3kVLwON6aYR7F2mXFk7V72remAlCZ
	 60nli+A0wgKQ5Xuo7E1LRCE9RzRkBZycw/1Bsgc7GDZTQeVVSzesVaKfp/dW8xMToYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mc4vQK4Y;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4701F606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4701F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mc4vQK4Y
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923d6121736so28963196d6.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797024481; x=1797629281; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxUdJkuhI2mf/9HAHBmPmHPLPybnOK6hIByAckVafR8=;
        b=Mc4vQK4YYbGhlyyE8g/pCD/OWwjtJ40fkFT35oGpu4cWUm8Bmm67w4W5DXIBI0hXXa
         lzX0eB6xgUOG/r4sQlqGqHwiechMZF/T/HB4EyU+3R5EKMYkJv3vlnDM+KeRw65l9Nqn
         of8PUAN8+0K1o8t40lVJhXsJqpgQUiSTtAkTSfbPfPwiB+Hn6uO2ZYbf8URTc5VZKrSj
         CvJxwN/5m4zauiCb9Bc7b5ahg3QHdv4buQmetrFSS8SSEipkfKhCt4W07eKpLRBWnpwo
         RW84icoNRuF3n3UyAs1l+mCcpqFmQp8rn/JNjtBXq1i8BPtHPP9T7R0y0z8ZGU1d53Um
         R/Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024481; x=1797629281;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxUdJkuhI2mf/9HAHBmPmHPLPybnOK6hIByAckVafR8=;
        b=Trzq+/ELcBIx5rWpeQPgEgXueK3YFQqnjwkwRoCwbq0Shrpj85XPteI0MP8OsAYF75
         3PPhNxboj/v8m1t4bpQhmjCTHbrDZrL611VyLOtwuNc5GeKjKD+lSVDDDXgZ+iRTO/HD
         DzJgIrS03RHfBp6PZx333OVL8zvLSXZDmWo6Jb1OT2JONxygpWh/+UUb0TfJQ47aFONQ
         foABxGT1Ilxy+uPdaWUIEEAscVfsUD/TbSj79wyN3meDcjnc281YjImTdOp4Zfwen8OZ
         +ZMnQeh+NcWkw6Zfjvdo0iabQkfNMOTFalLqYiULVFKeNdyEYj4eR/yHpqVMen8goBN9
         ihpw==
X-Forwarded-Encrypted: i=1; AL+hErFKMSCvWboWk9OpVRrQsrPKadtqEzwyQDMUmPVmzv3NBByKqjuZNh7RcBZpOV5oC8IsMQv+jlk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjUWpJeHgmUosY2/H/prKVEiaGqisMJN+BxJMPbDrztMgIs9nh
	YtPcXWM/N1Au8XA6WN7TbtkZr3TCHNpwai9ml8BWAblxhdP7jJDHTOiExM9MACo+0n08ef9DF7k
	sOoq4FIXQWg==
X-Received: from qvcrj21.prod.google.com ([2002:a05:6214:63d5:b0:921:7ecf:e8a1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:570e:b0:921:dcec:6561
 with SMTP id 6a1803df08f44-923e57491e9mr56238156d6.34.1797024480990; Fri, 11
 Dec 2026 13:28:00 -0800 (PST)
Date: Fri, 11 Dec 2026 16:27:59 -0500
In-Reply-To: <20261209-gro-tc-meta-v1-1-06e53a77c4ae@certik.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209-gro-tc-meta-v1-1-06e53a77c4ae@certik.com>
Message-ID: <willemb.378fa3ace689f@google.com>
Subject: Re: [PATCH net] net: gro: preserve TC CT and MRU metadata
From: Willem de Bruijn <willemb@google.com>
To: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, jhs@mojatatu.com, 
	jiri@resnulli.us
Content-Type: text/plain; charset="utf-8"

Dickson Wu via B4 Relay wrote:
> From: Dickson Wu <dickson.wu@certik.com>
> 
> GRO and traffic control share skb->cb. The change that added
> qdisc_skb_cb.pkt_segs placed tc_skb_cb.mru at bytes 38-39, where GRO
> stores inner_network_offset. It also moved the post_ct bits into byte
> 30, where GRO stores flow and checksum flags. The CT bits already
> overlapped GRO state before that change; it altered which GRO bits
> they alias.
> 
> An encapsulated packet can leave GRO with a nonzero inner offset. If
> it reaches a root qdisc without a TC miniq reset, a mirred redirect
> can treat that offset as a fragment MRU while act_ct is registered.
> This drops encapsulated traffic. A burst can emit skb_warn_bad_offload
> and panic with panic_on_warn=1. A non-NAT CT chain miss can also copy
> a false DNAT bit into tc_skb_ext.
> 
> Move GRO's network offsets into the old proto/pad space, its flags to
> bytes 40-43, and proto to bytes 44-45. Reserve bytes 28-31 and 36-39
> for TC metadata. Keep the leading GRO union 16 bytes on 32-bit builds
> and assert the offsets at build time. GRO normal, held and elided paths
> then leave valid TC status, zone and MRU untouched, without adding
> stores at the stack handoff.
> 
> Preserving byte 30 also preserves NAT result bits across a redirect
> through another device's GRO. A later non-NAT ct action must not
> inherit NAT history from that previous TC pass. Clear the SNAT and
> DNAT results at the start of each miniq pass, alongside post_ct and
> MRU, and when ct clear discards conntrack state. Keep NAT results
> set earlier in the same classifier pass, including across goto chains.
> Do not reset them at the GRO handoff: they can still be valid for a
> root qdisc before a new TC pass begins.
> 
> A RED qevent shared block can run ct outside a miniq pass. Reset
> post_ct and NAT results when that qevent starts classification, so
> NAT history from an earlier pass cannot enter its chain-miss extension.
> Keep MRU: CT defragmentation can set it before a BPF redirect reaches
> RED, and a later mirred action still needs it for fragmentation.
> Actions within that qevent pass can still set fresh CT metadata.
> 
> An unprivileged user with a user namespace can construct the veth and
> qdisc chain that triggers the packet loss when act_ct is registered.
> A reproducer is available on request.
> 
> Fixes: b2a38f6df9da ("net_sched: make room for (struct qdisc_skb_cb)->pkt_segs")
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>

Thanks for the patch, Dickson.

This happened to be the same fix at roughly the same time as [1].

That version has an extra defensive condition and selftest, took
that instead.

https://patchwork.kernel.org/project/netdevbpf/list/?series=1233328
