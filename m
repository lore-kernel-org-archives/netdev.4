Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026498;
	b=JonsUsvX52hGkQfcs8CVmKjTSiSWcoqufwK/TdeFvX60YwwZyJnXs6Fm3euqjPjBvQtg
	 TSWcl+LUqxcVqn4B4xY8AI23lUckelsTmJbEAicFFjvpikVzLyadL8FXfPMtU8gpnTJuT
	 m7uu/1GnemIUxrd9ObirxzGIwtIsmHp46a5yvVdil5avrC6lkOXL2ox1FQg0Gl2AyHva6
	 4BlB6g3jRD2WZpHin6l5gX3Ox8X8v7Jcr42ZBPnjiwWVsOkKeNPcyX1pDQ/LNWO0QoEVX
	 kyYZ0HOf5lnLf/Y6ymYeI9vdLYGMhcMxVRBhfzWo9hU34M6xJjJPupNgAdaG3xZz6jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iA0zgWwgOc0VdIfafp7Ld/vJBaN13BjUBOAnTXv3ieY=;
	b=xKaZrJuuiMYXViqSXPMLoEx/V4/hT9h8UNn7K9p2crGlvM+sXN3KeeFPHptZC1ZN7HRZ
	 QnxHQdIImxr/kvEkjGuUm58Kj5F8NilUnqltZwdBQWO1IN00rXWX4qWEljXdrFhRij3CD
	 Pkvdblh8iq6HxPZuUFcStFGeWizvpjHScg/YBeOdWf6R6Q0uHMZdlMeM6J/SF3UCrGKSJ
	 Kzplnly+jbz6WjKcp5SPN1IPjg345UgIpTfBQRi6j+jQgEpeCsW5AV8FfD7aL6el9W6Lm
	 h9AD/SZH9/7OXrecQXkQ89b8gYxx/BotATHHZZyTas4FLX2CNK32+X5lcFY7kBTPqeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Y8xAkwpl;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E10606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Y8xAkwpl
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2e1bbb7dso8355935e9.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797026496; x=1797631296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iA0zgWwgOc0VdIfafp7Ld/vJBaN13BjUBOAnTXv3ieY=;
        b=Y8xAkwplcCLjhVjXBJyay4gODmycznBWJGgha0HGCqSctME0gQ2sngNbDwi7NiVssM
         6446qH2nI1vHQGFmu5hBwMh7hWLKg+TnlqCcbqozQ1+YfffbXByFrhT7TzqyJX2ZVtqn
         S0BmVq8oWZdyLs4aOZqod+D7Og0p4Khiayth21hpOGIA/o51R5jGH8EildwEqhhNV/sU
         RxFu0rP9n1srAhfFaCXb2jQDE2jgVRwVl+rE7DEvrn6i6v+w02ZnxRCeBEH59WVszGMt
         ctb+jyMVPImYNLUlO7cunJ6MEu1J+8g9mieTlsAYMXA3joxNFVoTUnNEl1t5r8f4W1kd
         hVPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026496; x=1797631296;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iA0zgWwgOc0VdIfafp7Ld/vJBaN13BjUBOAnTXv3ieY=;
        b=sXX4Eg/p4HoYAy6uHw5djtE3PdDj854Es+eXlAnPMFCyksHKwTSKr9sw+r0HPI/JiF
         vC9uM79WQuHFP5Q3efd4ZujwLfCxmRHrrmVEJuDwtUorZjDkOctfii6BuQ9FWl72SLv2
         VxpUu/uPeotgjEdUcU+Bi3yh7litdBc3+rYM4LHn3+TEpyKzRnken/l9+RNx8qGdGb2Q
         89u+kThGRXWunWE9svtekNysHEAz0zomYpxsZNpJhqURg621LlADKyeXi+cvd9NH/jRI
         Wv+VcVnnC6hBJFU26pv5/UFplwefIayuoy5I88MCMZln9vZWcR3Arxm8kFaTamiCB9td
         ShYw==
X-Forwarded-Encrypted: i=1; AL+hErFWGC9WRYlco4m9P1BVGenwR1/JPeArL/LEdS2V2c9dxnLcCTpDpOZraMzebMjanSSLp9g5nvI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Yyhrs/QAFXU22DfulsJb/FjToqnA3nUPd9nNdbKYh51oMchnO
	IZz/EdQumrqCh3tjhuWDn+iXa3IOg+KLgyLkAmbk7fHOO1DFQq6tASshLvegYGoizDrYuxXaQ4+
	kQrhj3eI=
