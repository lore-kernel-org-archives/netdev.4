Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715890;
	b=tgL9Ta+/WENqZdYV5O/ingfDa7QSWsikFQ3USc+ebi8pK8AGPPSmJpy4PCX7vIFGZXx7
	 WbymTvEQuO+7w773hMf3HVffLF2L2p2dYqQY4nmf8LpXw8bav6uVsxX2uYeeimw+L9Xx4
	 EfgAragrkfDQCYvwuF+oKivYSoxjZjjtvckvmRcb3Ze0M34rVWs9nN9k3iZjea1n5x/+7
	 YaOCSn/KkEwCo6GEs6uVJ7KXJZ1kMsg15rRHHLYzGdu+I9HPIuyKWkmGJC11yXTVgc0k7
	 PbhUsLZur22GTJsdRFPco0l1DRrajFmhk9tfJ72IsIjrF1k15cgp2DxtbqXmXqVU1lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aDhjMZVMVO44jwXexkRkW/lscYnl3jJ/QBPTzM5qXKw=;
	b=ybtawQwFhcVerCyS0P3GgNmgPzakxfHe5UG6t79h2Ma10Ov/SIvm5ydZ29+1ovlzJP+N
	 6bqsUmaQzZtRiXkXxNHBIEUOoAni2awVJSjjTe8qdRXeIj8yVVicAYOtyUXaWEH+koGPT
	 SpcjvwrKrnaKkZkR+/sFBPA34EjYMJi25sVYcSEhYlJkywOzMlESoQZpjTxubIcXyqZM9
	 cjypZ+fa5xoNj7CiGHcishwEDgVceBUTh9+G99R/tqjUfRtIZIrIfJPBgKgBEuWVEeiDf
	 Ex94qmT8osHueFNM54eJGTrBNYOIrowG39T2BlZqgjn4NgY9ydsJ6jD5MB52QH/advQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=WtTMRWW7;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8485606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 07:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8485606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=WtTMRWW7
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso3035052f8f.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 23:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796715888; x=1797320688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDhjMZVMVO44jwXexkRkW/lscYnl3jJ/QBPTzM5qXKw=;
        b=WtTMRWW7VZ8/duKV07FWqn4Fd3cB/6qS1AOSNU4MKVu9DYfA9Fj7XXFfYwzpNEB77D
         OgNFplSH/Hi5IU2GvW/AN6G30ECpv8olfyJU8ExDO3MU5LfzEJ/kRgqBlYDzIy+wSXrl
         2SYComMxiA4RwKQJ+HxFJGY3iiSKs70lm/Ul1SA6qIfeRx+hQCg2jgo9pYRM/awQMmay
         sIG4+9dHsZLQ7hAkoxi0LAfPi+ZXRq3IafEodTswQPV9X+gT9YgmlqJBdyHjOpNdh7xB
         aIfGG4t2/f1AMK3ja/JUyM/loqe0lGMh15QhUXideSrjH/Pg1xnIWLif2TcXnoj/jWp7
         UCIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715888; x=1797320688;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aDhjMZVMVO44jwXexkRkW/lscYnl3jJ/QBPTzM5qXKw=;
        b=yShhAx3gj5JmPUQSEUoACDx36oEjhQ6/WhWHoanfzzKdjPTHTOPj0NrynBjrZhrINd
         q/KW/AMnzO/d9h54ckXuH/ZyB99inY75HYKffYbTwOl0OUYeqB/TseIUqR1XTajbll6x
         LjHELOV0KispHwPXidlQ/SMP7lhCk+qsXblZP173Gd9nr7NyUVLHu3Z3PQ/Ys35yrQyW
         pEMKoIurBu06bWVTkMCzEBjPwe329KRAU5+88u3EZkzNtFVoIeCOi64tDOuwUrmrf3hw
         8aJ/uq9l1N4paWCmLvjka8nAx3+zs141V5QmWQExrLfxb/Qym3cUE8smSPDswM85GDgQ
         MPZQ==
X-Forwarded-Encrypted: i=1; AL+hErGSPGc5N66VJFz1Vkiu2BL/ibmClUJta8QQtYW2vMGESesIlcKtvlS5tmwtlru4n4LQqPZwwmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtW/HDUNYvMZdekdKtzKXJh5GjO2FZG4aNkkQ/+r1BbMZx89MB
	5TXQNapat/H+DECjPsh7U3V0nSs/CXsv3wEw5IFhw/MWvpfYlxHQtKeD6Iebi7jtxgk=
