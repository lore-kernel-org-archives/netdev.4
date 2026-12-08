Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722954;
	b=iKJFHh6DTrbStL+w3QKESsrjr19d+EGR+U6QSbqxPS/xCRf1PZvOy/Wco0T8TuCXlAfx
	 y53pWwdeWCeLFRDcR4sbTtyApViCfh935/M0IFv/QkbACVBWUEedQlRTTXkEc8RBlEniv
	 9f3/qS5MGlK7mBo8zZvsGQQkGCzwZ1wtoZ0AdLmIAi/yxSkSf2xhOQdm2qKGNKnBpNHBi
	 aw2kpJoKPMzmmc3dNz5qdGV1vAFymhDD5+Q8cPqKX9xodtX6da2EpF3JKHAGjmfutxXZD
	 r0weG0xxIWpZRP0t+nG6q7WX2jLC3PE3PkGHsWlAZTQ4pBSAEzT6da/M8vgvUm8mUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722954;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DufP3BXeO6btN/nDfuvKe3mQMm9tXn/KZ4sloEzhV0I=;
	b=Q2JpavxD1No2QFpk+lW+WabfXibGzgn8JKJaED1gMv9uwEpVF6xau8pHoGJVAgyIS0Vn
	 VVv12QBXRIGRtCoghVqjwlPYKOW5NECBO6wRDhsAoVorvXnP8SRV4vRK5tGky5+d5iqEP
	 NMMrcklalINl5vgnivoqO6Y/n8TvVF0hm17Ct4sSEniNDE6Pjaagj6oEn3qRPapq/JOtq
	 xULcZkGmn1B2tjOQ18EO7tLprZp8DbwiMOy6/1JpqszlIt0+3ZDjafbESW8imjzWfShTc
	 5OD0AKBPDA8lalr8BB5SHfDU4HzsoTH7BV4hwWdrjaDuyrqPa0LhQgjmW2IKr5Pb0mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g4TA36Qu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pxTTT7No;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9F7606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 09:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D9F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g4TA36Qu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pxTTT7No
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796722953;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DufP3BXeO6btN/nDfuvKe3mQMm9tXn/KZ4sloEzhV0I=;
	b=g4TA36QuVecfohsz8VQJVKcwbsT87dkR7TZfrFP/FqI2qjzGM0TWUMF0DTk+2aEYcvzFBf
	Hnb/cBpxv1qqk/HnFKNrcD3QKL1U0CNde0YXycxifNavdyP60nupeeSxGc2ybFmWXhJx5a
	dHH8yBocGTX8FFg5A9f7aP1Vbc60V/4=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-2-FmiYCK9WNuS7w6b2u9JAhg-1; Tue, 8 Dec 2026 09:42:31 +0000
X-MC-Unique: FmiYCK9WNuS7w6b2u9JAhg-1
X-Mimecast-MFC-AGG-ID: FmiYCK9WNuS7w6b2u9JAhg_1796722950
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so31122545e9.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 01:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796722950; x=1797327750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DufP3BXeO6btN/nDfuvKe3mQMm9tXn/KZ4sloEzhV0I=;
        b=pxTTT7No3spA1V/bMHCBuBdDbJhPkoDz2d+rySM59V4DVh/iJWhp5fQX/YZA/iz8sc
         SkgoKMifqFqlC4YofO9lRoTO+Xzv+EGM2fht1yXvPLGRIYabO3c/33YliY6hc87r87cL
         7DSpsSI17ahsA50b2LmTLh7q1MIHurQ+l7E0ctBUge7qIukAWWJJT5ng3dY1cOvutEbM
         9iwOKg3eNWk8RWRbQYQxZr1YHu0WtkjlBvh/M8JVd47E41PZlbdzXexDJhdDUrnapoDX
         Iy1WgITMDnT9WkNbzm5lGMi+lKoTvkMHzE7WvFAG3OhX+ixepskxWNvSob7K9jSrzxxK
         prNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722950; x=1797327750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DufP3BXeO6btN/nDfuvKe3mQMm9tXn/KZ4sloEzhV0I=;
        b=n1rwTDGoxmZdbxsEdci0yB53YhEL+YjlPF5Ex3ctsRAYchAefmY24hW29WDGG5/NNw
         2dvQs65qlzKCQ3D/f8GH1T7+TAOnxlv9SPJY9CzIQJifOheWvnVKFTbEOc5i7SN6/jns
         N4hFqq1o+bK8ofKpF3qaLiYpxxCL0k655HUaSpXk1/F1Zv71AWFi4Np+ddzzJcjxBQvH
         cwtnCCYPF8UNzm2LYXlA1Zja8sebECRUuZrVKgH1L8K9QLGXK85FxqBcFwMZYFUraMGe
         3C7DGjSWpQrw9sxJmyCBKhgpqX6UhKl4u56ka3hRzAuA9G8Ps0A5M3DcsGPxyTXJ2qUi
         fVJw==
X-Forwarded-Encrypted: i=1; AL+hErEtyta98NY477MUswSgyYcxpiQKJ4bsLzj7tBxx75sPd9YY0KIdrCXhQW7sktliQr7CRWC9xNY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8j/jXPmIdIKeHBWN2u2bsCgUI/tl4VhPPN9n+vWVU4nEHBoEZs
	GX6d1I8EYxATsrAI9UjDmBp2d1gt/8DaRSSBY57Rnasqj7fkiAyXM1uRRQwfDjVhtGHxVe99OuR
	YE/sl0mNvcyQdNO1/dxNCoOK2HpDR8AJMQiAy9u6Xk8jp2ji0K+rKhzowUX2prPKQDQ==
