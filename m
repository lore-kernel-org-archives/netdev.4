Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796939044;
	b=GNvV8C6qf+4iy5EPgu5t9pk2+hFOGRmFLlLjsiTI9TgOsMDgwikDyQTvXsqV9EGzuuBE
	 TKB1O4q2fbE8nswgw9hojVfnYBPa10Epgs91ZmupzTGN6mBWSBA18BUJkRZ3AcxZbMXaw
	 YQ4yhQc+V5A3IGgdwAcp/8vLrCOJR/Xfgu3QOaHHqWF99I1mQIv8pTKIRI3/YkBXCM6/o
	 QvG4WASrDl6R4ERtzyqnbSBzABmAI7S5EebNaD2Lb8gQR42TM2b9Qe3mkLB8YdBez1WfU
	 ja6bKuYA4Sxqs1tbXrf9iMZJhJYht0eaA7Un8KijvAJn+EwUU2R7HirnRkOGJlVcnjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+yrNoC0cTl3e+VcAfu/OBSls8xiy3udAGtEEgvhp4NE=;
	b=iLO6zkqxGHY9Wx5Uqz5DqSZbxvUPUOqnwX4Nzs1ceU/KVsaHRzsJAqZ+BIFsjOnE9z/9
	 4X9WXeux2pcM0jGq+wInFrmhjogdiGnjAujsyKG1FufhOcUUC2hSqCCo+Z+U9dLbs3LtI
	 ShNq7OkmrNJ+t0rY69sgCBFVP36Chqi0RylV/ZndRD/7zwaQMeWIit5UMMPZqzv2DGnou
	 OhO7hPVpa0j8vQP7Puri7TSxyKX7G1Gsq40wjGFd6Re19a29OV8XF/8zOtbhr/dUmkW7z
	 4hNbNgPXqMPhzkb5cyoPJ0e4tJ4bQh0i0kaJnaA3Co3YZdWx33NZ3PuvRDmjcZur3dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="K/GUmr0z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EA6606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14EA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K/GUmr0z
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so1164a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:44:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796939042; cv=none;
        d=google.com; s=arc-20260327;
        b=BlEbhYPbmydqS1XzGj+XA0nmTsX+qJElTGGLR5oUJvofk9V9ayxzUqYeuXBWNHqfnE
         V7p2P4vg9CSTJ9XjF6iZhlCmblgeNHoJKP+7Ks+QU3I2TDTEW1OnPSbUQbMFY/q/vqFh
         AwU8PNEdijua5jaTcDFXCkt2tqhOeBhDPYk+b1d99/c5yuEyg44i+isedS3uKFk3B58J
         IrenatwnB4SDapIOpTQ/eOsbjyFiJoOLI03APVZsbDfLNdL08fWUAVgyuHFJXNZc5t1f
         58EJZKpMoQOKVj4sEcrgB7AvWIUPs9cvgQcsAOFNGIK+fwiUGkPP8HEgcC9kO9XOSkH9
         i1QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+yrNoC0cTl3e+VcAfu/OBSls8xiy3udAGtEEgvhp4NE=;
        fh=O3vGCR4h5Zf5j8x9KZRsuOcLG3H1nJoYpF50yPvIM6Y=;
        b=PB9GEoGa/sv9U9VS9C1+QsyeMA47dYJb2t5F/h+kpvkAC7vuSKS1tAooB7nC7P6d29
         9RvMXTwfYBW31LQjfGeOpSwAk1MwXdtrFQPtAKyUd71Ba05snL90t+/YkRA8nwWCq2CU
         r/tO1YNYvcfaxKzr3mIbGwbwm8KrhIsnHDgWft+O3V3x2kJeYsnHYB5s2JeFGI9m9rIh
         6/+6nnNSQmiyrGumh3aVOBZ1Z6o+J8u61qZ6hCVAbMxIi1OKWhBsJLcw+lgjV9kdARTQ
         EnyECsmgFRvPOgRSUYNUuBrDnDL1imvuc/JJf9QcrlNslMoEd9CEN8U5nbgV2L6/bM2d
         QEXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939042; x=1797543842; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+yrNoC0cTl3e+VcAfu/OBSls8xiy3udAGtEEgvhp4NE=;
        b=K/GUmr0zpJoGX5qJRguafbnuixnq/FwjxXX6u9PWj95/PP3WaC/bCXbp6kKCcIStUU
         UZ7WfVsMTk+xT7WUQSLdPtGE3yJsirFJEdsJTzRC7r4DKEVlGlVPiQcamLT09UpO6mrl
         TVhgkFL/RVngo1G7lJmihyUNdgDSLCzNVQK2q1AkuozvwsGy+96mI0ad2wVCMK90OrfX
         UIN/Hh6EoDXjMjojcvrsDBaSfrBFMgxY3S76JGwS930mG8ZLMk5JC+ljfAhsClLK41IP
         GepdgTwYrByK4ePu9ePz83lsY6sdOqfN/ZDVijLD51Ty4ZO9an2FkeYmyi0L6KS9poEF
         9tKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939042; x=1797543842;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+yrNoC0cTl3e+VcAfu/OBSls8xiy3udAGtEEgvhp4NE=;
        b=ZlVDbx+iz1SnOfxWEN8eqDEL+V4tdA2U4LnJ70Mes96iwpMoX3SK9o2yvDDX8JhBbs
         UqdwG9Dg2HwAnfN8jCXANySgbKzoIgOmCxS+ZEUqe7CIbN+QqkH1wkDrfizC4iLDOgwt
         w5A+A/kHrTk9dH6h2d66K3NOEbmJsqd1N5TiZBrV2usrPEBAh+eL5oi/6Eh/zyc9RSQ8
         gsWPLpAzZSqL5AgdZ2f5Mvwn16VjL8gST94tQw0JgF0eF35zJvW8t11oqoA7BMrsswy+
         Qh4i2fafNsh4IbDDWjDOYXeJ2YVCMrHWwwXq/SZMTjZlFmj+ciazT0pF1dTqMDbMD5QZ
         Yxiw==
