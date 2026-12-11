Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958875;
	b=zhn4NGPQYJcmdKQckRCfKi3BA6c3fRLArg7oVZAO/fdZO6jiQA26k5tRljhvTQwk3vH4
	 AzPTSkabhWKWg+Y8G6xcAhYZBtdMgSD1Zz9hnc0HY9cR8VVQPtB/NjOOp0joFT+M2Ka1/
	 cjEocrm8VBm+fc5PQH5Nfqmx8nwqAor64NdvicAcWsVvCBFKwr0eDc5TMJuaA3I1MuND/
	 hYp+fAgY8jHmTJnITRFSkCgXn3k4c4pA/dRFEiHimdiQy+0PS4a5HHzI7II+q0kmoxOZl
	 aN617WFW3b4VJOlr/TPfLqgZtm9oUuXK/WkxkG+L/jSAY22d8BK4yuBX+AfauZDCZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Vf/0P5fqzF1yarBDj96JFo0rLlsxWZ8aEsh3tXVklZw=;
	b=DcuQm3QwCPJEhK42fdMd5+K0EoZ8QgS3LyLTDQtDDX640Sd6qfiF3y6oYuMRiGU80FTQ
	 Rj0wEEhBdLgZSiRTwiJtYeS16Sb79RMDHoLtCu7OxlPX2ihVKQQhh9t74HQTSuwM3KWjQ
	 +Wdhakge1BKktzzR2CATx1ASz+7U77dTtEXRQA5chcA0h6dKjqGEovGYjGWF6iBmMidNl
	 W8DPQ0w1u2FrL/HVUfBtYHXsvS50uHHsdndvddATWKuPDCOKyW3smfkv24WNZKwGQJouN
	 J5xBIxsvbZFzLIB8/q7pJiDSV4r1nUTeouNjdynDxOKam3Ta44Xp0LtvOqMERp5OQBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgDnUJ5u;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3919606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3919606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgDnUJ5u
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so46801385a.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958874; x=1797563674; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vf/0P5fqzF1yarBDj96JFo0rLlsxWZ8aEsh3tXVklZw=;
        b=ZgDnUJ5u1+05CXX0dwqYmBvbwv4OXPJzVCwS7uIo9Rd88tlo/65wJ7wdTRLmAX2kI3
         K7gqyZnWVWOq5jlT7tsxhSSNo7EWz2X5NBfOQoZ3Z1tib7gIk5FppS1q8KgvNKIDoEf8
         YDnSQ5wCnHJUIKdU+IeGzR8lATLzzXiKAJIPfPsmuEFRH7qYES78snPaS7e3Y+reKxUv
         0//TqxcYNQCLBuiK/DhnE8K0am9phHG1baCZyq6btdL2+0PM33H2Rmu6G8lLSU+gyWgY
         zKoVVrdOUzsr3nTsXtkP+Lulrx6A1nzfEkLxVQ2xbXWJN3kHAWjkXr2g92Co5l8l3Mq8
         GgPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958874; x=1797563674;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vf/0P5fqzF1yarBDj96JFo0rLlsxWZ8aEsh3tXVklZw=;
        b=zco4+H/FfYIHYFtznq9brLwhtPwuTMedgaSa3bSrnBRzUMYpNvjLB9ls0ZKOTytpN0
         c+OpmVC7IlA0vcFKDH2jnqFOep5wCFs0vWFLA0vm2ctHKlJOsoIEvzioRvScLqPyVSKQ
         AXpqSjgPN/kk/E51+GeOUrBdAt60MNXlSSxYn1fp/vMdTrwUGCAJ8djuWlqLVWwz401d
         qDFmofC299MN5ivTt6OT8dJK4wuSHsi16e1Ru/cr0F70+KbGawdn4VCFl35p7Hn5pfsm
         LJC7AfTSfqpw36IzWAs0U+uEzdDjD7zFrLtk8WLZ0K1wlvdP8Z6PoggRgwcLEuv3DoV+
         Fxaw==
X-Forwarded-Encrypted: i=1; AL+hErFN4ZLoeAgQvDhj5xF+Xmgpt7v/UwEVz1YolyxPiz0bYvwYJLsusD8a46gfyjjwpKc+QhJO4KQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8L3Pjxmi1VlA5LOYGd6FHWScvjYUgh0hXnO6QaeF14BNnl16ga
	+dV2leldw0L4aO1jM85Ornb/LTKoLq4GIXrEuOFFwsV1RTYUzACU1dxrihJtoUkx5MTdDqgnSKR
	3F0/GsXRF6Q==
