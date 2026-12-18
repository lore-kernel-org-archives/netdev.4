Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609005;
	b=o4kaEyrEdQcr7EM+IBBS5MCvoD9sDtPxgzL96BrIP/iJrZtglI7oe+w0pNwA2WIcN/PG
	 ZZfqp+EyODzKz4kZ3dvgUZQmmod509zmYJsCmUO6A5+GZMjpM1h75dc6OHCppQyfH7tSJ
	 m512Jc6Gorls+kr3Etzt84ICf2dtofoWPxtdGSf92Y756nJ5Xq3Q+vRNmw8YlnppDJ31C
	 F1HyRhb06ZZou09hLQjarAh4aWXU7OS541920gED/D3ePmmEAErm78iikZDhU0gEk8uLh
	 UPCC/zUUb8uFvmgKYzGUnTUo0uvip0A2NfsaX8uY3aNRfXsJZQLFuWBI8xIvHWOE2JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HgDS0IAF55Pqf90oBlx92qvaCMgELmN92XBPq9Sgcg4=;
	b=dqn7XiPUPU9A8N4dcog46F9n3irJ5/1cpt6DWuGWwtckcNfdG4iiARFLD9awyPk4nQk8
	 8HkoNcLnvTwguieOr1hnOV9wyjleU+cypLwzXaAONa8FxK5xhrVEcjyn/J1e5Ue1pJB/N
	 vS7Ag4nwNpg7/re7TCrcpYIJOg9YtR8VkEJx6XKYa48PQgrdFiHvFSAqmdUFFM76JPIB5
	 3x5Ryjmtj/Q4PKlqNZwvHaeZPI80UcJm+4Ry2mEkO2oth0h/zeUFSCBvqpRHVlHjxPPaU
	 5qIArIq23MDimkY+AM4AEfqfs4BrjgbSABLjxvIS6+mrazM1QXcO3dU8GGA8HUpU6Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eOD7D+yj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5C5606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5C5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eOD7D+yj
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5605ae666fcso4701cf.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:50:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609004; cv=none;
        d=google.com; s=arc-20260327;
        b=MdmtDZs9+6m4X70O4SRefz67MQy/sLlOkDvwoNuDOStmHQuP/fOVtED5Avkmih3Lbf
         JyJieAzctLRRgoalXQV4FJP6h/UuU38YS0OxdpvNF4QJee976k7YQ9hw02W+90pDZS7N
         vym4y5LaFFfvV4fkqxicZTbjV7wStX1vReQVcVUzmyncORatQoo/6/lKIqZHADnRQw7h
         vKquw/bDdkJWx/2N8+7mW0gDsYCdA9IxsqwEUVvQsnZARlgN+DWtthNoi/JiEko1Se9b
         uxnCdxWDjPlnwmFs5TKYeaE7JaZOQK4f81gFvASUoJDHGNEYbdUxEznurNOx1nFK9OQf
         P3iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HgDS0IAF55Pqf90oBlx92qvaCMgELmN92XBPq9Sgcg4=;
        fh=u8fejtn1GPZpXBBbIoRKUsQoNHDuZ9b2ZSOTG8+9zNE=;
        b=XaXmUiZ2t6IKumlbtB5IWDbJ2qJHwY6zJHOhRxR9gJnXfQ7K07Q/vNTieWJh83jRfu
         HanZCZjtyFL7PUAo+ZZqQBg1/QmhHPFueFQpZsMYVupRh8EIBL0cNLYwe2CbO5nGStHA
         7We+gIeb9q/P6RV7i3J2iXheeB02n/QA6lhGa5xwidgaz8TveZtb0M5dASWernilJzHF
         yFeo5QI0c2tNDKFxlTGKf0mc3ET3pRqB+VlUxsyoNLEv0mVzyhKGUragJILehAimGLgj
         kW/GHhxvdwEPnkwrxdU/h1UXrl9WBSnGtk5/r5B3hHotdxlzlfkiC8+JQGeR6nek4VN7
         7AMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797609004; x=1798213804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HgDS0IAF55Pqf90oBlx92qvaCMgELmN92XBPq9Sgcg4=;
        b=eOD7D+yjxzSHVb2cuVwfEjTj/zNji7ml/Ra0PCTDvqUAqYI58h2lcv7YMQ2/7dzGCg
         FbQ2rr8Iy5HqdBV2nxvswjWSy+4hR5+GzArEJJn4F/laxzYn3M/cR4la0dxQ/DFnCyr0
         ehOz8TwGbZKd/iQyf/VGV7488ZT0dMmY43SqluVS5pSxq8GrRTFVC0YAIMxwit/ymFBQ
         QKZimahjKkdZS8LIamitr1qsTLl88QwnH38dnfMXn46X3g3FA9w7PB04PhEZXD9SaAGO
         qcRx3iPBv3UjQRg+DiDZCCeh0aDLCQqRHKURJWbXz+DVQleY/2W7xj+qGMnkf+75rNNj
         EKsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609004; x=1798213804;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HgDS0IAF55Pqf90oBlx92qvaCMgELmN92XBPq9Sgcg4=;
        b=GzxJGVk+gLLTcYB5Cn0Y0va0hgqB8SpaMnz0B1ekCKX9neFGr4O59g6kXQx2Gbl8K8
         T1ITNzpjuOOpHQl9IOSwzsKEtQjSuF3QlCbP+VqpJUk44EBQ50/+MCdi2aCDFm/lyK0L
         Gck3/HEGCi+IMHsYRPXvuYSNT0/Ipsz7Uk3fGq/DZx1Ft0TKW8t15FYIuGzGZcIWQerA
         DPBoYW6tHAFwbdOKu4QzmQzSqn1FNkXhFJjqM7T9zq2wDyqSBE5QcKskW4i6ymAX8Ql2
         aAdr6X6DEafQrO1if4ulvBINFYtm6af6obmXwS3ZtJLv7WfcaK2Xm3HFzZaabJ6VSgu7
         ug3A==
