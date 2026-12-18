Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628281;
	b=fDorL9orN8LTZL36n6jHiGyISlxd2samJGgYlmP8pJF3fdZY6DqJhk+oAHFpnveUxxwN
	 8VX2vZhIklbLEDf5gm8AxW2KMax5cKIadU/zGv8yevqrICUH+Zij3v0ez3Z2L+jEzK3Sz
	 sl/ynQDQklLMBkpOLcLmqpAwLmVuCx+vA4CAlwJEAdEkXp/6fe42XUtutP+1tsNLGqkam
	 1l8o0fySU+wVeV1EBe6G4Ap/EvhZo51Y0Vll4zv3pocz8d77C6l+WT2wn8tkbYnchydc1
	 ER/Xr7/SbekNQZTThSLjPgpvITsY6zvE0s6B7Lo48gI8kUGewbv3q2qsbh9GX16xgWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=micw2AgjGP/7ppwBBgsWkOxIj654iZw4SUZ6t5x3XxE=;
	b=UvOiYDwLksAgIRIxO1LQxBcM/lj/ZXQrNwemXgFzFkLOjwfoHLfqiQFwI0zZJ+6fMUlg
	 uXw+fBOs6CuCYIKSdvuymVEeiyZ8wm8AaUxT3y7tx6PyDp5xiSfy7SzK2Hu1SGJw+J+Hx
	 MndDlRrexzKSZ8udrJO+ndrYjuqjeFrdUs3U9Q02fD+UWEohZ6P2RhJXh/7RSKUwDqpXZ
	 GOHPG9JTGbt6uTYsdntHZU7ZbnXmVDiqA/0UJ1Knb+AX0F6/nk/8Ed+0Jioy7YB4bTKD1
	 9gLmBPn2kUiNmZ5DLa0DcJDZP65c7YDQfHoAi87fDJPC1tGuuJcW8LXF98+jAlnZaKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bdX37Uwb;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0083A606A6A4
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0083A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bdX37Uwb
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f26dd2165so770017585a.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797628273; x=1798233073; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=micw2AgjGP/7ppwBBgsWkOxIj654iZw4SUZ6t5x3XxE=;
        b=bdX37Uwb3Ow1wR84vN5AS5RTb9mHziKUtgQm1i3Z/kqlik1xtUeFX0QjDW1Vl8T14E
         yasdK3EYeo5PWRBHVlO7/Nds+heO8jcAkCydB0stGIZNQeFiTTsStLnd+uYAc5HStM+a
         4klcTCADUAnItnpdG6i5BryWxKakGE4gaVYjfB34A5zJfbbKVrh7KIDkQALMGi6MGjit
         YwINFBh/pCrRF3tFm7SHLwfgG8asELbZNcOX5rB1z2cGjoRPHHFpN18NEAFU8kLx5nqH
         2qy+FoCa4oBeNxnHTqH32hiCcKTx6UXZwxu0mA9wQH7AHfF70Z0OR+P9Ejr45J9EPAwS
         BLlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628273; x=1798233073;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=micw2AgjGP/7ppwBBgsWkOxIj654iZw4SUZ6t5x3XxE=;
        b=qeHB8ar1UxhlNWgR//Yn7ZyR/2mgYB/4ADUmPhGpXOBjdT5oejppfDAZOUCpqc8wJF
         teiA3lyku4qeIkyAtW4K2hr+3OVzAyy6dIP68b+k5g76YvLH+Yoqw8Sm643ubWv2hRqS
         /gmjtp5kY+ED/GqOojHzuyg3ADHtecC2/ELYDlaNF7tZ5Eos7P+r18OcOxkBzg8DWFFN
         Q37aUO0THn5tE/LtGDK1xRq6A0P1rkanOzCoC+cXxGSdhVHAknIE5f5rvwGap+pBdXZg
         9jj5wF5hfv8OIY4PtDVeqMLQy5SRwP9usspb+VqBjFmEYi3RavnWmD2pO46REaPhBEkR
         W4QA==
X-Gm-Message-State: AB4q+uE3u20t9QsldgsZDVXddzOfXYbIYmd6km1nWs2xaVpbOLmrhgcl
	7760lnvb2DjZclQYAph5E9f5UrvkbtozX1U9BqSbqCzglUBGD4PJbNxTxK38hRJoRkWX5iu7wsT
	XcBq09NHItQ==