X-Gm-Gg: AZFdTZc6RDffhWRsO0kx0rO7vYNjdp4+SVwmRKzKzHN0Tj1SJrbyKAiWAFaIJcxb6lZ
	jxquFJwPbGb1rGQ6dkL70V9aqD4zpPjkSHOVHGCN/E/QSiqaodujRBQ5LiOsFY4uAgPWTgqw8gj
	jve/7XffMn2n1QSsoq+QC4R1N4hPkCwIQUdIoR3bKNYsPuHnAoZHH/HAlNIJe+3Hj/CAh+nL1Kk
	bZty4XjOTtoXZKzGkNyh76I7d8i6d8nlSHpY3tyZ48h7LVnHnObE2YnuUMhFRQ8IraMVhhnOr9e
	o5/8Y6qTfm8N5/QkQVOpaajk0P2Za4dWqQzYdOQG0Au560ph8R5gRyp9Vsn+7RlifM2FZ6M7Clj
	I/252W4KO2oTpyWX90IiOEocVeEKS++dxow4wsBlSegnzY35yeMNJfsRryWucw535vAxGZK5U64
	sLisaI0W4Ra9RqaTzy9PfsQ5P8HP3O3ruK0Nxv/lZ3w6k=
X-Received: by 2002:a05:600c:a49:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bbeb8bf498mr254454895e9.11.1796722949803;
        Tue, 08 Dec 2026 01:42:29 -0800 (PST)
X-Received: by 2002:a05:600c:a49:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bbeb8bf498mr254454535e9.11.1796722949338;
        Tue, 08 Dec 2026 01:42:29 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30220sm58757625e9.7.2026.12.08.01.42.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:42:28 -0800 (PST)
Message-ID: <c43677b0-2e38-4e4b-a4d4-c089cddfb5e5@redhat.com>
Date: Tue, 8 Dec 2026 10:42:27 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 1/2] r8169: hold runtime PM reference while link
 is up
To: Brian Norris <briannorris@chromium.org>,
 Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com,
 Andrew Lunn <andrew+netdev@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>, netdev@vger.kernel.org,
 Jakub Kicinski <kuba@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Eric Dumazet <edumazet@kernel.org>, linux-pm@vger.kernel.org,
 Javen Xu <javen_xu@realsil.com.cn>, "Rafael J. Wysocki" <rafael@kernel.org>
References: <20261201115920.net-next.1.Idb20d02896f15f4a79b68a9fee4f3bed1ea49543@changeid>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261201115920.net-next.1.Idb20d02896f15f4a79b68a9fee4f3bed1ea49543@changeid>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 20:59, Brian Norris wrote:
> Commit 8a3c76523e44 ("r8169: add support for phylink") moved link
> handling from phylib to phylink. Unlike phylib, which calls
> netif_carrier_on() before adjust_link(), phylink_link_up() calls
> .mac_link_up() before netif_carrier_on(). This can cause problems in the
> following scenario:
> 
> 1) phylink_link_up() -> rtl_mac_link_up() -> pm_request_resume()
>     (no runtime PM reference held)
> 
> 2) rpm_resume() may immediately queue an idle notification
> 
> 3) rtl8169_runtime_idle() observes !netif_carrier_ok() and schedules a
>     suspend for 10 seconds later
> 
> 4) phylink_link_up() calls netif_carrier_on(), too late
>     (note: #3 and #4 race, as the rpm_idle() behavior here is async)
> 
> 5) step 3 + 10 seconds: rpm_suspend() -> rtl8169_runtime_suspend()
>     suspends an active link
> 
> This whole construct relies on carefully written
> .runtime_{idle,suspend}() callbacks. It's better to maintain runtime PM
> reference counts if we can manage it. Phylink guarantees balanced
> .mac_link_up()/.mac_link_down() pairing, including via phylink_stop() on
> close, so they are an appropriate place for reference counts.
> 
> Use the asynchronous get/put helpers rather than the synchronous
> variants to avoid lock-ordering deadlocks with rtnl_lock() taken in
> rtl8169_runtime_suspend(). This imitates pre-commit-8a3c76523e44
> behavior, where rtl8169_runtime_suspend() was never invoked
> synchronously.
> 
> This issue was noticed by inspection [1], in part because I'm looking at
> removing all .runtime_idle() support, as they tend to do one or more of:
> 
> 1) duplicate core runtime PM features (such as autosuspend)
> 2) support strange, buggy, or fragile patterns
> 
> I have only compile-tested.
> 
> Fixes: 8a3c76523e44 ("r8169: add support for phylink")
> Link: https://lore.kernel.org/all/aw4WwwCvh_cbkKpu@google.com/ [1]
> Signed-off-by: Brian Norris <briannorris@chromium.org>
> ---
> Patch 1 is a 'net' candidate (the regression is in v7.4-rc). Patch 2 may
> not be, but it is highly related. I'm not sure how that should be
> handled, so I've kept the whole thing as 'net-next'.
Patch 2/2 is net-next material. Also this late in the cycle I would
refrain from taking net fixes with no H/W testing. I'll wait a little
more for Heiner or rtk to provide explicit testing in the relevant
scenario. If so 1/2 could go on 'net' and 2/2 on net-next after
the PR. Otherwise I'll pick everything in net-next.

/P
