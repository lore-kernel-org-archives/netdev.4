Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656739;
	b=Zmh2By6CEJ9JdqC84bdwov1oByrB0NCq308Pwg8IqFBus9UCKwaP8sdh0/p7VPse7RxK
	 iyPGlBimDJl/XAebvAVKu93PGENX7cA8RUxx5SxbwjDAkHUbxLLa9BqIdcfamNYCnc08U
	 RZlOuMIVqsQPxECQ6hZgtAllZWNt8rIG6jXRJjKdQeejmPWbdf1evqSGb7oH8Sro5k8vc
	 8R1wdi8wwBewA52n2VWiuwdVI38h2OMkf3024DZ4JLlyXaKRvlgr0El0DfKK9H8J5iy6E
	 KT15xwCfOO9iFxX/U6SB4YBkViiRkYitp757qRGBLZGJiQ9IUBB98AJsH19iPnZcICA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=DJFtQigfcDxVakDAI8GVL7SQVQqj97MmZ/auGcf1k0U=;
	b=Lkt9iiqNreaRycXUlGoX/JOSIL2HUNLlpbZVfh+K69fXqmAbQGI9pMGUPYJU/0PLM02w
	 VRTCSCvWDja/UzfLYcSlhCAcwSXButBFEQujf17KzQPz5yoPb2lFHiIYQPXS3zCU2o8Ei
	 t4S1qWKJKM3wLmX2zaySLFePsOhBSuWmeBrS6+m4QuD0yT7lNYTTTgCDHL/RLQT4lNk+o
	 pM0nl0yBwPy8EqHZeA68OCDmACeIqIEH5wEYf3Db2Lsf6mYMGK3Mq6sHtb5/JuIUnZeFR
	 45Uhyl5e8sHb11DtR2tdECojER6OflAeFX3C20Dg1FKKVRxcedIGuwGlhcD9TFLojNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mNBQ0BoH;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B9A606A681
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 15:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B9A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mNBQ0BoH
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso4665252a91.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 07:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796656736; x=1797261536; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DJFtQigfcDxVakDAI8GVL7SQVQqj97MmZ/auGcf1k0U=;
        b=mNBQ0BoHXpGznoeivyuQdfK0et0nHFoE6cQNBXFXz6feDhiwBgL+SDc/ce93D946mH
         CZnZW+a+PSraOQZg5ScUfkiOXC4M3/IkgfO/x2Ccpmw+zWZz+vbPyxxtpfoY52sw3r5y
         QKETr4xAF8V8nN0XxOCPqzujNjirXSTLx4orQCW+HtoQQsEYYg5kfSDDH1gNjs6aV9mL
         f6pIIHTR7AV8MAfOJYQ6bsHRyBeeSb9clWZ+DeuYkFp/AK1/kyau9LrG9z+kCqe15x/e
         unrsNhYjKVU5gu29+JQmCOaD8XAvxQ6AaR0ESdzWKqZxSbOKxoeaWIJQIANB1fORJbpk
         IrjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656736; x=1797261536;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DJFtQigfcDxVakDAI8GVL7SQVQqj97MmZ/auGcf1k0U=;
        b=LpGXQKw2rB5oW128C+/4OE9xXhqmu3YnGg3aCIzdyjc4DGP6neCQi+dbLKhiKooFNA
         CMpIE3Me/KaFwEMqeK7vvFSXACYDeTZGYtd6UKRzF6RpLfMPMEez+PsD5uRaRlc2jcZ9
         cQZdsAXDnIygcM1nZClXJp+4kkbUOnEvL7n4b0QgL9eywiIB4M9NZpeWLH6/HxQBINq1
         xd8w0riRSv+Br3vpS4jSW9dA60tYQbh7E+xtm1xpAgdahfC8V6OWhUxzCNBaeBdvCYQi
         AuPSi6fAQ4+vZF2X7xPeKV9xCxqxTonYlWnlg1FRBYLOBh4q+WkvNLYf8Zd9wazTI1bW
         ZP3w==
X-Forwarded-Encrypted: i=1; AL+hErEBmD+/q3MPzDB3caRi3O1tW0dAjMY91+DAE/xy7DGluarkyqCfuqrpSXxg4Bzzi47z3B4o2F0=@vger.kernel.org
X-Gm-Message-State: AB4q+uERXgzV10YA7/swivhdkPj9GtirtArOkyaS1FbTGZqIPzf0CZMv
	8D1LDsSpWRtYi817JXi+8NO3uEHw5pAy9UPSj1TtzgwPwAK+OoVVvZpofkWoN3kGqJv0CO+13iw
	ZEpJSlA==
X-Received: from pgip2.prod.google.com ([2002:a63:c142:0:b0:ce1:1f90:52de])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:5108:b0:3b5:7d1d:8842
 with SMTP id 98e67ed59e1d1-3b5e069479emr10817863a91.40.1796656736373; Mon, 07
 Dec 2026 07:18:56 -0800 (PST)
