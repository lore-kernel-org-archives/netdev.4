Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175059;
	b=T8OrM2LFipRTgnIVQqgRypx2eMeVKEr9NEHj+MEVCex084HRfyLwu/lbjocJPFnc9K86
	 3d66GAYFCkv+2O2Th4RhHfNGPdp4EHAbAwYIxQmylbh24DH+Nyd4HPpFgUTqyzNC9z1zM
	 rGoqaBOsyOs2RSPRzZGjYmjj6w8PTIKC53ZcF+HovTVVybxAS8BZZfb2P0vBLrxkH9olH
	 bJAs+h6aIAqgYLYDyoo30v+l3+CBUocfOi/soK/+amFbki193iN9k6lbA/1ulTxGWtVgi
	 H27ZRgHtJHHQtUzax87xC7pUKsuWKWEIuKm6sYuIK6dGvnaakIrpp1kMkO/TRfLr95A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TDrYi/LlhWiarZIGF4gw2Thc5cecLLh62Zg6U+F/dvA=;
	b=yxmONLC39AvT5Kua/kXWn5Vkop8E4xzOdVKQQi32rP/q2asIMvYg74Udlbr7FJjwV5sb
	 r5JdPXxjXEX7OsWPMoNS2z/q8pK5SQJMaEH9Nu5Fud3vOBpa5AOjiAdbA1FR78JR/S91p
	 /CU0WFz36lS4uOIKh2P/9BwAEIVgyAaAzvFcIINWmvM20ZnroQ2ClW4gQXJJUUhX7GfMs
	 IK8Fb6IydQq6vTvanpm1PcWznofdD3HXSSBK9IEYCZLSMvegJl/lG4BpDF1bpxyzKmeSj
	 qZVWQYU3MLchuetnTy+uP3Qk8WIOV0LkJXVW24g/xw5Vg8G+rKm38MDTnmxkvsGgyFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FY8Rp+iU;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDF4606A320
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 05:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DDF4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FY8Rp+iU
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f29820c39fso396247b3a.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798175059; x=1798779859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TDrYi/LlhWiarZIGF4gw2Thc5cecLLh62Zg6U+F/dvA=;
        b=FY8Rp+iUrEJi4GjSgXrOxUeb18wFDh5SI+hOIoailOv6RHl6kUnR+VNc1dcvpLgMiQ
         9IEN70tK8CNGN/5AIwDT4dz3mAFZxjJHOziOmfj6jFr224Ar7BJzmJ7ZU/JmSU7UJ3Xh
         jvdJUOzbUPiUg2ButM+oY1D3U5lLEf8O5mmJux7eNLT7nsVXHcO9FRiLbGzSmxR1OzMz
         +/XswcJ0Wyo29/XpeD285p7Ggy0PzHJLVHO5L3nfFRRsE4/SfKs+CJCkQDUqjS4wPjgZ
         kV+x7KjAr3jCoaBEHIGWNLGfE4lFDjYJ8rcGMQanQYRROKE2CgpFYKBfhrUK3RCQbtIX
         lEdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175059; x=1798779859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TDrYi/LlhWiarZIGF4gw2Thc5cecLLh62Zg6U+F/dvA=;
        b=ipPudEQAsrLRbPd2xJdkLG2xMobr/XhRT3yX/zTKLFWkbuF+zblc7OXyRGp5vznLZB
         TR3W0GbQWrqbWgKAsxSggsD/ejscYF2ImFemPD+NscXdLJMMYhGhhHjvWpotpxaJMq9R
         NuJnxx697C6zSaMfPdD7q2rIMgaVjvJT+anM0+6HWfTyN3IPkx5yMwS8xburee976VsP
         wA6idQmrnPw/AgoUiaV4S2SdDOlcQ3g3HhD6T1ERKC2Oj8EQ5yjQPtNfS4Gv/rfgdzdv
         0+p4R1aIdKYLek4f6WWWT4x1it1voZNnkWAl4+BcqCWt2J2iftvN5kpbJt0CKwmYSIVl
         VmbA==
X-Forwarded-Encrypted: i=1; AL+hErFMzw1nEBgZN17JCKMcG2sOEg8lpKQJ13z1z3CuMf8cIO2gIE2n10eZg8ACXhz7SC4q/R644go=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfPRnc1+SBuOfGZEv7+YMS/BemQtqH5HdKfX6VrEiw06d9q5qp
	W+5/R1QaLG6c+JqNLETd6bejopFtejU/J6AFCtL9nsWELRl/h0mlCCbg
