Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796968826;
	b=pBNy8GL2FwsR9tTOmHi7lkqjOHRO40Ha7faQUHL0Fn7Xpjv+Xurlfpc5c5TlvcDTaMBs
	 rihpXz5kYnjz4lg/f4lIbScqYGjeLa1tFnKkytg0GUx+XV1wm37kuOm5xpdOhzH/hEob5
	 QIbFbjVXDdhPlVVkwHVdPFjMHyBCGiW/+V4DSC+JZ6gi+KnGgyIg2rQ56M9o0jkSHkRcb
	 IM6UPWXJT/pITk8chKzOfMFgK96tEVrA1KY01NE1WWlv/08Sqcs6+4j9C80/1AGmALndu
	 QOMh2LZj9tDALddYoee+9d6mS3BAOPLrG03QIhZhS1ZDQxThpGbJba5KKPawox3pODw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=UAmQnbOF25Rq4gFJsLn5RCmIp/yrHnfoPxUY8VYSDfI=;
	b=ZV5hknj0SHOz3AZ8MEA8MPRSgmOhOJ4Cc4JZL1PcdMZw0GcQs34mx3PdLcRE8f7q8d4I
	 9SAFPD2tpNOVgtvtgeQxdyAK7JECFoAYOzX9G2X3ZhX0Oqke5zkDLpBxc9hlDcDQa2Whp
	 ocpnysaElbCx7XKinhPJL4P4l3Yv8pR14zb6PRMZKxO0UdKBP0axvv9QKWWqqehIkU6hC
	 W5xQmI1i58MKTva1H4NML79B+8S0z4aokP4ExoqKTR2jI9g3icAlVz3WI+cl5GZJ9ILH7
	 ePoKlSIsyHD6hP+kZn3C4QDnncdYYp735JhrB2RMvWmJEyAKn78FHLFUG1ib2Co38HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsieX5vn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7618606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 06:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7618606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsieX5vn
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so4809a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:00:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796968824; cv=none;
        d=google.com; s=arc-20260327;
        b=XbQU38vyACkjfROWPrZpLBOA6GoPAf3Z4W30Bo13RJFXFBM42iaLWdjSmMDDuLLfGq
         WluEyi5eWskwtZUCUtfVUa1pKFjsway/to+ycovsSG+E2K+HTZd+I0SCTVkugSk3t7tq
         IdXZgukCTePGJ/xQt8OCu+sTD9aWsKmXWQE0OeUE/hdjWIREpXlbfhkMqWeOsVLDbbit
         CZ2y79wYBva3iHHGIUl5ztGPSiARBA0GQ2klSu8c2g2/kbiJTWcNmPrpudpe/v/dQbl1
         wERUPV4aTiuIlACxAHcQ7+2ug3JCGSeW5Q9R9mtqnzW8NoAyUNVX9nswjc0KWGY7m7mj
         FhCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UAmQnbOF25Rq4gFJsLn5RCmIp/yrHnfoPxUY8VYSDfI=;
        fh=CqiGJN84/QEBveFE3/zouDJDf9L9T0IRcAwsdE4L/xQ=;
        b=JzYuj0E35e+xnUhWNIkvXQOZul/bIgEHjdf0kI+6+cQyPaTjyEuD9QaLLrFEzgRm/r
         fKrDNTCyYNr+7v/ox9SaZak+8ur5WEq7/8MPkZqNp0aj3OIahb3Aruov6SDJX0ApNaWY
         fmG5JO3m135u/lsGhuqXIJcufxgWG7LQcVDlC1sHhUlL0SBXSeHHySECJJE/5MQrwbKm
         mFqAoI1whtFUKBkqcWdRA1UNoF/3UFFy+/6kQgDfyj1HbWTRqBKv6Yav37TZFFkKYVbh
         /U1Yd2YMwO8HKtkJHTcIzFveGF86bRpSdI/ccFm8djgil2AL4T1rmwYH6MqY5ETn+4Dh
         DASA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796968824; x=1797573624; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UAmQnbOF25Rq4gFJsLn5RCmIp/yrHnfoPxUY8VYSDfI=;
        b=MsieX5vnlR9rUBTMRH4pRpCpIZXfADeF2//bWEjAlBNopWTD2oI8uZy47cHfgtLQzg
         8d4XuOLtY5HR+ifowKcqSiWPStJQDNGnfiEhuIa8QXkQGDi1kAPcRsqX0KXIfEoijt6d
         WmJeo3U/zVNsv39ll8S5OCs7gyr6WRrLJtKAp3hE8EoVK6I8DdB3qx75l2m91hPJ+txZ
         CDfEck3W10NWnQ4fX78nqPCt0Ku3nJr8OIUgBCHuHsQ0Waa9737zEB512fB3+VRxDQSA
         a9qjtttJo88S6akYXT+74YP9axowupWFd4M7Ct0w2hnyuid/10A5zsEzBDnOa83W8+hT
         Bz7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968824; x=1797573624;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UAmQnbOF25Rq4gFJsLn5RCmIp/yrHnfoPxUY8VYSDfI=;
        b=mcGpJhkh3OYEa0+Ly+9urB6evVTyu0z0gsunOFww8VLFy6RAlFvNLlA7+3xXNYQmLU
         ZLokip2H8uFNRkJ8DufvSMQdUxKZtQJmsq7O+KFtHEuIXUD0ie58L3AUskbUSMg/Ivov
         xEKh2gAd8VrVabRxEjg2wljGP5isBg7mk3672SaLCNKQMbE1eQtOnGNcXpQ54oN48AUH
         3nngylZRbT/Hf0o5MD/uShrT6wFocFLk1124xs+cRRW+jakcHYjDzvyf8SgR2D/B34C/
         wB9Rsy7D9h6UfMWV+dD1pSm1/sI/3Q84GwS0Wnym2D8PeLt6pUOJHgciCwk8/45OGxDe
         BpOA==
