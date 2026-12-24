Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119441;
	b=SweqG/MS6epnc3u2jf5GLLVnMbsJVuvmtd/saBOPrCQwC4M9HkpAJRBJDOiS1oRknb1o
	 3TxUbhHx8iZymsAMxnNH7HE1Hv5BGwioexMOXeDSgNSH+C9ckp/LviKMzEdYdLqJREHKO
	 GbRv9fr9xhMLoEJJ2TUR/ICnXPO0hhE1S8QKRi1VNXnSNCq+9OizULR2v1V6Z97r5fBQe
	 5Tt4HtLUsg4zzMbnE8l6d9ukmt2jqDti+jmh5R5eSxwj3MSGZrNVb1VJVpfuxF2CAW98j
	 9jvlhWER7ix0Ep2gyMtHcqMIVHVaDXin78Jf2+555929OgmJqFM3FC89Wf7HL6idC5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zJbIPZS6bn7IYaa7pjpIGYCZ6EQbGW13NIV8p6R5/NY=;
	b=afR3jvDZOA94tFbdSpUDUJ+jbJ7PdlCxkAzozUsN+rlhs6h64sRW/5RYRNTewflqnTSH
	 C1EAOEahPiWbCpw9+hlnVWrYMDH3xTHlbpYjFoCNtpAV+Kh2ip6shgew+Y8EQg701xYag
	 yXGSGVYdEnfyi8F15+aFhie11bEjydiE0MHrWhMJya4qUdVzvlmpmbKOah/ZbZVxT8nVv
	 NmUhrzJrM8O44u6xxV9ugDdQylmvl3YRNFLBdPAx1LBh/s18GYOxIYxMiVcHo+YR/iZcj
	 9S9iWkuWy+s12V3cVICmnh3ADa5h6UVxUiXsfPVv/S0tgD7cwodnicqSoJnLVs4JsZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=o1aeqViq;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D49D606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 13:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D49D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=o1aeqViq
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso5654850eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 05:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798119440; x=1798724240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJbIPZS6bn7IYaa7pjpIGYCZ6EQbGW13NIV8p6R5/NY=;
        b=o1aeqViqK2u6n5efb3XpOZfkFVZm+LsDjM21F0luC1JZo/DZyWKlASaVO9ts+LyDvg
         US/9zJMK26kieXEfIbzqpwdORwn7l5eNdlFlTATwwZNoXfamsWfkEblsMt+w3ND8yn3a
         lCApT8TRvDH8fNglZopqeco/VMuB3ycL+PMjE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119440; x=1798724240;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJbIPZS6bn7IYaa7pjpIGYCZ6EQbGW13NIV8p6R5/NY=;
        b=t0BF8dRAviuxjNVTQ9t5RZkAfazr+QJX+VIdIdWmQ377jcaqF7EvKt9/2g+5ak9l29
         kb/BfP2i6PTzXkD6bCJU28V0CVJD6RUAGQiQ1xlMkl7BUCwVGPO4AWgH3pxRarzMx/vW
         Y9m2EoNB9LFHnhWPEQ7g/e61IJqQobvbyR6hGI+zFTeDNB0kQ04WgBc7ipQ6FmSFju8+
         BDyNyrRCGFerQ7viSe+S+C+PMd73nGMM+47eZUYvLWj7xEhozls09qahKSXEXJg/S26T
         d+dJFCGkdDw2BI98pIrSCizIyRTMCsJzLyvi0J2Nwrk2LBfDZCuA3Blvr8ZYwpGLV+G+
         Cdpw==
X-Forwarded-Encrypted: i=1; AL+hErE2Vj1upfNQE14mK7qz8qyKVdOxrTUEMTKkx2Mg9FhQvGd72lxYSz8/coq9QYXop9TPxwXtjzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfqCrhQl2rI3eTIcLaNPpTfZASy3HRZjCyPrRkmJMQ5+8rtWaP
	emNmMDj7VBuSB9rhADbLT3py/SbaDmyfqjk7S4phraxhnseJxCarlqKzTlLdbZtykg==
X-Gm-Gg: AZFdTZcESFvABnnnEDF0u2ebAVLJQjIvosIv/W3KHzZOUqEChO49ZHAEXupXsd//lqv
	42CajkgWbZ1RF3usqCOLjn12a0NiQkV5VIt6Sn5tosdquKHsLPdC8Eitf+dW/N69aNrC//+1Lzl
	m/KVsO/1LEpnmg9KN0XqU7vMwS9O/5Hka64LFvHcjCoPSPN/TL+bMUYi+ksrKcYxvDeUWgWxZn0
	GRbbzNUYSE8KxdCnp9osIn0YenDpsgodxV5w/tEmx9LROBBdPdLXKdcXXvSwPH4eSXxAbskyveI
	6eOx8glfb94ADg6j63+BUGhbrHw9INVIU42EcwYQ5f2a/x/AORV/PFUi+FRKT8+QpUCatfj9mTQ
	cVTTlAS+3GyRoczmjy6f6F/Esgd4stiLMvMvJIoIL2CIJyOd0KuTayY9R/lROJ7GWofAZrhO0sz
	lxSb7xyq8ofk1VlpGy9MwZiR80kqb7STwJjO1NGsLTvjDGRQCk4JE0lt915jfs2QpoCPFcFlEiu
	ODOb8dSsY7zZpXrHBxBzz1YIB8SKU66/uB6FIvC4fEj9E91nN17TeNagLg8ptAHLL8Vc/Z84Oz+
	pjHEsPE6eF6rFRk+vTyf+kLMqZa6sZ0EWhzqUtrm9DhVKYEsrUrWA7YpO2yI
X-Received: by 2002:a05:701a:6951:20b0:1c2:a14d:7eab with SMTP id a92af1059eb24-1c9b76f3770mr8066585c88.10.1798119440355;
        Thu, 24 Dec 2026 05:37:20 -0800 (PST)
Received: from ?IPV6:2804:14d:5c54:4d67::1c9d? ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm48577785c88.15.2026.12.24.05.37.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:37:20 -0800 (PST)
Message-ID: <0d77fb68-f5f6-4b4a-98d7-0dc6f076425e@mojatatu.com>
Date: Thu, 24 Dec 2026 10:37:15 -0300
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
Subject: Re: [PATCH net v2] net/sched: act_nat: release goto_ch chain
 reference on kzalloc failure
To: Inanna Malick <inanna@recursion.wtf>, Jamal Hadi Salim
 <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Davide Caratti <dcaratti@redhat.com>,
 Pedro Tammela <pctammela@mojatatu.com>, netdev@vger.kernel.org
References: <0e693070-16fc-4dd6-ae2d-c8a2cc9f40b9@slotpi10m24>
Content-Language: en-US
From: Victor Nogueira <victor@mojatatu.com>
In-Reply-To: <0e693070-16fc-4dd6-ae2d-c8a2cc9f40b9@slotpi10m24>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 18:35, Inanna Malick wrote:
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

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
