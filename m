Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628959;
	b=pQ9PwdY2jJWjgAoLZPveU4m0sfCHiHn7ABHwMi3xA3xWaA2eYcxIGSGBw8R5CIDR9NHh
	 hbF5zM6t60+sxvnS9j8b0YsgQ8tJiMVZ/W8N7oYtUbCdJ4DgOTMm8fWJNd7ch1ltT4DvL
	 pXGQcdb/Lt1/CSNXPHU6QS+rNMvn4DYGr5dzuWdGLLZoZKthtC9+GLBHe9dJRIv1dt+sc
	 elEmY7q1Bf5NoLjCLKRPqbpOeCkrkDhCZzWKWnH2hHsQTrw9jibv/30Z2Jt5lZb1t/O91
	 YTvRQULvOw6xtdZNpe5Xdydpxdp6ZuhgAfrcg112DuwAW1R7tieEawsPd5O4UShsQJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=;
	b=1mJ/uKRYdiLeixkF071QkPYiIr7tC45rw6HmNU6u5m2xbKmTpE/D6PjmUOv4lRiLnnaV
	 v60OistV27KO42VrMVluj509WcWGaeAnCQ17nOPwuVwlpKfuiON3oKnvpcsthmYJliZpu
	 JbxWg/WB6+Z03tyWkKrwHJJ+vhF3ZfnPYpKOc3sCK7Xl4G7lOLqD/AuW9BZJx/nL+Ojn4
	 PJB1N/uF0sbYrWYM1CWP6MMNSydMrPntLNt5R3b2dNW0/nWNODYjgMh5xHrjUdjMT1w5o
	 vv5NJLDfDdtYCRHQDLzNHuaTlm3aa+cR74Ojy7IF+sSnJW+usCkQvjEVlCyKOpLjz6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=DnG+ZgdN;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1B5606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1B5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=DnG+ZgdN
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f037bc348dso17590075ad.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797628959; x=1798233759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=;
        b=DnG+ZgdN7gkcdGKpLe2BSeeU8+DOyakmTCfLRwm0Y1kouffXMhS2iXUwO3CRXbdg96
         OfXU1r245fOVnJdrO4xXC1QLyD9PG6D159HFuuUaXwJukCaIPlJLXC/tqhDH0TqAmF6x
         DxyR2brJ5dRV3rOe/OQjJra/fbm6LP8/UoZpgx/sl/yLwjBpdv3fzCLhtcpSZfgvpr9u
         VDJ4b20SkSdmrjOfS1Mf9UFhJgLp/h8Gph2womFJ3X4tob9O//bXfHsZs4r2LdQQF7H6
         bxJFOQTPscb938DGM6WW/PaN26S7JxBiAFM3/uvnDVnOGukXJ+ooYJRN/00oQ7/bV/cb
         +IMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628959; x=1798233759;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWUyZ1gGdTD1yrbku2N79uE53+blRGQtnEiQ+QlJOm8=;
        b=vC7nmR4AQUN0b6lTjDJfiMVbxHpbUsxStjbRIr1mVYZSWnVBiu0EwKBqEKPMrwETvJ
         c/sbaUg5FtrEvYRH/SkaErZy58nJD8xeUG1IdPKfohxiDsSQzEqKrwbneoxLc7XD2zRh
         /pJPXR14tSmuwtoj7odsGgjhEoFd21KMqwm8JdUp9K88za7rKnURx5Rlp4znCMijdg9V
         fFren/WJfKT/LZaQLz8rzPFv/xZoR2tQ9AKcgft3iyYDz0Sqz4q6AWhUD2SYhV4OD9WI
         ZYrgNMCNRgq5HvwWm/aEg1vggEvSh3NtiBFYGXigLiGps2dQafiLe604npSxJqghO0QY
         7yww==
X-Gm-Message-State: AB4q+uGWH/lYp0OOfFYqC8bYP09jT3mWG9JsGIV2vrqOMdtKKGPZYYd9
	Rg8E1VWUjXZdHy4VCEFPwlZMsiPsI7r7y0DRnYKtHq1R3uPHzpPInMcjz0dX0dHv0tw=