X-Received: from qkbo3.prod.google.com ([2002:a05:620a:6dc3:b0:94b:930c:2dd3])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a493:b0:949:744e:12f2
 with SMTP id af79cd13be357-94f11ff6e04mr998000985a.22.1797628272574; Fri, 18
 Dec 2026 13:11:12 -0800 (PST)
Date: Fri, 18 Dec 2026 16:11:11 -0500
In-Reply-To: <20261213150739.916-1-kerem300yt@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261213150739.916-1-kerem300yt@gmail.com>
Message-ID: <willemb.281ba6039682d@google.com>
Subject: Re: [PATCH net] ptp: Protect max_vclocks reads with n_vclocks_mux
From: Willem de Bruijn <willemb@google.com>
To: Kerem KIRMACI <kerem300yt@gmail.com>, Richard Cochran <richardcochran@gmail.com>, 
	Yangbo Lu <yangbo.lu@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Kerem KIRMACI wrote:
> ptp->max_vclocks is updated under ptp->n_vclocks_mux in
> max_vclocks_store(), and n_vclocks_show() already acquires
> ptp->n_vclocks_mux before reading ptp->n_vclocks.
> 
> However, max_vclocks_show() reads ptp->max_vclocks without holding
> ptp->n_vclocks_mux, and max_vclocks_store() performs its early
> max == ptp->max_vclocks check before acquiring ptp->n_vclocks_mux,
> causing a data race and a TOCTOU window under concurrent sysfs updates.
> 
> Acquire ptp->n_vclocks_mux in max_vclocks_show() and move the
> max == ptp->max_vclocks check inside the mutex-protected section of
> max_vclocks_store().
> 
> Fixes: 73f37068d540 ("ptp: support ptp physical/virtual clocks conversion")
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
> ---
> Tested in QEMU/KVM on linux-next (7.4.0-rc6-next-20261211) with
> CONFIG_PROVE_LOCKING=y and CONFIG_PTP_1588_CLOCK_KVM=y under concurrent
> 4-thread max_vclocks sysfs read/write stress (1200 operations) with zero
> errors and zero lockdep warnings. Also verified clean apply on net/main
> (035e85510185).
> 
>  drivers/ptp/ptp_sysfs.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/ptp/ptp_sysfs.c b/drivers/ptp/ptp_sysfs.c
> index 8e0e0aa09..f547c1dc6 100644
> --- a/drivers/ptp/ptp_sysfs.c
> +++ b/drivers/ptp/ptp_sysfs.c
> @@ -287,8 +287,13 @@ static ssize_t max_vclocks_show(struct device *dev,
>  	struct ptp_clock *ptp = dev_get_drvdata(dev);
>  	ssize_t size;
>  
> +	if (mutex_lock_interruptible(&ptp->n_vclocks_mux))
> +		return -ERESTARTSYS;
> +
>  	size = sysfs_emit(page, "%u\n", ptp->max_vclocks);
>  
> +	mutex_unlock(&ptp->n_vclocks_mux);
> +

What's the value of taking a mutex around a single integer read?

If the goal is just to close the KCSAN warning, a WRITE_ONCE/READ_ONCE
pair may be more appropriate.

>  	return size;
>  }
>  
> @@ -305,12 +310,14 @@ static ssize_t max_vclocks_store(struct device *dev,
>  	if (kstrtou32(buf, 0, &max) || max == 0 || max > PTP_MAX_VCLOCKS_LIMIT)
>  		return -EINVAL;
>  
> -	if (max == ptp->max_vclocks)
> -		return count;
> -
>  	if (mutex_lock_interruptible(&ptp->n_vclocks_mux))
>  		return -ERESTARTSYS;
>  
> +	if (max == ptp->max_vclocks) {
> +		mutex_unlock(&ptp->n_vclocks_mux);
> +		return count;
> +	}
> +
>  	if (max < ptp->n_vclocks)
>  		goto out;

Accessing n_vclocks and max_vclocks in the same critical section has
more utility.

But it already does that. The check before taking the lock is just a
sanity check. A race with that is no big deal.

>  
> -- 
> 2.53.0.windows.1
> 


