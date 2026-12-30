Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650316;
	b=TD7HUdcShk6LSA592hk8xnzOQXefVBUJO8cQM79QouYofXAaEf67OATCTGsOj74b3Lti
	 +sCTAqhqLQmUkGjTYCslwaQ/j/jbMx0lNDTScSb6loXmT86s8SvnPbUOqe9cArEmjtoSN
	 TMaNWjNppY0BZ1mnH5NLzMEbbuaONEB3tQ8VpdNidlgGjhgny9r9uFkGNaLAm5Xoz5xee
	 eMgHl75vxpPTYrb2ub36hNJwf9LEW93XrD7aX9WQ3CUHXgY9BWYuO0EKO1CFpN5rwtuWk
	 5o7uVSvCSTw9lM/Z0pomhRuHoTungcw8IJ+QgDwu1Cbd6ZGZlgM2N1wTWWQk2Tt0yXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MfFfK90DVWZUKw1VaVUlvZC8aSki+llQRLLgGi356rU=;
	b=XuCNXg3vXBzqIm4mQkVzr0IF0HPOvKyhp+uZJfN+fUBuGLu2Ei3OtHB4BQSi6N12ZB5R
	 w8LcdJfbVgU5WmFdEl9EGTabpexm+Y6JSG1gBPj07P6ywH0QFbshESSbdHydTq3q3oajk
	 Wwhx///lk/aJrE180Blb4S5lu8LUjkuGdbBgHqdTQQsepPWv5odIBFgfrqwXtc5ekNwwm
	 O+HMhkENN9uiD82YewT4FPWCt9mxzC15zIsUo4oIfcWEZXZrSRqNuXhQ3xP5DTF5NZtc1
	 Ggl7Y9xlFquC9DTu4tJyWms9xidvAKuO9yx0apFVYCPPATCcYSNkCYGHKwYEbSvZYYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EAGHeSX6;
	arc=none smtp.remote-ip=209.85.222.70
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC97606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EAGHeSX6
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a36f9f1813so382735241.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798650315; x=1799255115; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MfFfK90DVWZUKw1VaVUlvZC8aSki+llQRLLgGi356rU=;
        b=EAGHeSX6hDLr7flQ4ilgl42x9pAOWyEEvnMDZsPDzNA68UfmkwdCW0ILbyKCedcntO
         jnu1RvaCGF4gNG3qbvzXMCq1Whnb0qsMABsh4UEeTGi10uvUCjJyPuF+74Xyv66VUplE
         9kWTmcAXyD/xt4yn+PbnOvxv7qHBKmshbL338Q4eI+X1zZUNK0+uCa6BacDxfzjx+/78
         WM453Y6EAwLCd4pxYsNoKFbnoYQWbaQRzkdR1v6LbyJsYZpLqhL1S+runsw/k3aViqDj
         XsrWmGVaU+sQDbSGWvho/dy/w4tdbGsn2FsxuLitK8mNLlzWYWYv54f+KVN2V6RzoGyQ
         URoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650315; x=1799255115;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MfFfK90DVWZUKw1VaVUlvZC8aSki+llQRLLgGi356rU=;
        b=BqQ4BjApf8nSEQz0x9lheYQ0Fhlyvp97EN2r1Xh2zb1HalzNZVdJyJ2Cp8Toe7FPgI
         S7X7kqeGiKa4N5KzLPV765puzHOcJjzv0yFvb3TdUK1NjVyFLCUx/M41OFsJo2SsZLFD
         RGxsLBRLw53dcxXZ7+DVTMDmZr0nUKPWR1TnPpaUFg9tDaCpOiQ6YTquI4ticYPo5UuC
         1VN8RWv3siMmsQ0H+AECMDDK6BhcIKXV9TyX89kCo7eqRctTQeNji7UXXlC74IrVXISc
         jWGQdnqPy2TWG7eBEOH2pP94eQpiJpS4hEAFuCLjgmiZKPfhjZGtmJXAvynPKCxiy4DW
         rRXA==
X-Forwarded-Encrypted: i=1; AL+hErGyvIT5fL+ndPPdp1hQIHjaqOCKLsixd5EQm25bzYe8lpCWlJLta19jMoR7689jpcchJj6r3yM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqTg3Kl9XirxnPh7FP/HoI3pI6/U9pld8b/JbfftiHwRcgj/V4
	2scqHMzzZHcq6kVh2m6y5VsujJFD4ZAVVycNbGdOaQX1Lt0RTOQsNfawZ0TSkBpsX+q7oKsoE/w
	rGeHHJHJArA==
X-Received: from qvt15.prod.google.com ([2002:a05:6214:dcf:b0:926:7dad:921])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6102:158a:b0:7a7:19aa:f0d8
 with SMTP id ada2fe7eead31-7ddc0122a28mr6063660137.37.1798650314801; Wed, 30
 Dec 2026 09:05:14 -0800 (PST)
Date: Wed, 30 Dec 2026 12:05:14 -0500
In-Reply-To: <179790800856.243262.15888685908242976674@whu.edu.cn>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179790800856.243262.15888685908242976674@whu.edu.cn>
Message-ID: <willemb.9cf051a33cbe@google.com>
Subject: Re: [PATCH] net: ti: icss-iep: avoid deadlock when cancelling cap_cmp work
From: Willem de Bruijn <willemb@google.com>
To: Keqin Zhang <2024302183046@whu.edu.cn>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Richard Cochran <richardcochran@gmail.com>
Cc: MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Keqin Zhang wrote:
> icss_iep_pps_enable(iep, 0) holds iep->ptp_clk_mutex while calling
> cancel_work_sync(&iep->work). Meanwhile, icss_iep_cap_cmp_work()
> acquires iep->ptp_clk_mutex, deadlocking when PPS is disabled while
> the work item is pending or running.
> 
> Add iep->enable_lock (ordered before iep->ptp_clk_mutex) to serialize
> icss_iep_pps_enable() and icss_iep_perout_enable(), drop
> iep->ptp_clk_mutex before calling synchronize_irq(iep->cap_cmp_irq) and
> cancel_work_sync(&iep->work) when disabling PPS or perout so in-flight
> IRQs cannot re-arm the work item, and skip hardware/PTP updates in
> icss_iep_cap_cmp_work() if neither PPS nor perout is enabled or
> iep->ptp_clock is NULL.
> 
> Fixes: f18ad402cd8b ("net: ti: icss-iep: Enable compare events")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
> ---
> Hi maintainers,
> 
> I noticed this potential deadlock while reviewing the code paths on
> v7.4-rc4 and would appreciate your review on this minimal fix.  Please
> let me know if you prefer a different locking order or any adjustments
> to the commit message or Fixes tag.

Thanks for the patch.

The new mutex should not be needed. The PTP core already provides that
outer serialization via ptp->pincfg_mux. The only caller without out,
icss_iep_exit(), runs after ptp_clock_unregister().

Aside from that the patch LGTM. Can you review the above and respin.

If possible I would have asked for a lockdep_is_held annotation to
document the contract. But that is not feasible for this pincfg_mux.
It's fine to have it at least in the git commit.

pw-bot: cr
