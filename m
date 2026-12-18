Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595132;
	b=V7g2xnf7kKYTNOCIOS+VEXvBhRF8zI8M1t2xVLHRHsG3R33XGGE/xVjjk03WTNrM66JG
	 LGCrINzxAseMVw5vw7Z/kIE13nmcOSGATKqnOuq8AfFD+BKscahazmQpZfBmkoQ/mF9ok
	 b92wgmX73kKvR/2HoFkj8JsJt9kL0fEvLZOY81aK1qd4WIYo1RNrVBok1bKlumr61e6Ql
	 hbh+DAytqiJTlraDihUkGIWCLIgYSCLi2xTG2grgvA6Dh9zoIdlCvoFsQdwdFJxlLyKRa
	 D3kma7K3eHVdh4apSMinqWSPPPEdOxDybkiz+UWheG/Dde4xOy7bu+uUSjeFi+jEjKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=PS1L7ggr67DreBEtVylfdrzG4E7dmjoYBo4zKpPNQiA=;
	b=cd6slTt4CzVY1nriL+tXEbcCp2uRjVp1vsadFOPgqeh5aBudTY/ewu3HuAKX7/NLB39E
	 YI7TU/1CetbAp5q3QKqIEdRIJJXhrZ3biQ9shnPylPiFW7d3kKJij5smsNybXVcpAxWn4
	 iip2nnPLjYE8m6/OkcO4+YKrFzItiz9uzZhpsjomuOuQc20Sfs0cIgT/7BznH/WXjDcok
	 Zg6bzbg3hj36RbdOYO+DqSrFXtyYLHIWmGM9F0eSAh7EJl/cndS5u0Z0g7PYHXFJFxirc
	 iCmV3jgbJTVwYv3zofjgLU4dbwYQyA0LH5SMtaRc1HzrKtJJNTZBaRygIhqv8WRumhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R49Fk8ae;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4907D606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4907D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R49Fk8ae
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce138f05715so2044177a12.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797595131; x=1798199931; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PS1L7ggr67DreBEtVylfdrzG4E7dmjoYBo4zKpPNQiA=;
        b=R49Fk8ae58YRhm5q3AVJZU1SEE7JKtc+BzW+5ChGMF4lNvol3McCikJJi+AuqA2rwS
         AmbM7AG3xzSzAsoosNWqfRxVzDoBNU2RzlwkKflTOSqcg9yDYs9iINNja2sy18k4iObM
         AIbfWyu/J/FHhiSC4GdkDtbo1wxOv42TcRld/021SgRf6yj1cfQq3Ie/sNbHv2me0nQP
         ai1442pvNGqoWbmNxZCw230HNhGTPs4xqv94JZCklzPSd0Gyg3I65ua2WAVIoDGKPQVc
         uYsbOVSa58+HoivNgoWXcD3j5aVZ6LevQFeszaV5qaC3fGqmuysNVInr1YX0v9FFOPJP
         naAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595131; x=1798199931;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PS1L7ggr67DreBEtVylfdrzG4E7dmjoYBo4zKpPNQiA=;
        b=c1nlb2DeN0km3tWSyxYKmmSx2op4iVnGGmfZL4W7qu3hM0QD7FgN/YV26exK/xO9m7
         CJ4UJt/IdtMswpfFt2n6+rzRz6tvHYX3nUOTpYN9rds6LahaJABppsbsSmuMfjpJzVVU
         BIYddEjw2OQXTP+A+V0JM3JJ2hYdpOC6YLd+bCAafiiR94Viq9UTmt+/IKIle1cycF/8
         Vv++GFvTcVoq/FX/Q4sQuNIcjjxpp/xU2LhlXR3aETIWrhAU1AENOr51DXS9d3jY52Ii
         TMDvw1k7ScBYwM+V44BTM6m9jTUrNR4S9adXcZaO9T70wop5Etp5MgehIk1j9EYAasLH
         MiiQ==
