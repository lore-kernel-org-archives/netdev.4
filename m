Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742065;
	b=WyTn8urWflz0M0sTntaKsHuDLgIvt45PLtCdb3PeDoq1AOfMcqAkm9D1z00AYc6PawLB
	 +vip64QaPE7hB4O5DCp7bv5l7cwwXLiLA5ijmejb5m8x6RwGidyjCdqSQapnb3GipWZIB
	 7a+0sXK+EooeaHjGUrN93dDw/kxxYGqk3095UoPx0uwoZrunQo2n79mgVY6/qaPur+B+n
	 lAxT1W55uegfsIMIdPj09JPUYlISdde8lxKoi7HlK4M/6ezMcqum6mWPC9jIgEApAfe+R
	 DXeHMxRb9VDaVU2A/X4kbyQnQsDgXyHLZ8maPbRZ2aLfRUNdAnWdDOwWAHkjmo4j8cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FroxlE0J/WD1xsA4dg+aaPzw22VV/AFjOLXDhL6Uzaw=;
	b=t/hrGHMOYhmSd6DMeTzl/8Ykim6XPWylerTroeYucRl5D/B5oftr8MF2ZpyfPEXBDatX
	 GcfT2CegJUPcIb4k3cdMGZpVzI9qL9gOiBcaiEu6LFVP6tC7oOs2HPj/kP4jdkrZ+AgK8
	 IjStrs56BVWiLr3v+deJKKlxogcfXRRuaAecycd/U54gHch3s7goF3UnpNVyzVa7aMw23
	 g+kJmVLYzxKSJ+2jPhbBG1WjV4RktfeVgvuTgJpOfhrGn1SVcTwLsG/Av/N8NpuSCjV7y
	 zWTYv5xqBl8b38sPFqDd8KSmU1F5Kiihu8gElgVmE4P0GTwwFiW+oSLhMjNZhnImFfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OtUWB3Af;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A02606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 15:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OtUWB3Af
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05c68629cso44934065ad.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 07:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796742064; x=1797346864; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FroxlE0J/WD1xsA4dg+aaPzw22VV/AFjOLXDhL6Uzaw=;
        b=OtUWB3AfQNnQQpMqIP90A0mbbpG9AP4Mephfxd9bHJgzFrp37hqLoLMRQbQM+ysAiM
         dK2TwzR1K6qJnsg0rGNYQN0B4RBe9jjPmqfqUPJoen1aFsnlKOaTwEZME+UqVr6Eewrc
         lT/3vER8AoeiMlUtzHHnkSj8fsCdIF32DM/oCtXSAvwCsC9opfHSn5c1yfdUDlEwaMSc
         A93k0bfscdZbvLgG7PZLgu5Dq56xtu2P4pd+7+woolTH7F0PzuUlMM9fV2DwlAvjZyz2
         BA9d7kUvOQlzKB77eHh9g0wQdX0Dhu3BEGVUwVHFnsEE4955g8WV2LO9rwealxgKUf0K
         8q0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742064; x=1797346864;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FroxlE0J/WD1xsA4dg+aaPzw22VV/AFjOLXDhL6Uzaw=;
        b=RArhv29SdZHPetOjTM6s5BxWfv8f7QkeuJDN9oS5f73TRrZvDS86fJq24GpBQceHLl
         DCvbvv05nZr6SWBpD8DxgECv+c+AGodWuuvnM7exaWUuACmErPh/eeiLr/6M3p5FUXkK
         srZ+3v8bp67HOKcMbS4tyY9aY9fBJlzGBoKvGk+JkobEVxovxneMUTGKeJDt5lYRFJkU
         LvGay1MN1JEaEWTMQthl0miKenvUSqZsmNyurcl4Jsg2fDGjYeCkcFLwPOQF9ulSf3qG
         UwMRi9sbyitKLpY1Ea8ekVuxONyTYMRKfn1+eu668W7b/zkAZ6qyCoESdspNbrOyQJx2
         dblg==
X-Forwarded-Encrypted: i=1; AL+hErFQE2Ypgnh5k/x6wyaULB3UNS4Aq55NWqs9a+e71+27OUqaeVssPn/km7pEumtK9rCbFT5yxjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhx0l6pkLjJr82kULGsGnTstD2OT68b1eY7pQGVrzRA5Qm7M8u
	B9SJ0DzM1pXpA3IyYLENd/P28fRlpU39q9bVgedMJoYKxgt7oT/YjRxL1Ai05rSt8TPP0YCWP37
	DxsyN3g==
X-Received: from pjxg4.prod.google.com ([2002:a17:90a:dac4:b0:3b5:c5d2:eed5])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:5544:b0:3b4:402:b3fa
 with SMTP id 98e67ed59e1d1-3b5e05d618dmr12898946a91.18.1796742064293; Tue, 08
 Dec 2026 07:01:04 -0800 (PST)
