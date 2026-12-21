Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879913;
	b=rDfDMtYsM2u7X+gxWlNDVVLKyrHkP5GQhwDcH85atD1JkgvV3CCKnpwz46VllPN0KXqM
	 wrwfJ6/bhBVHIcGlBBd0EBSW5Pwn9WzsJ2+OxdL6KOby6TOUmbFelyfyrymXu2ODT4sxI
	 Od0KrXGo3Y77QfjJH+c1sHBTaLeauAye/HcBtVdFMSw6eW4fCsYS5EW4uqvCBx9+Yhzv4
	 tts0shQNcDS6HXnhujxk0RdwPXLDDC54PhDtOZOOhK/TZEAW6Jr314kfBcHdwPWvSMj3w
	 56oQ9ibyJX2myfQB5dywN0UN8GUOhgzgtkByoqjgrK5W22byskjTxnnFgHHbt/rfv8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=;
	b=kLm7+N8BcbnceY5ttY6cBW4xZgJONd0xamQ73v4VVrdwMANXilrNN2KtVgORQvD/Hgxo
	 jcdc44SWK80b+alDKPMgz7wL8fMbarjmNaQycVOxJFU50ibpGeO0/ftillnq0rtiTFZs0
	 i5YI3zXRhbXqYOA9cpPuj2wg9C7OQVEnvD+OwVVomR2Qos1mXwZ6PhwNFGbACpCZlBmgm
	 w+xEhiLmawB6vzO9Sr7RK3w9RX274xS0bgB+Pdyj06ROHrJZxWRDqumD/a+aJSH8/9kTY
	 ew7E9lPi42OWXFODduggCH5f+JiewQHsTYUVCGEZT1AWkBR9ZZ1lIDh1CU/MqCbLLVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=BwVV2Xpc;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCCF606AB39
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 19:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCCF606AB39
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=BwVV2Xpc
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so1093230a91.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 11:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797879912; x=1798484712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=;
        b=BwVV2XpcdyfN9g7b4Ui+KCtJQlYzVw0nNM+zN2GGpAO/nC2nccGzIDmGrxu+pQJTzO
         bZgJSIe/g3+j/HRZuny1cGc93BkR39V13SPKtIUoCrvoF7sZ5cyP6cRTKkNW3ztHo2R7
         eGVP8hYchXnCbEJyWQ7SwsVuntJ1TYE/OrOEM4eTJz24gRl30PRYQgR3l0qRvTDlnfAQ
         gNMIpZPvrcUCHKaOOuJlioQGECj32bc+apNahi9QZNzOvUhjEq6mR4nE+XeQuSMykKwF
         SnI+9hLXxRypQevZ4R5XdX2KdtA1/sufcT4al1/YY82s4iiKVZSAORz16rO1AtYIkCXr
         pc7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879912; x=1798484712;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3FrnevdMSD33ncP6w3j6AFofbpp/rohlbAqxpuAYqL0=;
        b=SZsSrlCKmBdXdVAZD8Q7pbNdghfXDtwZfZ1UH+G2UPQxT1AHcSP0yBINaxCDt4z7rE
         I+a38sdb0cnU6+ZRWcPW6u8wqmiXqF54ckIlPCZq3zkgjxisK678sC4kodpH/ZPlde9z
         W/0Xo09OFxxgOwD4egitg0Bv/9x/vS37effQbyWlJXd7j1+RJNb+6N/Q+BfI4B2ZSlkk
         j6TWXfM+rAkJeHttyrkGtcaySuRbU3jaLGna46ag1iTlFBWePanpY7eaQ2TkXoKKjciC
         4hhFJJmqSuF9KGksR9cPhljKAqtf4e47VIwxy77+zXbIf/99ZAblfRKqbqeCQb32EQgi
         CXhQ==
X-Forwarded-Encrypted: i=1; AL+hErEugIJXz7UxZCQSCioZChcYbv/0iXneGK7IeKAvZ9D2r7LMrVlt1EaG5Jlah7OR4D39wEGIc5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuu1HBFIkZLLnRuvvJ6jSMqF68G1m0EKKbJ7rFy/SHKddys9Ir
	k/Sf3wJmAvlbzbNv+ivaZ+90UpNQK2whALHVUqTnGiOMBWBmsDGcN8o2qT4TqS59zoY=
