Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197117;
	b=LwDUt6RxhjHhfmmBmCZMDt4k4T/0umF/V19m349XLGzkrGnT5Phd2MaIBuDXCwhAvMwZ
	 6TFMaTsT9MAjBZvCuVGw/nG8KYS1eh1+tppKNAcEoXaTdE4RssfEWGIJgG+NuGWaSwHqg
	 Zms1/rLxRZ8gnzKSVFcXqMaQV0bND2zX9V8tYhd8wBbNxnqVVgDOKxJga5SyJQ8SeT5bg
	 zAVXZC1eKZNIAa9jvbGUyXH52Igajl8cOIpVpByZWbTMqH1QTjIZUS+KurNzItq/CeFqD
	 iwww3J4Ell3AYq4xy+ZYf2RgWfkjKogkQPKTyH9BQ925E/Kxbgu/Q+/Op0nGBEKn5Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197117;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=I4fLOd3BD8EZQta9VIOLIn7NKT6n9m9Cj98eZ9ka2oA=;
	b=2wm3j4G/plsjtOAvjI6p1S20T05PmzKGql1RRax0i8FPR/vIFSWJKE36fCWgJuigFeWh
	 IgstSEe2xl7kvND8DSAG0Dptu/wNyK76oaPMCkN/vOFMlaOXBp3f+rEfnodhDZc9OE/hV
	 WdtStb5SGvP2ottde4wLuPtFWOcsxLRPbVdLQBp0Le8k41gzIcVq+hIWkzTTT5ePRU/v3
	 KDQJkTV3qCR6HR/VbsMNTLnxjGvaFlApx/VjZh84c2yoMSQuBFX/wgUqQkIn3Vp7jVTti
	 OWaWMb6BSMoh3nIVZl+vafRt9BMD7FH6+TplQGw1J8+Jls0+2l9/+aMbXRhe8xxN8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XGWfYe8T;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="ZpJkEn3/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27443606A33A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 11:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27443606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XGWfYe8T;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZpJkEn3/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798197115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=I4fLOd3BD8EZQta9VIOLIn7NKT6n9m9Cj98eZ9ka2oA=;
	b=XGWfYe8T5P4uoPLFR/RLgQqLkus1G4SsTIF1czehgSpAFbT7ZwGbnLrQC+trYgW+loYmMA
	mAv43v4zuSkpOBV5pSMgeWC4MVcPxO9Wvps5pnzsp2x+Shc2KLcRz48hjOUzzRBfu7QowY
	9LMztMOeSQOEkGfe1PyWMvTR+Ty4+GU=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-324-8Nxv-q4oOxKPQgsNbbEe-g-1; Fri, 25 Dec 2026 11:11:52 +0000
X-MC-Unique: 8Nxv-q4oOxKPQgsNbbEe-g-1
X-Mimecast-MFC-AGG-ID: 8Nxv-q4oOxKPQgsNbbEe-g_1798197112
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4f1378d7ad7so2161362f8f.2
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 03:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798197111; x=1798801911; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I4fLOd3BD8EZQta9VIOLIn7NKT6n9m9Cj98eZ9ka2oA=;
        b=ZpJkEn3/uQB+C6DkjypgORJguff1SfuW5Ktl2uKZSeXGJJHh7r8UMgxDtevMyKVxhN
         47Dp3q8IbF8HN+z38PU3PrLP4qxH15hVzOm3LBH64Sjnfe6okyAfPNBr0p7G8murDN/9
         C0+kMeXz6yrSPmcSo1Kjw3QbU53jA+88jc6mHtsLMomNN+BBSi394+veIDONOKHg3nbn
         xc6m9viR0v7LcRerSJpUDbHiI0cDiIfzNCjwKvnKMBGErRxkpZcfXDJWsfV5SF2khOnB
         kpYI6esFJF9OyaCpBY+p1iqlSWUyhFc2L1zxwUvuMHvGXKZnw7bJZgn5lLrOrVsTC0U3
         ytwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798197111; x=1798801911;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4fLOd3BD8EZQta9VIOLIn7NKT6n9m9Cj98eZ9ka2oA=;
        b=nZ8x8FGEvso/Zup3GSxS5oa3raTrUqhUuzQP8tMPOCDNG89ex4Nh3p6Pfb2ZALpLsg
         SJh/hPd3ggjv7nsCpYW2vWBKWmVH0Pb/uqRh79X4I5VvZZxoh6kpJNVcAuYYL6GcLePT
         tGGTK5wSwRAqMzOOOn9tOGTcGSN+f2wpMRvP+pyXZPmXedADKt4TuAZ3Goj5eqMzjBkV
         thnfdNsJNwrkkB/5eJWW89r2hT7sqstYkCb2bNtfd7BnySjP2cpdRyeXVaLp0H1rGwu2
         fAu48itLCMAkx7jLv3HAKDBUFOFY1aTGRJBejFcEGVhgrdvg7bVm3HPtQNCxXEESlZhY
         3pIQ==