X-Gm-Gg: AZFdTZetxJ/N2E40Cm6dOeIzIXa3l+yQPBNlpe2zSncaY/RUcU6lCcYC8jcFzCFcmwL
	fCYEOYztarrHJHsLrZMxCRZBCwQni3lz2jdjFoEAtqfAjkplDx0ucvEem3XZ5Ltto8Uj0v8CA4K
	FWzD8GPJ5y35zZ7tVgEp6odc85EUPO24rjoYu6Dh5JMJ/w5C0JK8QNGvxolKSNE+kwzvd7ZZVSx
	kAuD/jCcWpGopigcuIhi5woAyKGD1O0i0HE/4iKgVxfi3YvYaVIfLEZ5YvBvUv406xltwGOc3/w
	UmT2LBhzv4ucwTzLtGJtv2uaEssPoItkU0L3LzGlSviDtW5YoDcNh03n+s2p+ijHqhBD24TVMt3
	nVO6dE+HtUQyTA5lWWzsliBZv0uxlzw6mQziByXBelMRBU8y5xQX+a7VWvxMAZ/3s+g9jlz8qbk
	up/jv1+ZsPVbtAmAcFeZ3vtwGw8WaE4dnf9eqXyjTIAcpezjQRCERA7mHi5ZerWNb5D2goFJ3jm
	4MJ69ALPaLhNjl2sUqocA/4KUC/TpFe9IZID2cxZ7mzrec5xmraNWM+pQutmxAne/3vnQtTUyvP
	pIxPHt4xzvBfXUx4O1YXO/suujflElUFjiTVufmUPSEvPvwFLfui4kAj+71xanpHotiYzgri2tX
	4BqkGJxkchI6hUImj3u8ES4rhwA699B9pLoy2slHey6UR1ALLKaHW5uw=
X-Received: by 2002:a05:6a00:3685:b0:8df:9f99:edf2 with SMTP id d2e1a72fcca58-8f274c64f7fmr8494009b3a.16.1798175058510;
        Thu, 24 Dec 2026 21:04:18 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm14170401b3a.30.2026.12.24.21.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:04:18 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH net v4] x25: call sock_orphan() in x25_release() for every socket state
Date: Fri, 25 Dec 2026 14:03:38 +0900
Message-ID: <20261225050338.513-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221145751.1143-1-sid753855@gmail.com>
References: <20261221145751.1143-1-sid753855@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

x25_release() only calls sock_orphan() in the STATE_1/STATE_3/STATE_4
path.  When the socket is in STATE_0, STATE_2 or STATE_5, the function
jumps to out: and skips sock_orphan().  This leaves sk->sk_wq and
sk->sk_socket pointing at the about-to-be-freed socket inode.

After x25_release() returns, any path that still holds a reference to
the sock and later invokes sk->sk_write_space() will dereference the
stale sk->sk_wq pointer, causing a slab-use-after-free in
sock_inode_cache.  One such path is LAPB: lapb_kick() clones skbs
charged to the socket via skb_set_owner_w(), and when the LAPB ack
arrives after close, the clone's destructor (sock_wfree) calls
sk->sk_write_space() -> sock_def_write_space() ->
rcu_dereference(sk->sk_wq) on freed memory.

Move sock_orphan() before the switch statement so it runs
unconditionally for every socket state.

Tested on v7.4.0+ with KASAN enabled.

  BUG: KASAN: slab-use-after-free in sock_def_write_space+0x94/0x120
  Read of size 8 at addr ffff888006960388 by task swapper/0/0
  Call Trace:
   sock_def_write_space+0x94/0x120
   sock_wfree+0x124/0x130
   skb_release_head_state+0xa0/0x1a0
   kfree_skb_reason+0x85/0x1c0
   lapb_frames_acked+0x65/0xd0

This was found with AI assistance.

Fixes: 4becb7ee5b3d ("net/x25: Fix x25_neigh refcnt leak when x25 disconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/x25/af_x25.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index b15046beb6c..eed6969c2b3 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -710,6 +710,7 @@ static int x25_release(struct socket *sock)
 
 	sock_hold(sk);
 	lock_sock(sk);
+	sock_orphan(sk);
 	switch (x25->state) {
 
 		case X25_STATE_0:
@@ -739,7 +740,6 @@ static int x25_release(struct socket *sock)
 			goto out;
 	}
 
-	sock_orphan(sk);
 out:
 	release_sock(sk);
 	sock_put(sk);
-- 
2.53.0