X-Gm-Message-State: AB4q+uEnNkDLG4w4sK9HKlLT/iCubqxMsb3WI3jooa6uMaBJ9G0mEpvi
	VRXR9yIz3u0snMOaEXNaDkbHHNrppm8F4MWCQ5gCfoAjZszjkunh2yXoL6EA3nJbyUTqa0kN8SZ
	9KsnTkeA34MnmFSkBhpa2MzdNBgphdT7nmufSWOrG
X-Gm-Gg: AZFdTZeoX0BWsainXM0tMXVMXK4pA2jty2SBK+68W+LF6PRJzYRrA+gcd5EHz346VvV
	lpaWb9yDW3QE/+gYXNQWM8P1R9rkPj8hk+T7RS0Vqt1qRjlMbgBd8xY6GCsiBykXre9VTewj5iD
	8jMryZ3thxu/kLtfZX+8vkR89lPruFVe6La04io2GBBOZa7RIuexGuT+xapO+vlB5u9clQqpJDT
	tNWwtyrpSgUMrCNy8M6O0Qxdm9Vvki/Vb/Z1o5dGubQie1/X+P5Gfeh4y3Q7tEWPtdcgnQvRJqH
	t3YVWYwgFBPV91Wc8VYDmgt5l5rT+M1u+uLmi0eCtaoB+F90O3R6Eyznk+uLXxCe1bESCguSmnt
	JVfMcHn79jLgwYefX08r7y2vN+r6KXHt6aZeNBoUmsbPHdOl7F7zWXfbCNWRrernk+Ng80Z2N5c
	5sMchcEW85GiI5VbP1Ig==
X-Received: by 2002:a05:6402:cc02:b0:6c1:ea17:60f1 with SMTP id
 4fb4d7f45d1cf-6c22f24a571mr2646a12.17.1796968823585; Thu, 10 Dec 2026
 22:00:23 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <f38ba057d5684bed667334d5880835d9f1335ad3.1796769075.git.tavip@google.com>
 <CAHS8izNJY6_Z1XNc1+FYZZ2goNj7Vo1XA-EZREGS8tD1phbc0A@mail.gmail.com>
In-Reply-To: <CAHS8izNJY6_Z1XNc1+FYZZ2goNj7Vo1XA-EZREGS8tD1phbc0A@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Thu, 10 Dec 2026 22:00:10 -0800
X-Gm-Features: Aa3M54qGys5NgD4nU1JNNRCAIR38lpNjBbLVh2RCNFKNWPMnAR8yjoWbp0NsnLQ
Message-ID: <CAGWr4cQiKyZDzQaOR7epjyWUzSbxEZ3sNUXWAc+C50P7-6cnJg@mail.gmail.com>
Subject: Re: [PATCH net v3 5/8] net: skbuff, skmsg, strparser: reject
 unreadable frags
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 12:52 PM Mina Almasry <almasrymina@google.com> wrote:
>
> AFAICT we need to design something here. AFAIU, if readability varies
> between skb and skb->frag_list member, that means that flow steering
> was reconfigured mid-skb? If so, we could call that an invalid use
> case, and drop ip frags such that skb->unreadable represents all the
> skbs in skb->frag_list. That's one design. We could think of others,
> but I don't think we can walk all of skb->frag_list like this
> everytime we need to check readability.

I agree, a single skb->unreadable invariant for the whole skb->frag_list
seems like a clean design.

Dropping mismatched IP fragments in inet_frag_queue_insert() (4/8) and
rejecting mismatched appends in strp_recv() keeps skb->unreadable
uniform across frag_list, so skb_send_sock_readable() goes away
completely and __skb_send_sock() simplifies to:

    if (unlikely(!skb_frags_readable(skb)) && offset + len > skb_headlen(skb))
        return -EFAULT;

I'll update v4 with this.