X-Forwarded-Encrypted: i=1; AL+hErHkftfINsKcWsu6mr8CRkWdM3BJsrUgPg4hdTBI0fQYuEAms8HBQiQ/b16xMZsRpqKhldnEZHM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtj/FeYwkHzK2pcU/+Uurj7YdlcjqtVmv35M+n7TnmQAg2tMuE
	NFa0u+JP1/qr7UX0EuMMWEQEqstwMAb1WYYEN0Z2C//xxr11hnzD3/xYEVTGJoJYqrytxiaQdTz
	yW2sPJ1xylGhXiA7Q+lsEJW6A/5UyyZYOHzFUqIhb
X-Gm-Gg: AZFdTZcBagYNKqP4wsuhge3siZrtbYOcEH0/hFSU9EPB3NVfQedzcNqxDk32VurmpaC
	gkrH0s9J/pgK409KssSiXNOV/iuASS8tZa6eNb+h34wJKoD1GK39Z0cTJDabsdlaf1ZMNQpBc4t
	UKXo0MCyflsQHjqBJIvc3vf8aErEF7sFjaBqXc1AUrv7yY6TsNYNl3/DyMDaoGe5N6q39wfxZcJ
	he+o1bUsodyWk4hl55X+LIg6DwaODZ3kbMwSpwLJ4A0b3qnzuSqNBGSC7jPtOC10v+NFNVKi2Ec
	Dgo2L3SrcD2pqkt0LZD7oTI9YbmTqCFFLJmssK/30mEwWtTKjQUM5iCBV4uQ9HPTjeBAtl3Oj1p
	BknbDfthkpgb+ssiRkCZULCLerj/lNpxPtepQwmILMHIPVaxIdnhbNF1gyN/BEJ+wxC8RqvF6tl
	0KRW0DnmnML0L5iXjdT9RjKArqTQIw6XuiN0ep0fKLozFupVwpcMhrDbeZbYJe7etQTSDEyg==
X-Received: by 2002:a05:6402:1618:b0:6c0:63a8:dc46 with SMTP id
 4fb4d7f45d1cf-6c1a5622b93mr4339a12.12.1796939042001; Thu, 10 Dec 2026
 13:44:02 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209033521.2368394-1-kuniyu@google.com>