X-Forwarded-Encrypted: i=1; AL+hErFR46A6StIpktOumV5R8yewdxBR5KDRo/HSOTABwhN7ZaTmgdKHtQ6XGjnRfpuhhFf6NZm08P4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVV8xglO4WjxOVC5YWDh/b9bf1DZ83B93JjeDqu37DRET4Oh2j
	7SNGWzd8GAK+6tAiXziCYXyjWgnjF/e07Cim0XFrSCvvc9k+tjZE+hwVo0+MwKUeUD6zPrRETvn
	OxID9aw==
X-Received: from pjto19.prod.google.com ([2002:a17:90a:c713:b0:3b4:1a46:d2f4])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4c82:b0:3b4:1934:721a
 with SMTP id 98e67ed59e1d1-3b98f6cc27bmr1757977a91.60.1797595131377; Fri, 18
 Dec 2026 03:58:51 -0800 (PST)
Date: Fri, 18 Dec 2026 20:58:50 +0900
In-Reply-To: <20261216120404.199298-2-edumazet@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216120404.199298-1-edumazet@kernel.org> <20261216120404.199298-2-edumazet@kernel.org>
Message-ID: <ayUf3KNTdwuklbs7@google.com>
Subject: Re: [PATCH net 1/2] tcp: do not let tcp_data_queue_ofo() drive
 sk_forward_alloc negative
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Neal Cardwell <ncardwell@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	stable@vger.kernel.org, Manas <manas@hacktron.ai>
Content-Type: text/plain; charset="us-ascii"

On Wed, 16 Dec 2026 13:04:03 +0100, Eric Dumazet wrote:
> tcp_data_queue_ofo() reserves memory for the incoming skb with
> tcp_try_rmem_schedule(), but only charges it with skb_set_owner_r()
> at the end of the function.
> 
> In between, skbs from the out of order queue that are covered by
> the new skb are freed. Since sk_mem_uncharge() reclaims eagerly,
> sock_rfree() can give back to the protocol the pages that were
> reserved for the new skb, leaving less than one page
> in sk->sk_forward_alloc.
> 
> Charging the new skb then makes sk->sk_forward_alloc negative.
> 
> A negative sk_forward_alloc then confuses tcp_wmem_schedule(), which
> can return a negative length to tcp_sendmsg_locked(), triggering
> a WARN_ON_ONCE(bytes > INT_MAX) in check_copy_size():
> 
> WARNING: ./include/linux/ucopysize.h:57 at tcp_sendmsg_locked+0x1150/0x13a0
> Call Trace:
>  <TASK>
>  tcp_sendmsg+0x2f/0x50
>  __sys_sendto+0x20f/0x230
>  __x64_sys_sendto+0x24/0x30
>  do_syscall_64+0x91/0x550
>  entry_SYSCALL_64_after_hwframe+0x76/0x7e
> 
> Call sk_forced_mem_schedule() before charging the skb, as done
> in tcp_collapse() in commit 031c403d13e5 ("tcp: do not let
> tcp_collapse() drive sk_forward_alloc negative").
> 
> The report does not state how the issue was discovered. It came with
> a C reproducer using socket filters to drop selected segments, so that
> a retransmit replaces a smaller skb in the out of order queue while
> the host is close to the tcp_mem limit. Running it in a virtme-ng
> guest, on an unmodified kernel and without error injection, showed
> sk_forward_alloc at -17235 in SO_MEMINFO, followed by the warning above.
> 
> With this patch, three runs of the same reproducer showed a positive
> sk_forward_alloc and no warning.
> 
> Fixes: 4890b686f408 ("net: keep sk->sk_forward_alloc as small as possible")
> Cc: stable@vger.kernel.org
> Reported-by: Manas <manas@hacktron.ai>
> Signed-off-by: Eric Dumazet <edumazet@kernel.org>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
