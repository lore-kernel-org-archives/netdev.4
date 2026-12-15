Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296502;
	b=eIGqlfEGzmcCAfhnRS7KeJNjOwAsOtEFyzZ17RAzhi7zrwGIXtTZhya3jd6E0uvzd72Y
	 xBXRZnJiXxPR1QO2i0GQI3capZDO40ddUo5gB3Im+rVh6dvb5fy7zSfha+idgJEiO1voC
	 iCfbrp15K8bMfADl++y7Fjx/y5AeGOig84KaYEKfi0loXVkn20shRI7ZcsNV+Oi+F5s8Y
	 gD6m8qu/m+H/Eaqzp4AD9yA8LIwcvUfwG5IYw/cso8umdQS+XTPxH1/aG3VC5t/LLo5oE
	 Kb4UxtIp0EavtsRd0fzugyd/CY7gfx8rzAOG2kwWDZ/kH94Un5s5zEnKc+YuCTmniGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296502;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+phHmMgMMAhrnxrFBfyq3FAqtRCn8uFnoPmqICfnjW0=;
	b=Rw8vN4rIrjioncIk1LCiQb4s3Cqs+RGI3DZ1y/PtW1ki4Smgeg2M/E6t2hNYaeUV+7QB
	 EgU/QBmFogJYaKUXRpanj/eym7VVY9XmH1+Hh06VzuYwAWROpeFW/KcrrMtd6iFTlVAHm
	 UcenUUyGx0dU1ZZkG+nQbwubhQ4U7TcG7elDWAb2osbjbq7+Gd0JlnjqNW8rAldNOj9BP
	 xnjRowa0EOzJFkQVbkwJhGz52+8tnO1h6BXH9VK2V0lGSnvwWXovp58j5ErQ9w5xwOf9K
	 qdrLrqt0ex8HPlg9f2WVU/6MilZbSv6gIQEcCS8x2k7zXV9TKT7g7p96Hqz0VKQyvsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=B8FQ2Rpn;
	arc=none smtp.remote-ip=95.215.58.75
Received: from mta1.migadu.com (out-75.mta1.migadu.com [95.215.58.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE5F606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 01:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCE5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=B8FQ2Rpn
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vx4i8znpYfMYy2BFlXZO82vtSJzfXbZm4rYYcYfKhzI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797296499; v=1; x=1797901299;
 b=B8FQ2RpnUpUhoVbF6LUcWwWn4y0XqawgB4LUtmXgvzEYq2bg2qY2fqCETEiuZGYAbn4Xdh42
 HebavQ16XTz1xu70tP6nfsU9UhpmhYsJJb4//tRK8d3d1fBqU1Mc0flbg+zRslUKiE8h77s8l0C
 phoVxZhkw9vR0w+yvirvm2uU=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 20a4981a6c1a0b5c;
	Tue, 15 Dec 2026 01:01:39 +0000
X-Mizu-Trace-ID: 20a4981a6c1a0b5c
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:01:31 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Omar Ramadan <omar@blockcast.net>
Cc: Donald Hunter <donald.hunter@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Taehee Yoo <ap420073@gmail.com>,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH net-next] netlink: specs: rt-link: add the amt link kind
Message-ID: <ayCRa7rN0V6md6J0@fedora>
References: <20261214212153.1957916-1-omar@blockcast.net>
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
In-Reply-To: <20261214212153.1957916-1-omar@blockcast.net>

On Mon, Dec 14, 2026 at 09:21:53PM +0000, Omar Ramadan wrote:
> Describe the amt (Automatic Multicast Tunneling) link kind, so that
> YNL can create and dump amt devices without a hand-built IFLA_INFO_DATA.
> 
> The types follow amt_policy and amt_fill_info() in drivers/net/amt.c:
> the ports are big-endian u16 and the IPv4 addresses big-endian u32.
> The set is IFLA_AMT_MODE to IFLA_AMT_MAX_TUNNELS, the attributes in
> include/uapi/linux/amt.h.
> 
> Assisted-by: LLM
> Signed-off-by: Omar Ramadan <omar@blockcast.net>
> ---
> Asked for by Antonio Quartulli in review of the amt offload RFC. The IPv6
> outer transport and the per-tunnel limits series are not in net-next; each
> adds its attributes to this spec in its own series.
> 
> Checked on net-next 71a58f7ebc7c: the spec validates, ynl-regen.sh leaves the
> tree clean, rt-link-user.c builds against include/uapi/linux/amt.h, and YNL
> creates and reads back an amt relay and a gateway on a booted kernel.
> 
>  Documentation/netlink/specs/rt-link.yaml | 50 ++++++++++++++++++++++++
>  1 file changed, 50 insertions(+)
> 
> diff --git a/Documentation/netlink/specs/rt-link.yaml b/Documentation/netlink/specs/rt-link.yaml
> index 81b586339..67719a658 100644
> --- a/Documentation/netlink/specs/rt-link.yaml
> +++ b/Documentation/netlink/specs/rt-link.yaml
> @@ -847,6 +847,15 @@ definitions:
>      entries:
>        - p2p
>        - mp
> +  -
> +    name: amt-mode
> +    enum-name: ifla-amt-mode
> +    name-prefix: amt-mode-
> +    header: linux/amt.h
> +    type: enum
> +    entries:
> +      - gateway
> +      - relay
>    -
>      name: br-stp-mode
>      type: enum
> @@ -2368,6 +2377,44 @@ attribute-sets:
>          name: mode
>          type: u8
>          enum: ovpn-mode
> +  -
> +    name: linkinfo-amt-attrs
> +    name-prefix: ifla-amt-
> +    header: linux/amt.h
> +    attributes:
> +      -
> +        name: mode
> +        type: u32
> +        enum: amt-mode
> +      -
> +        name: relay-port
> +        type: u16
> +        byte-order: big-endian
> +      -
> +        name: gateway-port
> +        type: u16
> +        byte-order: big-endian
> +      -
> +        name: link
> +        type: u32
> +      -
> +        name: local-ip
> +        type: u32
> +        byte-order: big-endian
> +        display-hint: ipv4
> +      -
> +        name: remote-ip
> +        type: u32
> +        byte-order: big-endian
> +        display-hint: ipv4
> +      -
> +        name: discovery-ip
> +        type: u32
> +        byte-order: big-endian
> +        display-hint: ipv4
> +      -
> +        name: max-tunnels
> +        type: u32
>  
>  sub-messages:
>    -
> @@ -2427,6 +2474,9 @@ sub-messages:
>        -
>          value: ovpn
>          attribute-set: linkinfo-ovpn-attrs
> +      -
> +        value: amt
> +        attribute-set: linkinfo-amt-attrs
>    -
>      name: linkinfo-member-data-msg
>      formats:
> 
> base-commit: 71a58f7ebc7cdd7a9aa4de60749280058e1044a7

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