X-Gm-Gg: AZFdTZf9vtuzhzYMaD+jO2A0otX8BGfjfZ2/zQsKKAv2uanvh9Z2cVxXWf+MNVDww9H
	B9Iqc3f8icN2YhPz5cTYCuDRHdb9ev+6b5o+3gVZv9ksXarg6ULX5DX09Y+WEN/Aq/nD/E4MZZ/
	/hplSUQlSP2wHUKjeB4HpxSw1Bw0+5JqFUU2yQzpMSJuFngqib+8Sr4YmAHZJAepqHwQ4EjacpU
	VxxMsw5aKAmv2v8dVmHHqfIFJCT4Dl7R5AO0fDVZ3vk64TQUGzEA2WHBz/lRCw/LQqr2I+ru9c9
	HSLHHpANg81lGSRCrincIpDkamdohRYOrTajFmKFLS9zn9hnQVcl+bLhEAy6KK46BX89oQV5Qmk
	YS9DqJRb7PzPYAZw5sAVU6zJcoqiUxrQ2Ua6NlHnB6Jg0ej8iyz8wHAGitKcQQy6ZX/jgy4oRwm
	S7vrfJ5AdZd7VPcWinRYwRI0sk9xeodE4GVyVM7aIAwooNrvbq9Ut7mylVXu7yVVPGfOR3sG7E+
	LC8RnyztEOgbzX26yS7P6/XWKc1D0HTXRJMsK2IhYL707d4x56O8FAZ5LJOuq3TzQDVimYSTdyD
	iS6kHuZIwrR/N4i6ljVdRz106QVg+COFy0zIZV0XTKzO4ypVY9+/kk0o2cY=
X-Received: by 2002:a05:600d:15:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bc27a30da0mr78935765e9.26.1797026496577;
        Fri, 11 Dec 2026 14:01:36 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7836f4sm75444135e9.8.2026.12.11.14.01.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 14:01:36 -0800 (PST)
Message-ID: <df2a0955-ff85-4e89-8b78-b3d98b983618@blackwall.org>
Date: Sat, 12 Dec 2026 00:01:34 +0200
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
Subject: Re: [PATCH bpf-next 07/15] net: support XDP multi links
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-8-razor@blackwall.org>
 <DNI7S40CWTPP.2KBI8AL7RQE4A@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNI7S40CWTPP.2KBI8AL7RQE4A@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 23:17, Alexei Starovoitov wrote:
> On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> @@ -6771,6 +6782,7 @@ enum xdp_action {
>>   	XDP_PASS,
>>   	XDP_TX,
>>   	XDP_REDIRECT,
>> +	XDP_NEXT,
> 
> An AF_XDP prog that shares the device will do:
> 
>    return bpf_redirect_map(&xsks, ctx->rx_queue_index, XDP_NEXT);
> 
> That drops every packet. XDP_NEXT == 5 and action_mask == 3 in
> 
>    if (unlikely(!bpf_net_ctx_get() || flags & ~(action_mask | flag_mask)))
>            return XDP_ABORTED;
> 
> Bit 2 of the flags is free.
> Should __bpf_xdp_redirect_map() accept XDP_NEXT too?
> 

Yes v2 accepts XDP_NEXT as the fallback (XDP_REDIRECT stays rejected)

>> +void xdp_clear_redirect(void)
>> +{
>> +	struct bpf_redirect_info *ri = bpf_net_ctx_get_ri();
> 
> This will crash when a driver runs XDP without bpf_net_context.
> 'ethtool -G' on cpsw with rx traffic:
> 
>    cpsw_set_ringparam()          current->bpf_net_context == NULL
>      cpdma_chan_stop()           drains completed rx descriptors
>        cpsw_rx_handler()
>          xdp_mprog_run()         a member returns XDP_NEXT
>            xdp_clear_redirect()  NULL deref
> 
> Same in nicvf_handle_qs_err() and in mana_poll() from netpoll.
> A prog that returns XDP_PASS doesn't crash there today.
> 
> bpf_redirect() and bpf_redirect_map() overwrite the old target anyway.
> Pls drop xdp_clear_redirect().
> 

Right, the redirect helpers check bpf_net_ctx_get and this doesn't.
Will be dropped for v2.

>> +	if (xdp_mprog_uninstall(dev, mode, NULL)) {
>> +		xdp_mprog_publish(chain, &xdp_mprog_empty);
>> +		return;
>> +	}
> 
> An error doesn't mean that the driver still has the wrapper.
> ice drops the prog first and can fail after that:
> 
>    close(last link)
>      ice_destroy_xdp_rings()
>        ice_vsi_assign_bpf_prog(vsi, NULL)
>        ice_cfg_vsi_lan()         fails, xdp_state[mode].mprog stays set
>    BPF_LINK_CREATE
>      xdp_mprog_attach_link()     new_chain == false, no XDP_SETUP_PROG
> 
> The attach succeeds, but the prog never sees a packet.
> Pls clear the state on error too, like dev_xdp_detach_link() does.
> 

Ack, v2 clears it on error. A driver that still holds the wrapper passes every packet.