Date: Wed, 9 Dec 2026 00:01:03 +0900
In-Reply-To: <20261207231246.3a9e1e26@pumpkin>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207144312.4092480-1-shawnq1@163.com> <20261207231246.3a9e1e26@pumpkin>
Message-ID: <axgbN6alX-9kMkEx@google.com>
Subject: Re: [PATCH] net: sendmmsg should count messages before copyout
From: Kuniyuki Iwashima <kuniyu@google.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Shawn Shao <shawnq1@163.com>, edumazet@kernel.org, pabeni@redhat.com, 
	willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Mon, 07 Dec 2026 23:12:46 +0000, David Laight wrote:
> On Mon,  7 Dec 2026 14:43:12 +0000
> Shawn Shao <shawnq1@163.com> wrote:
> 
> > Hello,
> > 
> > __sys_sendmmsg() increments datagrams only after writing the successful
> > message length back to userspace. If that put_user() faults, the datagram has
> > already been sent but datagrams remains zero, so the syscall returns -EFAULT.
> > The compat and native paths have the same ordering.
> > 
> > Count the message as soon as ___sys_sendmsg() succeeds, before the output
> > writeback. This preserves the sendmmsg() rule that an error is returned only
> > when no datagrams were sent.
> 
> Haven't you just moved the inconsistency?

Right, same with recvmmsg patch.

https://lore.kernel.org/netdev/CAAVpQUAHO8L-9JDcbQmyrddsjrtMsbZj8qdKyK1EbNXRB03R1Q@mail.gmail.com/

---
pw-bot: rejected


> Now a program will believe messages have been sent, but a read-only location
> for the msg_len will contain the wrong data.
> 
> I can't imagine any real program doing anything with -EFAULT other than
> logging a fatal error and exiting - it usually means everything is in a mess.
> It isn't like a partial transfer where reporting success makes sense.
> 
> EFAULT is pretty much like SIGSEGV (at least one Unix I've used defaulted
> to generating SIGSEGV as well - you had to catch it to see the errno value).
> 
> David 
> 
> > 
> > The unprivileged AF_UNIX datagram reproducer places msg_len on a PROT_NONE
> > page. On the unmodified kernel, sendmmsg() returns -1/EFAULT while the peer
> > receives the datagram. With the patch, it returns 1 and the peer still receives
> > the datagram. Writable-output, invalid-input, and invalid-payload controls
> > behave as expected. The patched-kernel harness labels the positive case
> > NOT_OBSERVED and exits nonzero because its assertion expects the bug; the
> > return value and peer receive are the fixed behavior.
> > 
> > The Gist contains the reproducer, initramfs builder, kernel configuration, and
> > baseline/patched console output. The staged initramfs was rebuilt and rerun
> > after fixing its root-directory permissions; the unprivileged reproducer then
> > completed with all controls passing.
> > 
> > HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
> > git tree:       e278a1c710c228a94d5da930ac0404597987c57e
> > source version: Linux 7.4.0-rc5
> > architecture:   x86-64
> > compiler:       gcc 11.4.0, GNU ld 2.38
> > QEMU:           QEMU emulator version 6.2.0
> > 
> > Gist: https://gist.github.com/shaos26/781b3e555e8339484c85860a8d2197ca
> > PoC: https://gist.githubusercontent.com/shaos26/781b3e555e8339484c85860a8d2197ca/raw/26b502efa431555b37c3a9ab1831792a589a46cd/poc.c
> > Console output: https://gist.githubusercontent.com/shaos26/781b3e555e8339484c85860a8d2197ca/raw/ce97447120eba1b60cb22467229bd2e2b5bfc3ac/console-output.txt
> > Kernel config: https://gist.githubusercontent.com/shaos26/781b3e555e8339484c85860a8d2197ca/raw/39b94c93dfe48facdbad39f513506d2df1040007/kernel-config.txt
> > 
> > Thanks,
> > Shawn Shao
> > 
> > Fixes: 228e548e6020 ("net: Add sendmmsg socket system call")
> > Signed-off-by: Shawn Shao <shawnq1@163.com>
> > ---
> > net/socket.c |    3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> > 
> > diff --git a/net/socket.c b/net/socket.c
> > index 08658a9b8065d..d54ebcd525523 100644
> > --- a/net/socket.c
> > +++ b/net/socket.c
> > @@ -2853,6 +2853,7 @@ int __sys_sendmmsg(int fd, struct mmsghdr __user *mmsg, unsigned int vlen,
> >  					     &msg_sys, flags, &used_address, MSG_EOR);
> >  			if (err < 0)
> >  				break;
> > +			++datagrams;
> >  			err = put_user(err, &compat_entry->msg_len);
> >  			++compat_entry;
> >  		} else {
> > @@ -2861,13 +2862,13 @@ int __sys_sendmmsg(int fd, struct mmsghdr __user *mmsg, unsigned int vlen,
> >  					     &msg_sys, flags, &used_address, MSG_EOR);
> >  			if (err < 0)
> >  				break;
> > +			++datagrams;
> >  			err = put_user(err, &entry->msg_len);
> >  			++entry;
> >  		}
> >  
> >  		if (err)
> >  			break;
> > -		++datagrams;
> >  		if (msg_data_left(&msg_sys))
> >  			break;
> >  		cond_resched();
> 