X-Gm-Gg: AZFdTZf/pQS5IDLtpIVIclgztKAGr3kKi4i4IXaYE2/BiG5j5hzgwK/Z+vK/GbMatLW
	9FAWHQRuO/ZP1GKRngFIVLs7ptxzaAObZQlr9MgTcQ1xnnLtY/+jaNUh9t3OvwfCdyuBx16twXQ
	dQc69gJZk1hUKlz/0Rj6qvteHh1Tl4vkIJraS8hmE6zTScTbsErQNQW01LfXDQ1weqoeznrqzQ+
	W22gYfby6x0bjhlGws9cnK4FjaJutUJEItUvoQvGk36PZooF7G5HXqQxhsOiGPNjmZFiPrFpQgc
	bjsfi9vmp0VGeCH+QI6Up/nuE5CfU/dgzU3kA7q7hSb5K0V7ULSbYoWj4Ie8sCF5EZUL6xFhsMq
	/0r7NmiwsPXAIzmZytxGrHNu1IcESHQ7tpqH/K/NI9Xrid9N68UpY/p9oTSMYWjkSzpVwpObDvV
	CYp9f+eCFnKiYmpLu4f9rtpnomQONsvxIQR7HGFOztQwKYf321EgephdC73FV97+HRvrzLc12K3
	4ZDQ8LQYl0qZDio01OM/G/VNCZAiKNQms9HhN3HqZEmk61ncmhl4WvlJxIv1BBhStk2DRhCjn3W
	w4izXQghHR6mXO7y+xgtqarTufavjQSH1qG+7TZGpV9pbkXPuFPOlzgrwrvB6OlANuHRIi7vhWn
	p6/5ziOKYAQgDwfqD
X-Received: by 2002:a17:903:32cc:b0:2f5:65e5:76f6 with SMTP id d9443c01a7336-2f56b66a378mr28863545ad.43.1797628958760;
        Fri, 18 Dec 2026 13:22:38 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6ac6sm101932605ad.62.2026.12.18.13.22.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:22:38 -0800 (PST)
Message-ID: <2ec54eb0-c01f-4ee9-810e-99cd4ee3eb4d@t0.technology>
Date: Fri, 18 Dec 2026 14:21:10 -0700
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
Subject: Re: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy
 XDP_TX fails
To: Joshua Washington <joshwash@google.com>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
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
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 linux-arm-kernel@lists.infradead.org, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ankit Garg <nktgrg@google.com>, Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-17-gsmecher@t0.technology>
 <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <CALuQH+WiGZtmxGAJfgr7duP9QFwOq1wDYZnmXUfzsH0VM7j0mA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Joshua,

On 2026-12-18 13:40, Joshua Washington wrote:
> On Fri, Dec 18, 2026 at 12:30 PM Graeme Smecher <gsmecher@t0.technology> wrote:
>>
>> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
>> and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
>> copy is leaked. Free it.
>>
>> Compile-tested only.
>>
>> Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
>> ---
>>   drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
>>   1 file changed, 4 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
>> index b4dbfb1ba39b0..d40aa660325ea 100644
>> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
>> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
>> @@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
>>          err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>>          spin_unlock(&tx->dqo_tx.xdp_lock);
>>
>> +       /* With zero-copy, xdpf is a copy: free it */
>> +       if (unlikely(err) && xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
> 
> I think using the mem type here is a bit fragile. It is mostly
> coincidence that DQ RDA uses MEM_TYPE_PAGE_POOL in the XDP_TX path
> when XSK ZC is disabled. I see that using `rx->xsk_pool` directly has
> its own problems, as pointed out by Sashiko in v1. I have some fixes
> prepared for those synchronization issues, but for the time being,
> perhaps a bool (e.g., is_zc) passed to gve_xdp_tx_dqo would be a bit
> cleaner?

You're right. tsnep already does this, and both gve and icssg should do 
the same. I'll switch over in v4. Are your synchronization fixes coming 
soon (and should I wait for them?)

best,
Graeme
