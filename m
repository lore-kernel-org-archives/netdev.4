Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928841;
	b=HvtqVlv/r94sjrIM7waezIIo2J+gN4xANlwNGSFHlJtnXVMzwQ05TXVH9yiRIcjwteGD
	 amo/kkcCu/U8S+InPJPdJpqlW63AM+98CyExlGAq/ie4j066BOFCEWROrMbXTKfdYsTAT
	 WwKAOHq+PXgUuFAa7pJMTy98fBe8DaPc3gIZnFWnZkSREIV3B7vMepDAjGD0DfxMDoNlG
	 97+l53qDOfY/fx1bCQge/E7c7RgxvDLTBQLHhRsLzfVBn4dZOtZzOcgD29jZ4oBHvckxH
	 Mv5XUm2hqkwMLImeyCrtJKtU2Z3IIFTQyKEWSMEIIuUmCNBcvmH7ZPeQvP3Q1lUdagw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928841;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=H5kWIRwjzKflZEt1uu1YI3pa/Sp5FNP1SiPulM/nnwo=;
	b=wXHP67ParxOG3HvxknNUY5dQWgy1ZnLSG+eJIlMtCKZu8tlxkDiLwt1sTRbymOIB0T84
	 Ss6iakZDj6cG+lKFJj2UmxMf68GqCuc6rOoJQysBi6AGCCI+hwYbhWZXn9OxHTEHtMy5f
	 10qYytojWDBVk7sRBsU94eS1wAC/ETB/SO6CuuKzIjphEePKhvjvqWGZ01T4GSt5ri2nV
	 ZmS3vnCkG4P0hiktNFxZFLsAA0rswJqd37xXKGh+dP3QS/AHLPIbS6wz/n+SKcO0FXloN
	 DRMqGeZ1ExgaYHOhUop8YRhCSt81TBPbxrOHN/bWlEK47GY2Bxfpzs5VNmyqB5pdZeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MrOOHPcZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HPSdFZca;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC92606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MrOOHPcZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HPSdFZca
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797928838;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=H5kWIRwjzKflZEt1uu1YI3pa/Sp5FNP1SiPulM/nnwo=;
	b=MrOOHPcZQyzytOANh5hTQE9sckwoVCv7gjX2Nn9FHEHlYlLxv07219y5ed6BnPOv1PjWzm
	IDgncUgsvMwRMyhW+8PbsT+INXC06+S0inK5nntAJTJK5bH+Evpeh2/TmvTdwqBZdWnEKm
	BLskK3wX+f61OGwE4UHA7B4X+dxg0qc=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-328-8WiUahDMPUyuCnCCFOXmiQ-1; Tue, 22 Dec 2026 08:40:34 +0000
X-MC-Unique: 8WiUahDMPUyuCnCCFOXmiQ-1
X-Mimecast-MFC-AGG-ID: 8WiUahDMPUyuCnCCFOXmiQ_1797928832
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bdc05dbf05so4332845e9.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797928832; x=1798533632; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H5kWIRwjzKflZEt1uu1YI3pa/Sp5FNP1SiPulM/nnwo=;
        b=HPSdFZca+xB/eiHayUqzBwHrkKXlavFaHadkZNLz6s/Rst5tsIyy0f4rzD4ADcYMkB
         ofhBfQy9KjR9nqZfyB0WtD+DGPGuqqTtupLCDxeJXQt+O/ZxRkuHXSEJfxd9V8DIOHBC
         7luv7vFTR1WGXuFyZFkvv5OwkGomltEhYKpcKTE/U7rsfdjoveab6LzHj2jwiO5vTZVR
         RyJRT7bZy/gIxnPkmROMgsWWL0gyjil4hiAXNOsgIExHZWKw8CZ5wqkFDXz6jYTD2bUF
         JyF9nwmw4BuNCj67ZjOIWsjXa+6/ShAk2PxSyMlW1gfHDFsk6uIvlXBZ0pIl1P3ph/Io
         zKlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928832; x=1798533632;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H5kWIRwjzKflZEt1uu1YI3pa/Sp5FNP1SiPulM/nnwo=;
        b=wZLB+pTW8kNE+loJSLaKRilrWei+d60puvp/zXPRVU0IaFgedo8+fr28UskyvrzSum
         7Tmyh8n0SWXE1Wr+dnubG0uKEjZuhlhhkLQtGv+shPHsh3GYM3iS1I1rGMiP+nAUfHhV
         emFi04iIEg38diPC1s9UER12hUyLldf72wVSDPFDLe47zRwuL3gzkIB5MJBThzegr8tF
         NB+C50zMwautGurLujZHCSwBS+ir9ytexGvPwWrDrlN2ikYlj1KnlH8Q6Kp6octgcqIn
         1az0V6UW9cb2PexuWc4ukTdTBRJYAuarmqMGF0ee2bKhSPmCGGl0NBLPo293ezaxSv8G
         ITdQ==