X-Forwarded-Encrypted: i=1; AL+hErHOWUQrWQm17W/NT5G/3nndC0ad+rhHZeNH3T/7G+ZbFO+3L7CXLrAH4TC1X7mJreD5l+yXTwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGG23pAUbVXBi5WUmlltd3++Vg1SH0trhXIDRTgc8cvaiXHa/C
	nH5/a1qqiMtPu+Ui1QnNfIj/pbnaBOu8bKQrcC7ln7hwK87/l78VzoyHXZX9VYk9/72IoXxez6s
	DLTaRnDBv4Rq2p2dO75v8J/22AOVmid0cZ/33ovmM
X-Gm-Gg: AZFdTZcU03QC7dq5adHkpS2xUfjcrIRKxYypjIUWPLmo4+qi8L1SOVMJjoTIAqnT5W1
	qv4nAfYnwJ+FCF6gnloUj+HITJbaGe1vrkLAEkn8jXLJUnz9+B99p970iWmy1Feo/oiX7dPIKLV
	NfiJ2QKJ8j9xfoT4rZfeAK/Ld761a4U60stYMaWQJ7YEBu1yghq5SNL0b7e1u29NK35gcaF9LBI
	rLY7vyAdOEJhg9Br+Pnu30qaSHnxioNKu8kv2hSxWAVwJPCxhRXNc4RBSTcj2S/JJ3Za8EExcUO
	enp49Z+TrBCkx3wMad2ZmB0JTmBtzm3t6kQepm7uB4BNr2RGs3UzgcOP9XjJefIqS0re4OZylii
	VMYYtHpuHnKF0CrlCEpynV2EuCbNlQe/FyuG3X716c2tR7RZlQQ7hfstCBgjFa1SWcI/DLTtvHs
	ZQFJ487xe1nwlk79UAp4PALUl03QrHBIaLEypXB5/ubrg5Fw4m
X-Received: by 2002:a05:622a:a958:20b0:560:2608:6114 with SMTP id
 d75a77b69052e-5605abe6b5dmr12618931cf.11.1797609002818; Fri, 18 Dec 2026
 07:50:02 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200128.604488-1-edumazet@kernel.org> <ayUzEhrbTLfB36Ws@google.com>
