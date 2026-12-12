Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080734;
	b=I10jla0mEt8ftxHnRbEE6r6frhYGFvnbTyH/xtM8ozXl/hWjWTKFw7iTwAu02Y0N5nmT
	 d9IIXkf5/tL+bzoIyZ51l5NgFgO7lqrOGzyPAIqAuwYu5thIBrTsrh//DKxoEN6ExGfV9
	 rWR2lKjY6N2OSyZoVYt50gNJbrbwUmlEGcxugak/rV3ziVl4mV8SIR9/cDz9oQYgkloZV
	 6aHzw4tnNrbM9eAvqGV2oQ0GwZMkV0o6fJjIBeloq/a72gWFa2u2H+1CjIgKZEkyrzrHS
	 w05u/3LluqAephfSiAbl68CziWZNlKtD8MX2T/9S6fc2bOuMEj/NI6OT0v9g83ck6IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:From:
	 To:Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=HyU4rC6W9FnF2aTO/R49Thd22fOong0S1eVI7AX/poo=;
	b=hW0NJ2/AB/vQXsUKdG6XuLDSE0uEyt0mscofXk6yTBLBCqODbJlaUvRdunC5VbP5Gp97
	 m9aajc2YQRtmoxPAd0jJokNvLg2EDg8wzP73m4P0ogkC9H7lKny05Hzz76vt0s0SmtOem
	 awfTRjLx/8rYteSOzb+AiDlxqwoAwJ6evUg8P0Km5eooQgfwvYdj7rCFLdIFPLw6quSQH
	 bc5oP4ajZ4eRRQskRr0hVmfVm1anY6+NWJOOqjI285CwHQhG6iGuaegsjZGZoRXVv1YMO
	 XJ19Wna1onIYOQStOW4mPhcM9DKe4MIfNFaChgt+6KSFxtoGaYBeJfAKntL+dU2AnlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=cTlp0+h2;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F66E606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 13:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F66E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=cTlp0+h2
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso14239555e9.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 05:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797080727; x=1797685527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HyU4rC6W9FnF2aTO/R49Thd22fOong0S1eVI7AX/poo=;
        b=cTlp0+h2jx3u2oS245SbCfGgTWqluABVVkGFlhQUlMtUWR8fL8wPTm1knX/OZdqzKy
         eIYLkUugv7PQsmCETWlE90lpkwJnHgrZqUCwC/wvFQRwjt8LMDn9sM81+wfWZkXmhV0S
         qZlv+NJNKiRb6+waT0GFTbskA0hfLk+cpTrWw2soruWta/5MHUjygrQy6NKbztyDbzKj
         A3qcbQY4tF1CAduDD01lBWszh7XV8u0T0L4inHf3vlywfWn9pRNeKpNXmFl0dWplL2sL
         x9PAzsHiX99bc6wG1GccF629bfaLOsWHAYbFV7R/teibbpc1zfYcNighzKQb5xNYqIjb
         xiWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080727; x=1797685527;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyU4rC6W9FnF2aTO/R49Thd22fOong0S1eVI7AX/poo=;
        b=g2fG7crtFCbDc7KbkWs24PUeD6Prq8MYNCcdAkGJJ5qLQSx/3y3IWW8x+taV1glp6H
         V5UWlBC+V/BCd9XGvylIpNByrYLxT7Wk23innNR2CZH6RwWQjm8cW2lGmWGHTPbzVsEu
         5ENJw8m3XjtmkA+qUyyPqSvsnOiT7i/h4O5alEgSpApnys85IJpSHw4GLm7UUUDWFPJ9
         eIaZT4ntFht9Z7yMNJ+0IOccnz720pZF0xIve/+jY4d0KYNNuGp9oeYoNM1P+jzg+/RD
         HViec9DvRq3RyS/92L8VJvAZV9Bj6QYInOvBaI5ei1SOpMsMOsZBuqCG3EAuUE9AMdWJ
         lYbg==
X-Forwarded-Encrypted: i=1; AL+hErGhdutUm0MvXqY+yzDL7ltXGX4AWfMV7vYDJacCLUUkvd5eNvH/W3iyig3HRDjB6wR4tYUUCPI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Kx3QB+9q9ywdHchBiloYZq9ePhOKpU6n1BRnGwpf+hjU5psP9
	/LFXYfbDi01W1OTJHk9dsMpv9ocwCSacwq1X+kljbsG5oN2lYaYGUUBnH1dbdKNcoSc=