X-Forwarded-Encrypted: i=1; AL+hErECk95u+ovDx6JX6imW8LrZlF2JTwWVXA+wHFXYLDBRqHbKo7SqvXVmMIXMSLOgUnDLsLLfxMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf4pmrDuwvTBZYCrWhnb2G2fkDLtZ78ibc4ZkrXGs33yugJEGv
	EKU0AxV5/+G3Ze5PZsgU2TR00lI1o0M7D2FHyALB/QfjV+XvBE/VF9z0pWhtYL7iPdK1vdRDc1O
	bvIjKhEHIzwBIcWF2rxkm4wO8zejAjkgZw+ucKSjwU3ARIDmZTRYjc7MuWA==
X-Gm-Gg: AZFdTZcEzthIeujhqRNFnnQG2zQk87qZkx7f3hHWd/XVhNFSchsyOuK03ZylyUwvCE2
	V4DmRZ2CWqvWzJLCeNtaIZdaPWtM9wl/HWHY7jxQNvFeRd+6XWDfuZ84QMzAxYooKC1QIYxK6WE
	30kHlU0pAGc8SLjBTRtCYEumTUx7hia63Mald3Ffb9Z8oWGnsqah0/ha/q0Cd59zmpjsInVvNwy
	qfVu9FR9PVCmlpVrQVbeIBMnmU777HVAPNF7orPgia1OmLcAt8I6yrp5FGPTMPtdgCFylNYucre
	ZYiXI67Ei+C7NdKIvvHO/dppCFB/rKgjptT7HhKsJRbmNLp/hyzH6SItCxq7QXOGjmGMU8j/Vae
	a6hvwml/9Ol2klK/Qrl8gnBApHTk9cGXtnzcL2lBdzNwgOIej8dafV/tIyg==
X-Received: by 2002:a05:600c:c4a7:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bdcf8b9130mr22855545e9.25.1797928832241;
        Tue, 22 Dec 2026 00:40:32 -0800 (PST)
X-Received: by 2002:a05:600c:c4a7:b0:4bc:3081:996 with SMTP id 5b1f17b1804b1-4bdcf8b9130mr22854825e9.25.1797928831314;
        Tue, 22 Dec 2026 00:40:31 -0800 (PST)
Received: from localhost ([2a01:e11:1007:ea0:60e2:dbb5:afaa:94da])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm255338565e9.15.2026.12.22.00.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:40:30 -0800 (PST)
Date: Tue, 22 Dec 2026 09:40:29 +0100
From: Davide Caratti <dcaratti@redhat.com>
To: Inanna Malick <inanna@recursion.wtf>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Subject: Re: [PATCH net] net/sched: act_nat: release goto_ch chain reference
 on kzalloc failure
Message-ID: <ayo3fXS_EqHYQf7Y@dcaratti-thinkpadx1nanogen2.milan.csb>
References: <241af61c-b1cb-4748-8d4b-9a27cf4ec000@slotpi10m24>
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
In-Reply-To: <241af61c-b1cb-4748-8d4b-9a27cf4ec000@slotpi10m24>

On Mon, Dec 21, 2026 at 10:42:58AM -0800, Inanna Malick wrote:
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
> Fixes: 1e45d043a8bb ("net/sched: act_nat: validate the control action inside init()")

hello, thanks for your patch!

LGTM code-wise, but there was no error path after tcf_action_set_ctrlact(), before act_nat
configuration was moved to RCU. So I think the "Fixes:" tag should be

7d12057b45fb ("net/sched: act_nat: transition to percpu stats and rcu")


WDYT?

-- 
davide

