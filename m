Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975028;
	b=fTbTQ/VK6uZqsK1VmWThNlrRK9FaX2DfNgs5Ed21Vn/zu3rL9pVAB6FdUH+u5jzDqVJ0
	 hOo7aKbAiawp0xMR5y5Ayeyj4IKA+RpZhqQdwAPUe3Ll4zPh/Lq5wlKfCfQyCy/tAKRl3
	 TERFjY954Haj3oBoLfSTr9RvHCRRaPWP5OCX93h+VVfZBbeqrPc7IVGJxwBB98H35Phmp
	 AtZYoyhCMECIvxWV8kCI8KvudVgiXJloEaLh7wVa3HabVl/51AQnHlYSJ0+W9qDMf81W2
	 bk5b56xc5fKUOBXsbKvO0nxhMSdaoxiO4OFNOFsmkqIa/oKaPe6T1iwbQCGBcBmQi3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hmF4baVociBPtNwd30gNRi6jEFBL3YVK5nC35eWYPLg=;
	b=pSEIZ8OIxJiRX9F1CGbp0XmAhKQwXB1O5XEwIwseNSb03vgwsAJoKcZm9npDc5cw0Vq3
	 gcSyz0uWHeGU/v1MyEb+o/xvPmIJlbkCC0Kw1xj4cphEw/psz+aMnmxPVT10fNknLdqwM
	 rjkVe/r6BmjEOOwrWWcms2bZAbETmXleAK/m+e5snpDXs//wXNpBOcntcAmMw75wdjHTZ
	 rmJ2Iz2fahfNZ4+/LECrRjRpx2HMUItqRMCJtBBC8l1wjJXyVVMPjkxqVZ8Foi/3MOHOy
	 Bh7Pl+TYcDgEWnuzPLS+D2pjPGEsIpFGe9m746HI6FKuz2ASyY6GRv0ZUZyXo07ObTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Vb5rdwe3;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8145A606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8145A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Vb5rdwe3
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7470ce351so11914275ad.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797975028; x=1798579828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmF4baVociBPtNwd30gNRi6jEFBL3YVK5nC35eWYPLg=;
        b=Vb5rdwe3wKOHYZf+IAUOS8sZCbli7FgWqcnDbiLagZ4YYPZ6sT3nzMtM2t9ECGwF81
         iqDu/GY3s8lk53ucdgfpN14QPppjhmOgBF1bcB5wwAozOenTw6WLtro/Iq7UCEh/9Ck5
         /9H4ujURiQfvMRdjyUKjw5clMPHfutrCWbXyi+cmcqVb7xWU69UnfwPFMw2mqyJPBhPo
         Z/SKdQNo1+fd+iCA77abDkhcbcB/s1ewqVANIr/U0Y+LVC1azuOHFjmdk13vPD+tb9kO
         T5vRvpXd4NUhJpBQbcGJem1/7mz5f93L7KWJw0D4DJK+cyIYTFmc9hQTGhvW1NKHVSfu
         N9ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975028; x=1798579828;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hmF4baVociBPtNwd30gNRi6jEFBL3YVK5nC35eWYPLg=;
        b=oRRP9bgJomZOR8vt3SV9PvRdrRbKaWKIs4t3b8Xp5OjC9W1ebv0/AkY/Sjp5LNXYiH
         FTik1X2JBw8jwiRQJyx3jVlTFKoClC/fN+PRAMYsh8y7o0wMAgA6t6c6vaUTaVpKhJkJ
         UhF8a69n9QoIVHzKuAbMR7Bh40VJVFKhCbLNfnZ5PbzUpTWmXqR+Q2Vs68lHkf8B0Yiu
         6tNjEf46ZuAYgurVGG8bRPGZn6RdKxJ00FSAtnMkZ+cg/luDxkiiv7nsX8tte5TnGp1M
         CgtZynRVekSNA5D/aq3kGJufQzldBRUVCyPouXF6r+lHPZ748l+H+NCQiMzABYWMvkkX
         gvCQ==