X-Gm-Gg: AZFdTZecIWDuX/VadOa1g/euT1FmS16nHsOsDhsT/FYUIW6FlK9biz5LkSRg0MPZ3Qt
	vG9ivDv8fR95cxQ+XNmce626/gsR3vrllOWcT24XaZi2232vCWmPmKcHIuaXwQfTbsEsWlE5Vl9
	edPn7ocLYQVSuhb2oYTmra67eYcWWZ16t73OFyBgmo6+Pc/2ijDzXBf+oFldeArrEf0lot5E/+9
	IUbOVZC1XdGbyQnRzDhFggJ4YmSkkibSDNp6oXaZXb2FCaChnGYRHZORN/C9PpfT4f8zSuYqD0T
	S55PqLtI/UIOyf24g9cJeNQA/o1PeGvGkQnFx0iijFvsEOEakpOtqaMyWxzSKs9nCXMhnWIXlP5
	GQCoxE7ayJ6lvNHzSJqtnfSXmULP52ELI04f5B2ojRGGNWPM+apKHoWULKnqyiJNOay/FYDZA5x
	G3mWR8qTzXx2Y1QMcokP/iTU3+F6dKJOZ/onCN1Jx1VqrIfCbT0UgMbmuZ0VMOSxaOZRWIdhEFk
	+tXKq5PnEGRSGxbP7nwepDzzDK/Dl9y3fyNEewWcnnOWYx59EzSX2K6BwqXF6XU6XTy+vEMdeyo
	rme3/Pk6SdKTEodTAct3TpsU08AHHQwAAS1E3xHBZm2ZFqhJCmhxtf81dJMV
X-Received: by 2002:a05:600c:4f83:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc368d900amr17798425e9.28.1797080726694;
        Sat, 12 Dec 2026 05:05:26 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm111119315e9.15.2026.12.12.05.05.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 05:05:26 -0800 (PST)
Message-ID: <ae4fe65c-5c7f-4165-934a-93243ed16d7b@blackwall.org>
Date: Sat, 12 Dec 2026 15:05:25 +0200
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
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-3-razor@blackwall.org>
 <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
 <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org>
In-Reply-To: <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/2026 00:00, Nikolay Aleksandrov wrote:
> On 11/12/2026 23:14, Alexei Starovoitov wrote:
>> On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>>> A later patch installs a wrapper program in the driver or in
>>> dev->xdp_prog, while the legacy program stays in dev->xdp_state. Use
>>
>> This conflicts with Jakub's
>> commit f564749b3b26 ("net: record XDP programs propagated to lower devices")
>> in net-next. There netif_xdp_propagate() does this for a bond slave:
>>
>>    dev_xdp_set_prog(dev, XDP_MODE_DRV, bpf->prog);
>>
>> So the wrapper of the bond becomes the legacy prog of the slave.
>> The query in patch 10 will report it with prog ID 0.
>>
>> Also dev_xdp_attach() in net-next refuses generic XDP on non-Ethernet
>> devices.
> 
> Thanks, both are in net-next but not yet in bpf next which this is
> based on. I'll rebase on top of them. The lower will register the
> shared wrapper entry in the dispatcher and won't report a propagated
> wrapper as a legacy prog and the eth check moves into dev_xdp_validate
> so multi links get it too.

I resolved 2 out of the 3 conflicts, but there is one that just needs net-next.
The series conflicts textually with Jakub's XDP propagate changes in net-next
(63e4bfec2cd7, 390095fe5405, f564749b3b26), 1 hunk in net/core/dev.c.
bpf-next will only see those commits after 7.5-rc1. I can rebase after rc1, or
the conflict can be resolved at merge time (to resolve: take net-next's side
and replace the static dev_xdp_install signature after dev_xdp_prog_id with
the 2 line int dev_xdp_validate signature from this set).

I cannot simply retarget the set to net-next because it uses bpf_mprog_defer_sync
(32b66b94c86f) which is only in bpf-next, to avoid a synchronize_rcu() under rtnl
on every chain change. Dropping it would mean either that synchronize_rcu or
open coding the same deferral in xdp.

Cheers,
  Nik