X-Gm-Gg: AZFdTZfbvjYiKT4KgNApfTxHsQ/B21W8gKnXk5iEkGo1Q6Woa4qMjGvA1vd90/rR78b
	78oUcCHpBIWzCqPZ8btxIkEJsqauHL0KUsU0dWoG2osjthjI3fL8aZD7mHkxKRFlpdNy3YKsSiz
	Xr8MwPjm7jE30f2lp2Ljy8ZOggZgTz7T2EQ5IrASCTDon5TlcZ1u9N+4I8vyMha+YN4WFQKTAJM
	4GR1VrB4lJD6MYR9oetReZfHpopRjhhCyMWoKnFPuYMbQ1SZQGK8lqIqczxONvY4WwY+nl2lqUV
	13FnD5OSaBlDW0lZsoYyjtv8rgTsd48xb3U8su++lH6c0nXhsas5KXAPnm1kY9YwsqiuFwK//uR
	r0dH7x8MDTv339ZQK2NHC1aCkUB7URqHSoK93o4wK8RC+Lcr/yxuoc0XCip1BnsNcnGiQLYQU2f
	czCIKv1/titAF1UJFKdkQZgulcXaf5y0TwSOyAbKq3sSPqEIJuWnEofwphCwl7yMAN1MvLcvkRV
	0rXajA/KmrAJwJReokDjNM4+ci5cGdWZv84WioTX8K1Er+MN4bJWvWCKp8fsQYTtrFnnLAiCJa6
	dSUTPR0bTvlAhg9OIMp3yzrl1LXklzRpDcFFWbnVy2eo/gtuQADN2oPO9W9bikxpUGNQ3lmtl8S
	5ejQQJ+6HLec9MgOZ
X-Received: by 2002:a17:90b:5404:b0:3bb:72b1:2446 with SMTP id 98e67ed59e1d1-3bb72b124efmr4030092a91.51.1797879911995;
        Mon, 21 Dec 2026 11:05:11 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a9a72c6dsm13414706a91.11.2026.12.21.11.05.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:05:11 -0800 (PST)
Message-ID: <544085b4-e743-4ac4-bf89-7b1ac2599ca5@t0.technology>
Date: Mon, 21 Dec 2026 12:03:45 -0700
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
Subject: Re: [PATCH net v3 9/9] ixgbe: fix cleanup of multi-buffer XDP frames
 on AF_XDP Tx rings
To: "Temerkhanov, Sergey" <sergey.temerkhanov@intel.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
 <martin.lau@linux.dev>, Alexei Starovoitov <ast@kernel.org>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 "Karlsson, Magnus" <magnus.karlsson@intel.com>,
 "Fijalkowski, Maciej" <maciej.fijalkowski@intel.com>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>,
 "Ruinskiy, Dima" <dima.ruinskiy@intel.com>,
 "Keller, Jacob E" <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, Lorenzo Bianconi
 <lorenzo@kernel.org>, Ankit Garg <nktgrg@google.com>,
 Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-20-gsmecher@t0.technology>
 <BL1PR11MB549322F3FC175FD676F531DC805B2@BL1PR11MB5493.namprd11.prod.outlook.com>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <BL1PR11MB549322F3FC175FD676F531DC805B2@BL1PR11MB5493.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Sergey,

On 2026-12-19 05:34, Temerkhanov, Sergey wrote:
> It might be worth checking whether these NULL stores can become visible
> later than the values for the same slot that ixgbe_xmit_xdp_ring() has
> republished. On some platforms the next_to_clean store (a plain store at
> the end of ixgbe_clean_xdp_tx_irq()/plain load in ixgbe_desc_unused())
> may apparently become visible to another CPU before those NULL stores
> are.

Thanks for the review. v4 publishes next_to_clean with release 
semantics, and uses an acquire in ixgbe_xmit_xdp_ring():

https://lore.kernel.org/all/20261221183927.15351-20-gsmecher@t0.technology/

KCSAN reports nothing on these indexes on an X520 (x86). Still, we're 
retrofitting ordering onto code that was written partly without it, and 
the requirements aren't obvious to me.

I believe i40e and ice have similar issues. I care most about ice, and 
will tackle it in a follow-up series.

thanks,
Graeme