X-Forwarded-Encrypted: i=1; AL+hErFBtVcPfgG4W6PdAUJhQzBrCzaTLIvB4HAcTHsynL+KbTi8poYObL6dpegFFY8gF2a1/H50Kf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO1lhfErIbiK2eOAsVNcXeUAjKJgHh0S+AKNBjXJncgFbbbDz7
	VWBVntLGOyl3NgJ7X8nsByHH9RyDkSkGuhh9y8pme5Gu8kkS2URqid3/B4inwGOaYBVp7Mmt24E
	6CPmhqAokfXQmItHG4Vqzvy+yRXlmYFfAiQCJsv5uUN7OgwEPt1Y9J4o67w==
X-Gm-Gg: AZFdTZegnY6Uwn8Dd8hNT8j598W7GQLTdHofmliIHCJf32HdCG1OTcoWi1SZbJt13xh
	ueYpk1KaRMpXhVajYvLUvhxI/oCc7oiKmygzQ9oFmZx9a+iTkZa/MiJrsRZWxHZ5naEd7aCsvtM
	6mLQ+snnCkmXl9DaXgfcJEw9pHl0yO1fw1JxZxIa+zu1y9bKbWeycHJV3jUMziYrrZJbYZfIrFp
	PrKKEXgq8JJd2gDg/WxBfd0JO93A246cyrrw/1pcjFY5+m1SuPv5zoDsDqLwIIcSK+WkBZ0/f2O
	dOwiEBprgHm1yGO3z7ypfPE1tzwii8U6bec5/AOFXbBYG6Ifq+ncPY1/14y0QIabrGA3N7BjLPC
	YHjU+bwzinCgjWoGDSndqDRB9tgIpCfKJDmrmt5gWzX1Z5/JlODm2Yvxa
X-Received: by 2002:a5d:5c81:0:b0:4f1:4e69:d04c with SMTP id ffacd0b85a97d-4f14e69d18cmr7675840f8f.38.1798197111589;
        Fri, 25 Dec 2026 03:11:51 -0800 (PST)
X-Received: by 2002:a5d:5c81:0:b0:4f1:4e69:d04c with SMTP id ffacd0b85a97d-4f14e69d18cmr7675818f8f.38.1798197111171;
        Fri, 25 Dec 2026 03:11:51 -0800 (PST)
Received: from localhost ([2a01:e11:1007:ea0:3f34:c91:96df:95e1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm27272332f8f.26.2026.12.25.03.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 03:11:50 -0800 (PST)
Date: Fri, 25 Dec 2026 12:11:49 +0100
From: Davide Caratti <dcaratti@redhat.com>
To: Inanna Malick <inanna@recursion.wtf>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pedro Tammela <pctammela@mojatatu.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_nat: release goto_ch chain
 reference on kzalloc failure
Message-ID: <ay5PdS7NwZ3aaYYP@dcaratti-thinkpadx1nanogen2.milan.csb>
References: <0e693070-16fc-4dd6-ae2d-c8a2cc9f40b9@slotpi10m24>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0e693070-16fc-4dd6-ae2d-c8a2cc9f40b9@slotpi10m24>

On Tue, Dec 22, 2026 at 01:35:57PM -0800, Inanna Malick wrote:
> In tcf_nat_init(), tcf_action_check_ctrlact() looks up or creates the
> target chain and acquires a goto_ch reference via tcf_chain_get_by_act()
> when parm->action specifies TC_ACT_GOTO_CHAIN.
> 
> If the subsequent kzalloc_obj(*nparm) allocation fails, tcf_nat_init()
> jumps directly to release_idr: and returns -ENOMEM without calling
> tcf_action_set_ctrlact() or dropping goto_ch, leaking the goto_ch chain
> reference (and keeping the chain pinned on block->chain_list).
> 
> Add a put_chain: error label before release_idr: that calls
> tcf_chain_put_by_act(goto_ch) when goto_ch is non-NULL, matching
> tcf_simp_init() and tcf_mirred_init().
> 
> Discovered during an AI-assisted code review (Gemini and DeepSeek) of
> TC action init error-unwind paths and confirmed by manual inspection
> against tcf_simp_init() and tcf_mirred_init(). The kzalloc failure path
> was not triggered at runtime; the fix was compile-tested only
> (net/sched/act_nat.o with W=1).
> 
> Fixes: 7d12057b45fb ("net/sched: act_nat: transition to percpu stats and rcu")
> Signed-off-by: Inanna Malick <inanna@recursion.wtf>
> ---
> v2:
>   - fix Fixes: tag to point to 7d12057b45fb (Davide Caratti)
> v1: https://lore.kernel.org/netdev/241af61c-b1cb-4748-8d4b-9a27cf4ec000@slotpi10m24/

thanks! 

Reviewed-by: Davide Caratti <dcaratti@redhat.com>
