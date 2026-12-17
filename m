Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488786;
	b=YDM6kdpg4KP6j4cgnw3IujU51++fnM4gZbyhPzXvJcPw6xEyZFS6AG/CUop3iNY35Rx8
	 H0ogOsZcImV8MqYmQuqEX+fIkToYXzEqRFMBgRI+Y5X3cGGexM4uVvOXj7XCFfZEMc03E
	 gTidMY2KYYUBh5/u27RhNZV47sQ/Wf1af4cjQgfXnZrnwVUqEnMEHxCVw1/LjFlhSHgT/
	 qkYj+npV+nvWt2kEmUfLIoN4Vp2P1kPHFyb1wULuourERxdw9Q2HKJqHs1C/Z/+8qRUjL
	 OXdv/2dsiqX4jUY+GScBxaJN219ywFkf0C0Ix+uAaalPnqEmJdBJN4SK+IvgvPmEYZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BIOP9HRJeu+2W9Ws+KvgoWr1q7exTqE//o9wLtF48uQ=;
	b=ganEQOYM06kb0zx+JwWYLqcY9xP8342Fn2X32sYmk3730p1ID3DKWBCp3Dch1ykabm6B
	 jgL626hZ2tnBt9ZKtvFiNXTtVrSBOrTIgG1EWTfKYmhjOG962v3z8lnNQTGdTMuIu/muu
	 0R9g5S800jIDn3JVST2fqpM98TgC+0KYs6k9wpyfKIvzy5i8pcy45JQQOo7LWa96soZqp
	 xmwg2xaK6avxlrirrC9pNK+8pSom5H6U0t+anvAxcA7btO+mehDhVOiMg6fmgEBEV4Ykq
	 FVpytM/C6Qa3ExwBaa7jj282tXyhu2+D5hdYC1K1MNvR04lUQMEHdWSg06d84u76DdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=FLuPya9J;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42B1606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42B1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=FLuPya9J
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so2540375e9.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797488784; x=1798093584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BIOP9HRJeu+2W9Ws+KvgoWr1q7exTqE//o9wLtF48uQ=;
        b=FLuPya9JDJBPO/mfXmFpfZPSmGm42zIaw1IOTDcZNHDe6suOqPZxjINRc8YGv2Be4U
         rcojonZgWgAnkTxfKsVivcSnJpQI50sYZctGYI0JSOHdHfbPjsD3KnnD89gsBIMVAo7Y
         uc59UeCcMUtcmYu6J5L1DuuAdWyJDCketymfjjsqRwZYLAYBeDYhB30m2QyDkTWYyUzw
         uua56qAGcaOcQjzifuBoF8+Wu/r/QWW872EGM18vA70WLsd0u9659OYY7Y5faxpuNSHt
         nfuyXGi0r/A6RY3cubGv02W7yxYArNHPfA9HTiV3jRnwjqSdOtnQIZ6R2VZk1au8ycm9
         rxyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488784; x=1798093584;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BIOP9HRJeu+2W9Ws+KvgoWr1q7exTqE//o9wLtF48uQ=;
        b=1bF5Di2CQl7dm39nJDqv3PpI4OZ7oFks1LBYtMtQadkkAO6Rr/YoPcF5+M/vtY4IKG
         HhGxGxC8o64MaxYk14QVMafZKzoBK29eJOUU4oqLpCVAjnjUS8RSAh0x0OvRu23XZpNc
         AvRhWgyHJqcNE7i4Rp1QMhpQnq+11tOqbHT9EosDx3NV/QAu5dHnp0jzy1xZ/aLbjOWL
         vnXjL1y6oONlHI77N4FSrCSyik2Nu53gVll+FHyy5C3IbZhoacgEQg5xybQylW/l6s/f
         KL+cr2TgU7YK1aVR+qSQuGKpZ3o+IygAi0RS47fbIrKmAqB8cKKmvXg3FUf9690h7ICU
         krUg==
X-Forwarded-Encrypted: i=1; AL+hErGSvhnvKAjqZ0jBkgZRZMx0/FfcRfZ9sOBGp7iwTAyKnTJz7j8I/Rq9R0c3SPDSXX+KWkclG7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3KFB0gxQ9pc76A6EP7AkI8vpiqRjno14DExdRty72lcihjtbT
	dlW2la1v/wcuK/7v1Drisk7w+mE99jtajII8vaOk3Mq2Pyb58rUqsAVFKJMFdni4W8U=