In-Reply-To: <ayUzEhrbTLfB36Ws@google.com>
From: Neal Cardwell <ncardwell@google.com>
Date: Fri, 18 Dec 2026 10:49:45 -0500
X-Gm-Features: Aa3M54qRb4cwl5ikupvclQOxK-IGInP6r7oVhjK7lzAzjurZRXbFioMpdVDCknI
Message-ID: <CADVnQyk84vvOttthEkTqYxJ1hNxLp1X1KNXeYC3xzHaKNmvfBw@mail.gmail.com>
Subject: Re: [PATCH v2 net] tcp: make tcp_tso_segs() honor sk_gso_max_size
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Manas <manas@hacktron.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:20=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.co=
m> wrote:
>
> On Wed, 16 Dec 2026 21:01:28 +0100, Eric Dumazet wrote:
> > TCP_SKB_CB(skb)->tcp_gso_segs is a 16bit field. This is fine as long
> > as skbs in the write queue are not bigger than GSO_MAX_SIZE, which is
> > 65535 * TCP_MIN_GSO_SIZE: Even if MSS shrinks to its minimal value
> > after the skb was built, tcp_set_skb_tso_segs() can not compute
> > more than 65535 segments.
> >
> > tcp_sendmsg() honors this through tcp_xmit_size_goal(), and
> > tcp_skb_shift() has an explicit check.
> >
> > However, tcp_write_xmit() can call tcp_grow_skb() to grow the skb
> > at the head of the write queue up to cwnd_quota * mss_now bytes,
> > where cwnd_quota is capped by tcp_tso_segs(). The later is only
> > bounded by sk_gso_max_segs: tcp_tso_autosize() returns at least
> > sysctl_tcp_min_tso_segs segments, and ca_ops->tso_segs() can return
> > anything, regardless of sk_gso_max_size.
> >
> > With a big MSS (loopback) and tcp_min_tso_segs set to 10, the head skb
> > can thus grow to 524288 bytes. If MSS is then lowered to 8 bytes
> > (TCP_REPAIR_OPTIONS setting mss_clamp to 48, timestamps and three
> > SACK blocks), tcp_set_skb_tso_segs() computes 65536 segments and
> > stores zero in tcp_gso_segs. The next tcp_write_xmit() then hits
> > BUG_ON(tcp_skb_pcount(skb) <=3D 1) in tcp_tso_should_defer(). [1]
> >
> > All of this can be done from an unprivileged user namespace,
> > tcp_min_tso_segs being a per netns sysctl.
> >
> > Even without the overflow, such skbs exceed the device gso_max_size
> > (or gso_ipv4_max_size) and have to be segmented in software.
> >
> > Fix this in tcp_tso_segs(): lower its result so that
> > tso_segs * mss_now does not exceed sk_gso_max_size, with a floor
> > of one segment. All users of tcp_tso_segs() get the same limit
> > (tcp_grow_skb(), tcp_mss_split_point(), tcp_tso_should_defer(),
> > tcp_xmit_retransmit_queue()), and skbs stay MSS aligned.
> >
> > No divide is added in the fast path: when tcp_tso_autosize() returns
> > bytes / mss_now, bytes was already capped by sk_gso_max_size.
> >
> > Note that sk_gso_max_size is smaller than MSS on loopback with default
> > settings (65536 - MAX_TCP_HEADER - 1, for a 64KB MTU). tcp_tso_segs()
> > now returns 1 there, instead of tcp_min_tso_segs (2): We no longer
> > build two-MSS skbs exceeding gso_ipv4_max_size.
> >
> > Also add a DEBUG_NET_WARN_ON_ONCE() in tcp_set_skb_tso_segs()
> > to catch other offenders.
> >
> > The report came with a reproducer, but does not state how the issue
> > was discovered. I ran the reproducer in a VM (virtme-ng, unmodified
> > kernel, no error injection): without the tcp_tso_segs() change, it
> > triggers the new DEBUG_NET_WARN_ON_ONCE() then the BUG below. With
> > the full patch, the reproducer completes without any splat.
> >
> > [1]
> > kernel BUG at net/ipv4/tcp_output.c:2545!
> > Oops: invalid opcode: 0000 [#1] SMP NOPTI
> > CPU: 5 UID: 1000 PID: 880 Comm: poc Tainted: G        W           7.4.0=
-rc6+ #4797 PREEMPTLAZY
> > RIP: 0010:tcp_write_xmit+0xee2/0x19c0
> > Call Trace:
> >  <TASK>
> >  __tcp_push_pending_frames+0x37/0xd0
> >  do_tcp_setsockopt+0xd8f/0xee0
> >  do_sock_setsockopt+0xc2/0x1c0
> >  __sys_setsockopt+0x8f/0x100
> >  __x64_sys_setsockopt+0x1f/0x30
> >  do_syscall_64+0x91/0x550
> >  entry_SYSCALL_64_after_hwframe+0x76/0x7e
> >  </TASK>
> >
> > Fixes: 8ee602c63520 ("tcp: try to send bigger TSO packets")
> > Reported-by: Manas <manas@hacktron.ai>
> > Signed-off-by: Eric Dumazet <edumazet@kernel.org>
>
> Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>

Reviewed-by: Neal Cardwell <ncardwell@google.com>

Also looks good to the 2 LLMs I asked to review.

Thanks!
neal