X-Forwarded-Encrypted: i=1; AL+hErEYbSrUS65h5cklooSeZD2d8nF/B7a0Vi8NVfpPCZRRlexXs3sUQ0zt5CoxwZu3kSDY/qrTBkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVFHp6xUqb4nuXol7GNsf2ko22jxUs2TmWUQKxbgkhVjoF/Ngu
	tq5J4PrIrco4wPICzWc4phpm1/PanV3nPJN/ktcr/y/cLGg3OvNodF8v1OAC8YrkOCs=
X-Gm-Gg: AZFdTZeE6OME8ywRzNPkH4xMDBqxD3coNenefAwuqBZBy7iQHPkTTplyRbwbfZUeYFn
	Gkf1H/IdvIx3u7EV9t7+p0XwONZWGgTCPIK1jQgPMVkyrr93aw+pmi2oiz3M2CgvmM8/XLgkdUH
	vr9n2ARtkCHxTJyVWTUvcirlfpHZJSR17PguNmq35aOO3KYbRzZF9zcyusMmrReksgKfRJlKjPG
	I7SROqNt9IRCQbz8vpk/g81T9dEj67VMcknCBKYvfiGMghXn+h9hEVed0Bje9kDwCzdwiX6GsWZ
	DQDiEDgM2o5AXEgGGrz5+QmFPVlT8H9hmohQyVH1j4al9PDq7I3RKNgYZGrKxIQOlg1dj0CIm2P
	uLHbZ1m1KqZT5W8UvT+eMoCRx7bjptFioAGqi0iftQeUxSz3f6uUQvzrXkhTqUQERvWpg2cal+t
	I8szCAQPngq1EFgZaiDA/KQFEUKFMQWJww7NFUYwjxsg8tVv+qteRaAKNqVycYvf2W7tN1qCc2K
	WjAC+NlHyAPJWz1tJVHKeHYplxlE2Lc5LkUAxcpRykYX+BZ8Zan+ceTz8n7AQ8M/4bK3boTbbhb
	Wubl9GVsPaquJAjD4vNoWe7uKy5MFY+v+4Uk+Ep99tDgJ8r4FrAAM3yjQVj5iKJaeLxSW490AQk
	LhQTUgXRL1jCgvjUM
X-Received: by 2002:a17:902:ce8b:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f7723893b7mr33270055ad.45.1797975027853;
        Tue, 22 Dec 2026 13:30:27 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm22821415ad.18.2026.12.22.13.30.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:30:27 -0800 (PST)
Message-ID: <63a2527b-5b7f-44d2-a400-2e07268cb947@t0.technology>
Date: Tue, 22 Dec 2026 14:29:01 -0700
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
Subject: Re: [PATCH iwl-net v2] ice: set the Rx buffer length of AF_XDP rings
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@kernel.org>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
References: <20261218190250.53230-2-gsmecher@t0.technology>
 <ayrIr4DPByXTjzfl@boxer>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <ayrIr4DPByXTjzfl@boxer>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Maciej (Björn, Willem),

On 2026-12-22 11:59, Maciej Fijalkowski wrote:
> On Fri, Dec 18, 2026 at 12:02:51PM -0700, Graeme Smecher wrote:
>> Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
>> and the NIC uses the value left by the page pool: 3712 bytes instead of
>> 3456 for 4K chunks. Multi-buffer packets then use the tailroom reserved
>> for the shared info, where xsk_buff_add_frag() can overwrite packet data.
> 
> I think this description is out of date now as we merged Bjorn's set where
> we move the skb_shared_info storage onto xdp_rxq_info.
> 
> https://lore.kernel.org/netdev/20261210075229.2611142-5-bjorn@kernel.org/
> 
> Can you update the commit message accordingly and send v3?

v3 sent (to net, as Tony asked).

I noticed that Björn's set [1] doesn't seem to be in net. Patchwork 
lists it as accepted, and the bot reported it as applied (4c75f44bd87d), 
but it's not reachable in net/main or net-next. It may have been dropped 
along the way.

thanks again,
Graeme

1: https://patch.msgid.link/20261210075229.2611142-5-bjorn@kernel.org