X-Gm-Gg: AZFdTZce/GpPsDHSGZVyQxZEdIRSWG3rDkCY3TyaLQo56SBk5jqb9GsUqqV3XCK6E1M
	4TJi1lRWWBxt797HlN3OC4VaZWhI//Xl+iHNzMbMRLxD0Z7iL5URAZnmSwqReqt0uPhz8OEHFyE
	R+rLJt8KDFiJyP/lv1BdOWYoQ1LzzusWmHfCjJq8nCEGopYd7VvFk/I0D3xgt5HzoHwjxTGaHCm
	mbgZBgY7egUhpkpA0GypFbevGSDqzBNYBk9p76pfLKY84IH9c6ujGXrbzltO2Fw7Re8fyvLrzxU
	Qgz3mMHPYfs6Usf757qilVBtIbMOQ1MEZ4cOZ8i6kuJl7WHxGTfRvvOK8L0+gCwHrTX6RU7lN8H
	DZBOFGdppTqRdeBpISsZMdl+GfMIH+/7PRWD1FMXHC7SO6tbHloyHaJAscg1unGWXfzPbK4nOqg
	rNcs+vsvFqhf69yhOgS6yHdvVsYBld2We5il9yGYI7CL2/pXLU0JPsv5MsoCQi1c5Kkq3YAXngN
	N3NKfEWExTD/nPfzZm5tczjEI9unJ9iLgMtzvOIJj2oxLS4CPJene+SsZV0OiJufhxmdv5NMH+9
	QQVkcPQnZTGBeIFWC8ADbCbE3m9CMD17boARHpt7hufan2vsNDHEt8+PMOuO9dVvNx+7DzjnYCp
	4qmTBuw==
X-Received: by 2002:a05:600c:4689:b0:4bd:8f32:ac08 with SMTP id 5b1f17b1804b1-4bd9e0b3dfbmr14309395e9.6.1797488784371;
        Wed, 16 Dec 2026 22:26:24 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm153105485e9.10.2026.12.16.22.26.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:26:23 -0800 (PST)
Message-ID: <1a7e53be-9f55-4748-9042-58da8ff8437a@blackwall.org>
Date: Thu, 17 Dec 2026 08:26:22 +0200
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
Subject: Re: [PATCH bpf-next v2 00/12] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261213211334.3483437-1-razor@blackwall.org>
 <DNMQG27LWS1V.F8JKOY7810LN@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNMQG27LWS1V.F8JKOY7810LN@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 06:45, Alexei Starovoitov wrote:
> On Sun, Dec 13, 2026 at 01:13 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> 3. A wrapper program installed through XDP_SETUP_PROG.
>>     Drivers see one ordinary XDP program, so no driver changes are
>>     needed, stacked devices such as bonds propagate it unchanged, and
>>     driver reference counting stays the same. The chain state is
> 
> It's close, but I can't apply v2. It has a use after free in two places.
> Today a bond slave holds a reference to the prog that it runs.
> With the series it holds the wrapper, but not the progs in it.
> 
> In patch 6 xdp_mprog_reinstall() leaves chain->legacy set.
> With veth0 in bond1 and bond1 in bond0:
> 
>    attach legacy prog and a link to bond0  veth0 runs the wrapper
>    attach generic prog to veth0
>    ip link set bond1 nomaster
>      bond_xdp_set(bond1, NULL)             fails, veth0 keeps the wrapper
>    close(link_fd)
>      xdp_mprog_reinstall(bond0)            chain->legacy stays
>    ip link set bond0 xdp off               frees the legacy prog
>    xdp_mprog_run() on veth0                calls the freed prog
> 
> net-next refuses the 2nd step. There the bug needs a driver error,
> like -ENOMEM in mlx5e_xdp_set().
> 
> In patch 5 out_free leaves the prog in chain->entry:
> 
>    xdp_mprog_attach_link(bond0)
>      xdp_mprog_commit()                    chain->entry = { prog }
>      bond_xdp_set(bond0, wrapper)
>        mlx5e_xdp_set(eth0, wrapper)        ok
>        mlx5e_xdp_set(eth1, wrapper)        fails
>        mlx5e_xdp_set(eth0, NULL)           fails, eth0 keeps the wrapper
>      bpf_prog_put(wrapper)                 chain->entry stays
>    close(prog_fd)                          frees the prog
>    xdp_mprog_run() on eth0                 calls the freed prog
> 
> Lets clear both pointers in xdp_mprog_free() and call it on every path.
> 

