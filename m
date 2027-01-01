Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764728;
	b=end6n9vw7JgX4sVTEj0txzpGK9TrGxjknuqmKuCoVnrwlzUCPMNlGewS/fWbopdtlW4P
	 o9IV/OQ97bED5/OnsPL9uOIi1NHSetmuRQvCiOWZ8kwbx0q/gBp6gpw5rrtZZ6tIfLdMG
	 +l1jx8jsOmvlyhC/B/hnYIWMz4tT+bqJ7ckbsYOVDPa9FOF7/NQ8fomJ9JyDqV7B7R4O1
	 ZuPHIHOF/iAq/nk5AkPU8jmEsgTCpvUSTrfps5lGdF15foEp8sEa4o27brZgR25x6IYdi
	 w8hvNJmHhcYwYCKX+0IY2OnCb/M7kSQt74E1hmD3NekhcyqYXVxJTnbO9wP6o49duxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Content-Type;
	bh=m+kPOzgxSqsihcbcnsbT/pmhqnYRAquRpKaqk6EkzVE=;
	b=DjxRoAQUV1untFSjVUrPAZb4VisIdebnhr9MtIdIfVwfGvBSwlA0+0OivMqccqzhxJ+E
	 XhoWsKTSMtcZzPshmbeOZaxLviB1Sc2uWQk5Hq0WT4q2ChLzIx3cS0cqKccRISHfU14y2
	 jZX7LAfVhLLmZmX5W79zUBkVg+Tx9TossY6Lp4SPkr5zOS4V1TmvVJjDzZQA9Me7RmJEd
	 MNXLI+inKSrHTUtk0SGng1c1QAceEaWsUmnA/d9ge/aQkG2a0ve9CnPjywSYfpIqEGwh5
	 ZC26Nuc+z2tRJGHEBHbJe14mWdCMY0uRJ21TZBOVczS7r02Bb8QN7g323w/XN6yU2Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="CE4J/Wa/";
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3190B606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 00:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3190B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CE4J/Wa/
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-56077245121so144666781cf.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 16:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798764727; x=1799369527; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m+kPOzgxSqsihcbcnsbT/pmhqnYRAquRpKaqk6EkzVE=;
        b=CE4J/Wa/B6d3Vou5+NJlXOHCbAUQQnw9uPqKTWvspoW/OweW6CSqpLgG+SuE38rUAA
         eyt6SUfd7B+ZmANjI0O6XsJtcWJA/AtH6a73olpLVe7LlfZ47lVJDXrmdzt8z7I/rpxz
         yCq04t8RCC4c99ZFBHVISQTS6uMiYGVEljLU6PvdHIRi4NkhNjTMs1H2qgfvZ+FKira6
         pCNRKgEh5ocI1YrfQTBUYWddGYUodxs0Ow5hfum6dc5WsYXDlV8lePDMvJGeDOzBKoMA
         N1wCDa8OYH8l7A5gXXh7QyH2X4oqKp908BgQvGpvQt/hfgOi66mo9Uxi5NmMN2K0WYsj
         zbyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798764727; x=1799369527;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+kPOzgxSqsihcbcnsbT/pmhqnYRAquRpKaqk6EkzVE=;
        b=aGWRwjtXm+sUp5AcC/Hd12BjaSKEnH4hjKXTtw9G3QXbOUkKx6MWucxxnSRP+W/qef
         WFpPzKRXWOuwyhHy30ILVeCb56lHyol0Ylz9TWtmRjcmiv99WL5yVmjvKUbuRSQsCrXi
         BOhUXoFx5DJ495PQBkVb2azqgcQcGYTOkHYhJIfstxItpiKk/6lzlRbqJ63IHxcA7mCW
         UK7Uk1Doq51SR8oFcX9NgM6P1LtTBAQO+pgajYMTW5R8M8v6cbX5KYZ4a+UYpz50fflk
         773/Uu84TlOohWKK1Qj0TS2O8a6HF1xzRvcgRJp+HT/ji48Sp8by0QNpCYGRrRC85VkV
         VaAA==
X-Forwarded-Encrypted: i=1; AL+hErFXHawSXHgNssz6wtdtloLL3iQEAEIBWGNfKMR44ARz/ntrsGB3e4MY/+j9ASqhic2xPkkQ+Z0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ3u2di7reiWLK/gD/VnUSeHbBrjAKK1syWm0prU+UW8EqSr+Y
	U5C8egUVtzog/ZsHp6QqSwuVXPcuk/VJ4Nhs7WL7uceW/tmZ4RFQN0eSIoOdAIU2h+dqarTp6gM
	o7G6mPHWOIA==
X-Received: from qvtl12.prod.google.com ([2002:ad4:444c:0:b0:924:2594:432a])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5fca:0:b0:55b:361:a90f
 with SMTP id d75a77b69052e-5608f509c88mr551594391cf.69.1798764726878; Thu, 31
 Dec 2026 16:52:06 -0800 (PST)
Date: Thu, 31 Dec 2026 19:52:06 -0500
In-Reply-To: <ce03d992-a320-45cb-91c5-db6ed5d20d4d@huawei.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261228091123.1795378-1-yuehaibing@huawei.com>
 <179844780795.3287.10616902279666913206@kernel.org> <ce03d992-a320-45cb-91c5-db6ed5d20d4d@huawei.com>
Message-ID: <willemb.13a72a929c102@google.com>
Subject: Re: [PATCH net] tipc: fix skb leak in tipc_l2_send_msg() on bearer teardown
From: Willem de Bruijn <willemb@google.com>
To: Yue Haibing <yuehaibing@huawei.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Yue Haibing wrote:
> 
> On 2026/12/28 16:50, netdev-bot+sinfo@kernel.org wrote:
> > Hi!
> > 
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> > 
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> 
> Thanks. The issue was found during AI-assisted review of the backport of
> f4c3d89fc986 ("tipc: fix UAF in tipc_l2_send_msg()").
> 
> > 
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages.
> > 
> Not observed at runtime. The issue was confirmed only by static code analysis.
> 
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> > 
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.

PTAL at this Sashiko finding:

The code change looks right, but does the Fixes: tag name the commit
that introduced this leak?
Commit f4c3d89fc986 ("tipc: fix UAF in tipc_l2_send_msg()") only added
RCU_INIT_POINTER(b->media_ptr, NULL) before synchronize_net() in
tipc_disable_l2_media(). Before that, bearer_disable() already cleared
b->media_ptr ahead of tn->bearer_list[bearer_id], with
tipc_disc_delete() in between:
net/tipc/bearer.c:bearer_disable() {
    ...
	b->media->disable_media(b);
	RCU_INIT_POINTER(b->media_ptr, NULL);
	if (b->disc)
		tipc_disc_delete(b->disc);
	RCU_INIT_POINTER(tn->bearer_list[bearer_id], NULL);
    ...
}
So a RESET sender could already find the bearer, see a NULL media_ptr in
tipc_l2_send_msg() and return 0 without freeing the skb. f4c3d89fc986
appears to have widened that window rather than created it.
The leak seems to date back to commit 7214bcf87531 ("tipc: eliminate
redundant buffer cloning at transmission"). Before that commit,
tipc_l2_send_msg() sent a clone and the callers freed the original skb
after send_msg() returned, so the early return on a NULL dev was
harmless. 7214bcf87531 moved skb ownership into send_msg() and made the
pskb_expand_head() error path free the skb, but left the if (!dev) path
unchanged.
With the current tag, stable trees that contain 7214bcf87531 but not
f4c3d89fc986 have the leak but may not pick up this fix automatically.
Should the Fixes: tag point to 7214bcf87531 instead?

