Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473387;
	b=EduaqxRDgprOhdi7qJIymAnVmUvx4FwSIur516BYlWqgASCijMOBCkM2p8G8xZni49EL
	 1q1T3qStAZuFmP/fd0Jcj7utuXIR+1egQXDvY5//e/XthmRtUsH9xjo6WPgl1FNqfviHe
	 Y1/5UtynvO82/C96/uGT/g8ZI/26ekZaZ2C1Rc4Lub1IaNUjwefzKZFUiMIq46lbEPi+z
	 /DTEp9qOw/fs1xqojesnsTByoG6XnJLZvJe5TCtt7mr3E6H4CleIyDyO45+hYxLmHlIRt
	 7ACl0GkuNkDTx7uxTBo2O1CQyZb82fcuRQSWgVUS22d290OA25GkU+3SN+Lc6UQcVKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=l501XEMyhmBEUuGo2Fv2aRQycr98A4wjbUJGhuA0zjo=;
	b=0yOCaDnrlcDjQO8jxHvovFwFnExd0/B4vO07/vDfYShjg/6rY2J+Fo6b32nqL9S7AVjM
	 fRloFGkUNuQp1Ra6JjdBPSIBRqk7QxxKqGKnpwsBcNsCGF9yUTDjBfL/se9jfgjdDM81m
	 mjSbIHQ3L7YVn+aGxWUy0k1ZynezEBQiy6XGrpJIBnWJS1sArzqX7IIF1gBRN2OzkeAog
	 75wLx4poOERkkJi+id6prXJ3CgAZ6CwORQqxJuF5U/wEcxgAjg8Mhe9t/7qO2lgI/vcvA
	 FP91/KPaN7GQ1ZggRLcmi1XVWheeV8PLTx2heEKYWhhhNuOi3kYuInnG1vy8BekEkjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jxgksla3;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F46E606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 02:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F46E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jxgksla3
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a759abf35so66314885a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797473385; x=1798078185; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l501XEMyhmBEUuGo2Fv2aRQycr98A4wjbUJGhuA0zjo=;
        b=Jxgksla3lWbZaAAD2fU6wMFgnl5kZO7JwJWIWu2aU/ZY+MttKeqJAVG++6MTFHbP51
         ilTIvadftCZ8g9hQ+lEaKVBX/FPDCZb9G4RSk/mM/BUCjvq+EaQnTjJesjnIFd+yLqZI
         tSpJ3KEuWT7peNQTWpGq07/cnKth45ewRYqeItan+lA9fmQxfrBI+IE7OGQl8ssChny3
         vTMTWHd+prl47j09bRn6NGjz9erMfLxr+67kpXlUCULVuK397kJqKjDVS4x5wwBo4pu3
         2D2kHXRWErV2klsNVHFq3jKUOG8sUamaP2cyXsTYRWwM+JxXgHueH6pHQ3oe0KGFyS8z
         8pPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473385; x=1798078185;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l501XEMyhmBEUuGo2Fv2aRQycr98A4wjbUJGhuA0zjo=;
        b=2kXjCYj0jsJSxcetF0rfqnxcoFrFuRE/jey1YOAsSSgKdCnbIyCABSga+rn7zv7ihn
         ceZSuby2Hnho0HLeyDDtq1b4/nopnH+kLpihtCFcj+RY6FtrYOBtG2M+juk/b2dLuL7+
         qlSBuSf59d8OSbuonqbxidHjRFd4o7absI3tYdYxSpN7DQUdqDRvOfc1/vuKC953D53U
         dnVxNCjR28MEau9wlYqyVn7mxFNlSA1pwATHBcm3mw2YtutxHZ4mXiad7/drsplrJIx5
         JRPvx7lfoRDQ75gNdsEBq56/s09gN8Z9eMeqJMDvHG4lfdNHhORyhACOY2Po7N8asQnz
         Zmuw==
X-Forwarded-Encrypted: i=1; AL+hErFik/L5D7hNKXaeFxSNOQ6/5ODCrWjgUzIrFuSDyJIq0biBvkFMRAqSnf3GBrVxber14HI7ITQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh/LYrosK2/UIbUDMbWxiuB0HQrN0G5HLYWwC3vSIKSn7hNJBm
	JCfD85H93Bhv2aC251N1vQ3FNYf0pJolrY4RLcEFB9g3d/jXiJvGqLzCQpdygE0pgrXSFnNVOKF
	oalSgnB1jZw==
X-Received: from qtww14-n1.prod.google.com ([2002:a05:622a:684e:10b0:55e:b0d2:26f0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:344:b0:536:6ff4:652d
 with SMTP id d75a77b69052e-56050af2753mr2800191cf.45.1797473385397; Wed, 16
 Dec 2026 18:09:45 -0800 (PST)
Date: Wed, 16 Dec 2026 21:09:44 -0500
In-Reply-To: <8116c860-1309-482e-855b-1ef74dba4c88@kernel.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
 <willemb.1fbaf954e4970@google.com> <8116c860-1309-482e-855b-1ef74dba4c88@kernel.dk>
Message-ID: <willemb.305a5f8e2693e@google.com>
Subject: Re: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
From: Willem de Bruijn <willemb@google.com>
To: Jens Axboe <axboe@kernel.dk>, Willem de Bruijn <willemb@google.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Jens Axboe wrote:
> On 12/16/26 4:08 PM, Willem de Bruijn wrote:
> > Jens Axboe wrote:
> >> Hi,
> >>
> >> This makes the qrtr tun file usable for nonblocking IO that is asked
> >> for per call, which is what io_uring and RWF_NOWAIT do, rather than
> >> only with O_NONBLOCK set on the file.
> >>
> >> Patch 1 is a fix for an existing problem, poll never reports the file
> >> as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
> >> for a read, and sets FMODE_NOWAIT.
> >>
> >> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> >> ---
> >> Changes in v2:
> >> - Add patch 1, report the file as writable in poll
> >> - Note in the commit message that FMODE_NOWAIT covers writes as well,
> >>   and why nothing is needed there (Sashiko)
> >> - Link to v1: https://patch.msgid.link/20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk
> > 
> > Patch 2 from v1 was already applied. Please resend patch 1 on its own.
> 
> I'm confused, the reply to this very thread was:
> 
> Here is the summary with links:
>   - [net-next,v2,1/2] net: qrtr: tun: report the file as writable in poll
>     (no matching commit)
>   - [net-next,v2,2/2] net: qrtr: tun: honor IOCB_NOWAIT
>     https://git.kernel.org/netdev/net-next/c/86fd18c9fcf0
> 
> which I took to mean that patch 2/2 was applied from this thread, not
> patch 1/2. Then I ask about patch 1/2, and you want it resent?!

Actually the patch that was applied has date Dec 7, so was from the
first series. I committed that Dec 14 per CommitDate in git log.

This v2 has Dec 15 as date. Not sure how my apply of v1 and send
of v2 can have raced, such that pw-bot can have sent the above
response.

Good point that a resend is not needed. I applied patch 1/2 on its
own now too.