Oops, nice catch!

>> 4. The legacy program keeps a dedicated slot and runs last.
> 
> Patch 6 also needs a barrier. Nothing orders these two stores:
> 
>    xdp_mprog_install()
>      RCU_INIT_POINTER(chain->legacy, legacy);
>      gve_set_xdp()
>        WRITE_ONCE(priv->xdp_prog, wrapper);
> 
> On arm64 rx can see the wrapper with chain->legacy == NULL.
> Then XDP_NEXT becomes XDP_PASS and the packet skips the legacy prog.
> 

ack

>> 7. Fragment support is fixed per native chain.
> 
> Say one app attaches SEC("xdp"). The next app gets EINVAL for
> SEC("xdp.frags"), even with MTU 1500.
> It doesn't block the series. It can be a follow up.
> 
>> The series applies to bpf-next and merges with net-next without
>> conflicts. It depends on 3f2be05c96ef ("bpf: Add syscall common attrs
> 
> Patches 1, 2 and 4-8 touch net/core. They still need netdev acks.

Yeah, I've CCed netdev@ and folks. I'll widen the list. Hopefully someone will have
time to review the set.

> 
> Pls fold the diff below into patches 5 and 6.
> 

I'll test it out and prepare v3. Thanks!

> 
> diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
> index 85c1779..1455f14 100644
> --- a/net/core/xdp_mprog.c
> +++ b/net/core/xdp_mprog.c
> @@ -128,12 +128,13 @@ static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode mode,
>   
>   	chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV &&
>   					    prog->aux->xdp_has_frags;
> -	RCU_INIT_POINTER(chain->legacy, legacy);
> +	xdp_mprog_set_tail(chain, legacy);
> +	/* Some drivers publish the wrapper with WRITE_ONCE(). */
> +	smp_wmb();
>   	err = dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack,
>   			    flags, chain->wrapper);
>   	if (err)
>   		return err;
> -	bpf_prog_change_xdp(NULL, legacy);
>   	dev->xdp_state[mode].mprog = chain;
>   	return 0;
>   }
> @@ -145,6 +146,11 @@ static void xdp_mprog_free(struct net_device *dev, enum bpf_xdp_mode mode,
>   	const struct bpf_mprog_fp *fp;
>   	struct bpf_prog *prog;
>   
> +	if (rcu_access_pointer(chain->legacy)) {
> +		/* Packets in flight must not skip the legacy prog. */
> +		synchronize_net();
> +		xdp_mprog_set_tail(chain, NULL);
> +	}
>   	rcu_assign_pointer(chain->entry, &xdp_mprog_empty);
>   	bpf_mprog_foreach_prog(entry, fp, prog)
>   		bpf_prog_change_xdp(prog, NULL);
> @@ -264,17 +270,17 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
>   	if (err)
>   		goto out_free;
>   	xdp_mprog_commit(chain, entry, entry_new);
> +	bpf_prog_change_xdp(NULL, prog);
>   	if (new_chain) {
>   		err = xdp_mprog_install(dev, mode, chain, prog, legacy, extack);
>   		if (err)
>   			goto out_free;
>   	}
> -	bpf_prog_change_xdp(NULL, prog);
>   	return 0;
>   
>   out_free:
>   	if (new_chain)
> -		bpf_prog_put(chain->wrapper);
> +		xdp_mprog_free(dev, mode, chain);
>   	return err;
>   }
>   
> @@ -290,7 +296,6 @@ static int xdp_mprog_reinstall(struct net_device *dev, enum bpf_xdp_mode mode,
>   			    prog);
>   	if (err)
>   		return err;
> -	bpf_prog_change_xdp(rtnl_dereference(chain->legacy), NULL);
>   	xdp_mprog_free(dev, mode, chain);
>   	return 0;
>   }
> 
> pw-bot: cr