X-Gm-Gg: AZFdTZejBLYH5NyRW0106h1soRWS2TKiXRX4rMCFroaExTeHtwL83+ZOe1UozFv1v0s
	qfxn7sQWLoDUtBY9J8xCipBBIrS9Wmme03qFq/nG4nQK3W9YB/y5cCoQT1bkAa0613YIICR0Stt
	iqZn4g9dvcGPwUHOYm4H3wtzdlQLU8/AJ+KleRsIBV3Apz1p/WXOzCiHZk52a3JRXDrZj1Yf3xQ
	gJyueK84sPn5OZddGAx/hX/eE8TWyapmpYdphp7Pv8/1pXaJE17HnDDskpC6M+icgzNo/8aOGFG
	PJ1jb0lnNS7F+nKg3XLwYXEZaPxOqIndu0+TNanTXWrb62/UaYX0H2Frm85lzK/AOyfhgi3/ncJ
	x6ZwI77PYIdMX2rQpFmJ4chEZq+8Zw3WyHPVYZuzNOOmTw1GntXsOZqOvlTibQNwpP+KLm60AlW
	a18BOC4HpW+M7DR0AgEkTVHmfLBJXVBcZUNR/n9FHqQtjwS/Rsl9fAWtlIT4pwksWaZs7+gAZan
	N3dpBd+QLKqAmV9+OCdoDf85Lp4WCliQj5BJCtBSlRW18BzsE+dY8iM3FP9qPLaWFXLqVlPXY8C
	ebaRgfLaKJ+sh3Ye6pHmi9I80IJzQ4QEgKsePCm4HWjqR/yZFynFt0cGhg==
X-Received: by 2002:a05:6000:29ca:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4d1e9c1552bmr19599208f8f.27.1796715887624;
        Mon, 07 Dec 2026 23:44:47 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm29096159f8f.34.2026.12.07.23.44.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:44:47 -0800 (PST)
Message-ID: <4f966247-822d-47ff-b08f-11e8269144cd@blackwall.org>
Date: Tue, 8 Dec 2026 09:44:46 +0200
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
Subject: Re: [BUG] net: bridge: use-after-free in br_dev_xmit() when
 skb_vlan_untag() replaces a shared skb
To: Dingisoul <dingiso.kernel@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, bridge@lists.linux.dev,
 netdev@vger.kernel.org
References: <20261208004820.3727920-1-dingiso.kernel@gmail.com>
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261208004820.3727920-1-dingiso.kernel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08/12/2026 02:48, Dingisoul wrote:
> Hi Kernel Maintainers,
> 
> I hit the following report while testing current upstream kernel:
> 
> KASAN: slab-use-after-free in sk_skb_reason_drop
> 
> on commit: 55b53566aca7 (2026-12-06)
> 
> Root cause: br_dev_xmit() -> br_allowed_ingress() -> __allowed_ingress()
> calls skb_vlan_untag() (net/bridge/br_vlan.c:593). Its skb_share_check()
> clones the skb and calls consume_skb() on the original, dropping the
> bridge's reference. __allowed_ingress() does not hand the clone back to
> its caller, so br_dev_xmit() is left with the original, whose reference is
> already dropped.
> 
> br_dev_xmit() therefore keeps using the original skb and passes it to
> br_flood(). The port's ndo_start_xmit (dummy_xmit() here) frees it. That is
> the "Freed by" stack below. The other owner (pktgen) then drops its own
> reference on the freed skb, which is the use-after-free. The clone is
> leaked.
> 
> A similar bug in the receive core was fixed by c0bbbdc32feb
> ("__netif_receive_skb_core: pass skb by reference"). The fix below follows
> the same approach: pass the skb by reference through br_allowed_ingress()
> and __allowed_ingress().
> 
> Proposed fix (not yet a formal patch; happy to send a proper one if this
> looks right). With it, the reproducer runs clean under KASAN (also with
> several concurrent pktgen threads), and the frames are still forwarded to
> the port:

Yeah, I know about this bug, it is not new. Please send a formal patch.
Just simplify the fix a lot, we don't need this ptr set sprinkling all over
the code, __allowed_ingress() has one successful return so set *pskb = skb
immediately before that return instead of after each helper call.
Also please target net-next.

Thanks,
  Nik

