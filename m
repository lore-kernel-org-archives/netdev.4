Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823356;
	b=Tu/2R0qQM6qwauahS4iDeAe3MvRuUSsp0CDQRXJJ/b3C8n9WchppaF/yGMz3CEjyI213
	 OWikuXK9vYKUCnDxFGKIiBlRH64Qx4NQN09qErbTKmNVz5/I8A9OsCNEw8jGwG+/dVoa2
	 J8OYhUFuQxKoAE4kTwcu3G0saWR5E8ABNFU9Yha0PRVij5BXkS89GvkoHbqJcD4abUB0I
	 6J06vfcG+kIhPZwjw4s9ZWQFN+gFaCtj1O+aEYGcSWc1D4dvQB+pmA5K9pR0Pjjq7yhE3
	 YugFv0TBYJeeic79kGrujCyRQ8YjVIFUNUiXyCcBgqrW0D4qAX1bKOe6j1ng3mVW4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=l3x6QYcQRV0rfPgMe7oe9p6SfloL87xk5EPRJBJPz+A=;
	b=UBFv4AIUXKT/5F2NjqYEYMXztNQyUfFf2zY4caY8sleMUU+1BIuAQflodGWo9szmZbia
	 vNHtXjgsaGnY+PE0A1AnIOzYWflvtsCxbupwjIwXrlQkaL+I4x+bxEljR+27rqw3WsbnT
	 CQ5EatR8qeYCwAW1sdZeaeBRfhgmb/R3B0Ov2+UsB2rkCFkMOdfaRdz78MPf2X2W+a5PY
	 pliofBKv6/EAQYi7GSuKxZzB4TiCaxkrMAbWf7LVddd6Wnx23X/SdN6myRG9mKxkUEjpz
	 USY3xaIRYJfjWspwO60RWU3Io0ynVVzfYRRWn4EcssBksS3gT9+fz1ZTJYF7jlQGsrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqSFoRBU;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FFC606A338
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FFC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqSFoRBU
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f262056765so157861b3a.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823355; x=1798428155; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l3x6QYcQRV0rfPgMe7oe9p6SfloL87xk5EPRJBJPz+A=;
        b=RqSFoRBUcZtx4tdKl9+UXHhTFg9ARfIGtb1by1q2/AEm7WVrzF5c1ceCiUxBYoCKLj
         mLEoPJjbxfkl65WHbEPlnUUxNHyfv6I2RkIylmoksn0V3auJqUIauVps2/vKrkH+hZp9
         emy8htaBgm7mxTcj65h1e4XzsPNIxYu4BU/lCCerlMP7xq1EPE8zy3oIoLtiob772yE3
         SXBsmx8mmOR/jJLjn8yhJYEbFMjR9DNGrI8zju2iVYQwIeaewIF1zH7gFascwkxwwz9u
         x3mBqex8KTHsLeptJoLCTUxYJEMLql8XPr8tIDNSTMnO9wn2BTc9xeWVutrkygnjmqmf
         E49g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823355; x=1798428155;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l3x6QYcQRV0rfPgMe7oe9p6SfloL87xk5EPRJBJPz+A=;
        b=lkytZWMmMvF1ILM8Mgh4kbaU+rMGXbxDDXMAfa/KmfdBAygZqYacB075T3zLWuQHyf
         8wQmFQPVxBFl2EJemJxZzfFGAaaf+775IxhSzwQtJT4StH7HXqhh7pOmKdSqu55P2xUI
         /08fDN+oVEkFqF7USejZ8mxTdl2k++G1aZm9slMDVzUJxdwFplWhYaAaUqv9PnLl8vAJ
         Yq4JJX59juv4nJejYrBkrpr+k2nDBa96TlCi49z17dZ9YFKAeYUfYeSSpODK0ablOXze
         Lw4SS2aYtPoWuEbNXR5WPqLeXBdYfuXnjhZrUaT4vCTMrFZOywYE9kFacn2DN+tr1hue
         C4hQ==