Date: Tue, 8 Dec 2026 00:18:55 +0900
In-Reply-To: <20261204054709.1889367-1-zhangjiayi1014@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204054709.1889367-1-zhangjiayi1014@gmail.com>
Message-ID: <axbNzUDwoU-I5INc@google.com>
Subject: Re: [PATCH net-next v2] net: use RCU_INIT_POINTER() to clear
 sk->sk_wq in sock_orphan()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	syzbot+c2e012bd497ee37068b0@syzkaller.appspotmail.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="us-ascii"

On Fri, 04 Dec 2026 05:47:09 +0000, Jiayi Zhang wrote:
> sk->sk_wq is an RCU pointer: sock_graft() sets it with
> rcu_assign_pointer() and readers such as unix_write_space() load it with
> rcu_dereference(), possibly while the socket is being closed. When an
> AF_UNIX socket is closed while its peer frees skbs charged to it,
> sock_orphan() clears the pointer with a plain store and KCSAN reports
> (found by syzbot):
> 
>   BUG: KCSAN: data-race in unix_release_sock / unix_write_space
> 
>   read (marked) to 0xffff888137738100 of 8 bytes by task 20918 on cpu 0:
>    unix_write_space+0xa6/0x170 net/unix/af_unix.c:603
>    sock_wfree+0x282/0x400 net/core/sock.c:2749
>    unix_wfree+0x1d/0x30 net/unix/af_unix.c:2019
>    skb_release_head_state+0x27b/0x280 net/core/skbuff.c:1167
>    skb_release_all net/core/skbuff.c:1187 [inline]
>    __kfree_skb+0x18/0x180 net/core/skbuff.c:1203
>    sk_skb_reason_drop+0xd6/0x270 net/core/skbuff.c:1242
>    kfree_skb_reason include/linux/skbuff.h:1330 [inline]
>    unix_release_sock+0x66f/0x790 net/unix/af_unix.c:759
> 
>   write to 0xffff888137738100 of 8 bytes by task 20919 on cpu 1:
>    sock_orphan include/net/sock.h:2145 [inline]
>    unix_release_sock+0x238/0x790 net/unix/af_unix.c:711
> 
> The race has no functional effect. Readers handle a NULL sk_wq
> (skwq_has_sleeper() and sock_wake_async() check for it), and a reader
> that still sees the old pointer is safe because the socket_wq is part
> of the socket inode, which is freed after an RCU grace period. The
> plain store still lets the compiler tear it, and KCSAN reports it.
> 
> Clear the pointer with RCU_INIT_POINTER(), which stores it with
> WRITE_ONCE(), as sk_clone() and sock_init_data_uid() already do.
> 
> Fixes: 43815482370c ("net: sock_def_readable() and friends RCU conversion")
> Link: https://syzkaller.appspot.com/bug?extid=c2e012bd497ee37068b0
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
> ---
> v2:
> - Replace Reported-by:/Closes: with Link:.

IMO, rather v1 tags were correct.

Reported-by: syzbot+c2e012bd497ee37068b0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c2e012bd497ee37068b0

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>


> The syzbot bug also covers
>   another pair of accesses (below) that this patch does not change, so
>   the patch should not close it (Sashiko review of v1).
> v1: https://lore.kernel.org/all/20261202180315.4144359-1-zhangjiayi1014@gmail.com/
> 
> The syzbot report is in syzbot's moderation queue and was not sent to
> the lists; the Link: shows it.
> 
> Tested in QEMU with a test program that closes both ends of AF_UNIX
> socket pairs at the same time after queueing messages (KCSAN report
> filter set to these functions): without the patch 5 of 5 instances
> reported this race on sk->sk_wq within 10 minutes; with the patch none
> of 5 did. The net selftests were not run.
> 
> With the patch, 3 of the 5 instances reported another pair of accesses
> under the same title: sock_set_flag(sk, SOCK_DEAD) in sock_orphan(),
> a non-atomic __set_bit() on sk->sk_flags, against the test of
> SOCK_FASYNC in sk_wake_async_rcu(). syzbot shows that pair in 3 of the
> 35 crashes of this bug; the other 32 are the sk->sk_wq race fixed here.
> This patch does not change it.
> 
> mptcp has the same plain store of sk_wq in net/mptcp/protocol.c; that
> would be a separate patch.
> 
> AI tools assisted with the analysis, the code and the changelog.
> 
>  include/net/sock.h |    2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/net/sock.h b/include/net/sock.h
> index de23cdc..b26e8e3 100644
> --- a/include/net/sock.h
> +++ b/include/net/sock.h
> @@ -2143,7 +2143,7 @@ static inline void sock_orphan(struct sock *sk)
>  	write_lock_bh(&sk->sk_callback_lock);
>  	sock_set_flag(sk, SOCK_DEAD);
>  	sk_set_socket(sk, NULL);
> -	sk->sk_wq  = NULL;
> +	RCU_INIT_POINTER(sk->sk_wq, NULL);
>  	write_unlock_bh(&sk->sk_callback_lock);
>  }
>  
> -- 
> 2.53.0
> 