In-Reply-To: <20261209033521.2368394-1-kuniyu@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:43:50 -0800
X-Gm-Features: Aa3M54oA85mRWxTI_4oqxDypkAK6hsA9Jhyk_q_LzTVJ5c3DsWdRbkcr1UhVT9k
Message-ID: <CAHS8izMzDLRtNqLGS-HoN_HojdeR5_O7csgUkrAitfxQ8+aQmg@mail.gmail.com>
Subject: Re: [PATCH v2 net] tcp: Fix MTU probe with zerocopy or devmem skb.
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:35=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google.com=
> wrote:
>
> When tcp_mtu_probe() creates a new MTU probe, it allocates a
> new skb with tcp_stream_alloc_skb() and clones payload to it
> with tcp_clone_payload().
>
> However, it does not clone uarg nor propagate skb->unreadable.
> Also, tcp_clone_payload() compares skb_frag_page() when merging
> adjacent frags, which returns NULL for every net_iov frag.
>
> As a result, SO_EE_ORIGIN_ZEROCOPY notification could be sent
> too early while the new skb references the data, devmem frags
> from different net_iovs could be erroneously merged and corrupt
> the payload, or devmem skb could be read wrongly (e.g. tcpdump),
> triggering the splat below. [0]
>
> Let's propagate uarg and skb->unreadable to MTU probe skb and
> check skb_frag_netmem() in tcp_clone_payload().
>
> Note that tcp_can_coalesce_send_queue_head() now refuses to
> coalesce skbs with different skb_zcopy() pointers since the
> MTU probe skb can hold only a single uarg.
>
> [0]:
> Oops: general protection fault, maybe for address 0xff414336b9cc4098: 000=
0 [#1] SMP NOPTI
> CPU: 214 UID: 0 PID: 16013 Comm: repro_devmem_ud Tainted: G S      7.4.0-=
smp
> Tainted: [S]=3DCPU_OUT_OF_SPEC
> RIP: 0010:memcpy (arch/x86/lib/memcpy_64.S:37)
> Code: cc cc cc cc cc cc cc cc cc cc cc cc cc cc 90 90 90 90 90 90 90 90 9=
0 90 90 90 90 90 90 90 f3 0f 1e fa 66 90 48 89 f8 48 89 d1 <f3> a4 c3 cc cc=
 cc cc 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90
> RSP: 0018:ff65efe9e57b74f8 EFLAGS: 00010206
> RAX: ff414336b9cc4098 RBX: 0000000000000520 RCX: 00000000000004ca
> RDX: 00000000000004ca RSI: 17fbf35600000000 RDI: ff414336b9cc4098
> RBP: 000000000000003c R08: 00000000000004ca R09: ff414336b9cc4098
> R10: 0000000000000562 R11: ffffffffac579060 R12: 00000000000004ca
> R13: ff414336b9cc4098 R14: 0000000000000000 R15: 00000000000004ca
> FS:  000000001aca7400(0000) GS:ff414375c8af2000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 000000001acab000 CR3: 0000004106058001 CR4: 0000000000f71ef0
> PKRU: 55555554
> Call Trace:
>  <TASK>
>  skb_copy_bits (net/core/skbuff.c:3084)
>  tpacket_rcv (net/packet/af_packet.c:2442)
>  dev_queue_xmit_nit (net/core/dev.c:2680)
>  dev_hard_start_xmit (net/core/dev.c:4066)
>  sch_direct_xmit (net/sched/sch_generic.c:411)
>  __dev_queue_xmit (net/core/dev.c:4421)
>  ip6_finish_output2 (include/linux/netdevice.h:3485 include/net/neighbour=
.h:538 include/net/neighbour.h:552 net/ipv6/ip6_output.c:138)
>  ip6_finish_output (net/ipv6/ip6_output.c:?)
>  ip6_output (include/linux/netfilter.h:314)
>  ip6_xmit (include/net/dst.h:472)
>  inet6_csk_xmit (net/ipv6/inet6_connection_sock.c:121)
>  __tcp_transmit_skb (net/ipv4/tcp_output.c:1773)
>  tcp_write_xmit (net/ipv4/tcp_output.c:1790 net/ipv4/tcp_output.c:2863 ne=
t/ipv4/tcp_output.c:3048)
>  __tcp_push_pending_frames (net/ipv4/tcp_output.c:3309)
>  tcp_sendmsg_locked (net/ipv4/tcp.c:1430)
>  tcp_sendmsg (net/ipv4/tcp.c:1467)
>  __sock_sendmsg (net/socket.c:800)
>  ____sys_sendmsg (net/socket.c:2713)
>  ___sys_sendmsg (net/socket.c:2770)
>  __x64_sys_sendmsg (net/socket.c:2802)
>  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.=
c:89)
>  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> RIP: 0033:0x44ce22
> Code: 18 41 8b 93 08 03 00 00 59 5e 48 83 f8 fc 75 1a 83 e2 39 83 fa 08 7=
5 12 e8 1b ff ff ff 0f 1f 00 49 89 ca 48 8b 44 24 20 0f 05 <48> 83 c4 18 c3=
 66 0f 1f 84 00 00 00 00 00 48 83 ec 10 ff 74 24 18
> RSP: 002b:00007ffc4bc96850 EFLAGS: 00000202 ORIG_RAX: 000000000000002e
> RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 000000000044ce22
> RDX: 0000000004000000 RSI: 00007ffc4bc96990 RDI: 0000000000000008
> RBP: 00007ffc4bc96908 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000008
> R13: 0000000000000005 R14: 0000000000003908 R15: 0000000000000004
>  </TASK>
>
> Fixes: bd61848900bf ("net: devmem: Implement TX path")
> Fixes: 736013292e3c ("tcp: let tcp_mtu_probe() build headless packets")
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> ---

Reviewed-by: Mina Almasry <almasrymina@google.com>

The bots will probably complain that checking readability is not
enough, technically we should be checking that the exact mem provider
matches. But this is an improvement.

--=20
Thanks,
Mina