X-Forwarded-Encrypted: i=1; AL+hErHwCHctNqTt7OHAjmPaL642zZUVceMySmyXexonrylRSkurE6NBVnEBQUyp2Ah8fblO9BEs0YQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSk7ggo06b3lpQxHtu17y8YoN9tgk1U18YVah3nspMXTm4K79M
	JUGxunoxTh8mIhMZDcG6uJkTcC9g7XSl1rG3Rj9QSnTnqhgA7EfEs0joqziazZ7H
X-Gm-Gg: AZFdTZcSBSKQtqQ7vgp/zFGy2JOGZ+y3b5151J5temauSGYPxKr/iVIbXsXXzgeNC3H
	x/087u6wgMt/X4YWNALpD36nzsp21NLhA594Odi9UBqg+2Nf5DsQm7JWdVJ2uVhOd84wnIu9JU/
	sYmF3ZpDkkLEngU9bvf40b3wOHuaFW+79Dl0P/M7BnNG4nQljFy/hxNtgpZ9iKV6Hc/09fGAYR5
	JY/YahdihDgWd7Y3nihedf/DIpZLGF3QmuyOzMqW8ecZ2FjUA4Fb13uqpm7JXS/6l/xSknrS+x6
	YnoTwX5pxjIqyEH3BIoIS722k3/pyVdLVv9Bkr7b+/CMUY5sNfuHOoPyN30B++W6K1hMA8/F/VT
	6Fr7dJre1WEJBX3Lxu4lxhL4JzqBAiKMnv4Cb2RplMY6VViM6nSmcPhFD3mm/ki0cTzfolruZvv
	W14ZVat5vFZI/sezWmKwKD5ZAcg3ShQiVjRcsI/988yi2mVgNFHc9lxfF7QWHC9EW+raqBUWcUk
	xarMjK+cYmk4E3jUAATJ85vhs4OzidRhD0iDMuavNz+ZZmpsBa0BYOwbDLtadghzlTmPuCQjSIs
	c0tfd1nNTqQ1aFPNCpiOOC2xS2GpVtw+W2IvNJdqUNf1tQnontlBtU/RJsxwsxygYGx1kGUUhRE
	SnUa8ZRG/E+4gAqJAwLtTJACE3fA5ShXjadq4ZxgwxtQbrA==
X-Received: by 2002:a17:90b:55c6:b0:3b9:c092:a4c2 with SMTP id 98e67ed59e1d1-3b9c092aa33mr3514406a91.25.1797823355488;
        Sun, 20 Dec 2026 19:22:35 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm3661329a91.1.2026.12.20.19.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:22:35 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: sashiko-bot@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: usb: usbnet: preserve EVENT_UNPLUG and close
 disconnect teardown races
In-Reply-To: <sashiko-outbox-278902@kernel.org>
References: <20261218015742.2804569-1-shunsheng1218@gmail.com>
 <sashiko-outbox-278902@kernel.org>
Date: Mon, 21 Dec 2026 11:22:31 +0800
Message-ID: <179782335112.43049.17557147248369854718@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thanks for the review -- both issues are valid and reproduce in QEMU on
top of v1:

1. On a down FLAG_AVOID_UNLINK_URBS device with an orphaned skb left on
   dev->done after usbnet_stop() cancels dev->bh_work, unplugging hangs
   usbnet_terminate_urbs() in wait_skb_queue_empty(&dev->done) under
   rtnl_lock().
2. When usbnet_deferred_kevent() re-queues dev->bh_work while
   usbnet_disconnect() is draining kevent, missing a trailing
   cancel_work_sync(&dev->bh_work) leaves dev->bh_work running across
   free_netdev() and triggers a KASAN slab-use-after-free in
   usbnet_bh() -> skb_dequeue().

I have posted v2 addressing both issues:
https://lore.kernel.org/netdev/20261221032225.43089-1-shunsheng1218@gmail.com/

Regards,
Yaohan Li