X-Received: from qkcbb2-n1.prod.google.com ([2002:a05:620a:6e82:10b0:93f:ab4:2b76])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4407:b0:93e:6e6a:b686
 with SMTP id af79cd13be357-94aecc2bc59mr9671585a.29.1796958873529; Thu, 10
 Dec 2026 19:14:33 -0800 (PST)
Date: Thu, 10 Dec 2026 22:14:32 -0500
In-Reply-To: <b080aa835ab7e3a9b715fb3ee06c447b@ens-lyon.fr>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <b080aa835ab7e3a9b715fb3ee06c447b@ens-lyon.fr>
Message-ID: <willemb.254a3f5cb1849@google.com>
Subject: Re: [PATCH] net/sched: fq_codel: choose random fat flow to drop from,
 if multiple are equal
From: Willem de Bruijn <willemb@google.com>
To: Andreea-Carina Deaconu <carina.deaconu@ens-lyon.fr>, netdev@vger.kernel.org
Cc: Thomas Begin <thomas.begin@ens-lyon.fr>
Content-Type: text/plain; charset="utf-8"

Andreea-Carina Deaconu wrote:
> Original bias: When the FQ Codel queue capacity is reached and we 
> proceed
> in fq_codel_drop() to drop packets from the "fat flow" (the flow with
> the biggest size), if there are two or more equal "fat flows", we always
> drop from the first flow found (the flow with the lowest index).
> 
> Fix: When searching for the "fat flow", keep a candidate count and, if
> there is more than one candidate, choose a random one to drop from.
> 
> Reported-by: Thomas Begin <thomas.begin@ens-lyon.fr>
> Reported-by: Andreea-Carina Deaconu <carina.deaconu@ens-lyon.fr>
> Signed-off-by: Andreea-Carina Deaconu <carina.deaconu@ens-lyon.fr>
> ---
>   net/sched/sch_fq_codel.c | 25 +++++++++++++++++++++++--
>   1 file changed, 23 insertions(+), 2 deletions(-)
> 
> diff --git a/net/sched/sch_fq_codel.c b/net/sched/sch_fq_codel.c
> index e0fcda26f..b63d3a3de 100644
> --- a/net/sched/sch_fq_codel.c
> +++ b/net/sched/sch_fq_codel.c
> @@ -13,6 +13,7 @@
>   #include <linux/in.h>
>   #include <linux/errno.h>
>   #include <linux/init.h>
> +#include <linux/random.h>
>   #include <linux/skbuff.h>
>   #include <linux/slab.h>
>   #include <linux/vmalloc.h>
> @@ -139,8 +140,9 @@ static unsigned int fq_codel_drop(struct Qdisc *sch, 
> unsigned int max_packets,
>   {
>          struct fq_codel_sched_data *q = qdisc_priv(sch);
>          struct sk_buff *skb;
> -       unsigned int maxbacklog = 0, idx = 0, i, len;
>          struct fq_codel_flow *flow;
> +       unsigned int maxbacklog = 0, idx = 0, ties = 0;
> +       unsigned int target = 0, match_idx = 0, i, len;
>          unsigned int threshold;
>          unsigned int mem = 0;
> 
> @@ -154,7 +156,26 @@ static unsigned int fq_codel_drop(struct Qdisc 
> *sch, unsigned int max_packets,
>          for (i = 0; i < q->flows_cnt; i++) {
>                  if (q->backlogs[i] > maxbacklog) {
>                          maxbacklog = q->backlogs[i];
> -                       idx = i;
> +                       ties = 1;
> +               } else if (maxbacklog > 0 && q->backlogs[i] == 
> maxbacklog) {
> +                       ties++;
> +               }
> +       }
> +
> +       if (maxbacklog > 0 && ties > 0) {
> +               if (ties == 1)
> +                       target = 0;
> +               else
> +                       target = get_random_u32() % ties;
> +
> +               for (i = 0; i < q->flows_cnt; i++) {
> +                       if (q->backlogs[i] == maxbacklog) {
> +                               if (match_idx == target) {
> +                                       idx = i;
> +                                       break;
> +                               }
> +                               match_idx++;
> +                       }
>                  }
>          }
> 
> -- 
> 2.53.0

The goal of breaking fat-flow ties uniformly in fq_codel_drop() looks
reasonable for net-next, but this patch cannot be applied because
Roundcube Webmail wrapped lines and converted tabs to spaces. Please
resend as [PATCH net-next v2] via git send-email or b4 send (CCing the TC
and netdev maintainers), keep idx = i in pass 1 so the RNG and second
scan (starting at idx + 1) only run when ties > 1, and use
get_random_u32_below(ties) instead of modulo.

pw-bot: cr
