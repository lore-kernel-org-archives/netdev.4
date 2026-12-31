Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733076;
	b=urpb2e/o+rAoDBUfPYdlxd83JsvbxnZmIs4XK2hHGsvWga2EKJ168wPqSX5vCob0WKLV
	 g8H+DSj3VQqKu3V1YdNwJ78hlUak3ooQI1kY9Il9trn0woJUbl/KZLcQx6UY120irh2aD
	 ygbPxXmQW913a9K8DkUi9k7PR/wln2kpVdhylfd2sdUX6n2tetM/X5+S091Betj56OVdY
	 LG6TNw6E8F2cRfa9b+HnDJKyDszZ3z4yPGEDOTsGA/D5jwf9MDb5IjJIaGj1pTvmcF8p0
	 z7FmJ/kB1PLCXIObHdMGBWmtH9sfh7kV/P3Af/L+4z9mdPIhM8OKrfQrDL01Dp8Yt/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CU+lMX8RKh8RV/JaudXwHmljlIB5r6IjOxGtb3ZnmLY=;
	b=Ydrtq4LRqdNdLvdOUBr8MVvI5c1Xb2mERZVr3/Dl8VkUrlyXtUodHt+W32FxqVZbjLU6
	 HLtSgcLuoOUvV2VmGUvSi1rxnWOA6MOcN+shoucfeG1d7QxekIqGxWWkGA4BzLeJrQLmv
	 l4Nl7aeQ/+pERdTWAVLusids1YSleYd+jgrgkhMHmLsx9RMkuHGTr+jhEMtRsE58V0sPn
	 5V46KSsAfBYFy4V59j7J1Mxx7jqQqoA4xZHRDsAq6Y56aVLqIVggbS6X448gra2fO0gdr
	 HSg/SUP38+Fyv/g7BgNn+n+zIwApNMWyS7NGCYXbKbL3GwWPnQJbroBlRaTw5mZORHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=GfQhSKm4;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC869606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 16:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC869606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=GfQhSKm4
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so4564664f8f.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 08:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798733074; x=1799337874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CU+lMX8RKh8RV/JaudXwHmljlIB5r6IjOxGtb3ZnmLY=;
        b=GfQhSKm469txXYVmatT6Ddk/2fNZrXh1Fo8/dHF5VD95C5n+xNLHv2aXt/Am14RpK7
         +EkIm1CiKrWNy/rQZEBdRV5LRE+WhR5rBKle0d0yh1nO+1JK1Px1oriFFJZjcoMGW19Q
         SYoBhCMY/wgKMEPF13cmtW0HdxeLk6m+rNA+jlLsdX0Thfsj8dmLWgyGKr/bfQLsFogV
         kD3SSkGUJ6UzTK5CHdukpzJwZ0rKhvOu9pbQWoZauYKXhsyCObDZQZA+OogSRfqNRBTo
         gGtrDqyv8nJHNIC6fSyLGGjzjL9Kz54pZqit3AddO6tgsqPd5OpHOe6n0gFZZdRK9QiH
         qkCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733074; x=1799337874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CU+lMX8RKh8RV/JaudXwHmljlIB5r6IjOxGtb3ZnmLY=;
        b=G7iPSl8Iabyo8B/skHHDooenh3st9GhlE0JRbcvWbk48lPHmgCdqrPi1Ezxv3ceaE6
         PmEgkLCw1PbSVzCeMDPPKG+haRpU0Jtbo6fyAoxnbRweok0RP2pafervG000wKjBcHjC
         UvNGaADmEktTd6cjekTiBpon/82snbqiFeOaiyo0+WHNsN4s46lfHcahcQu6y3PXK6v1
         oV8z2Bhi/bDEk1fMPVxG2LeQp0HSk9tNzN3yWDjtC59g/XhxHBdI8knwlT23UlfJ+vqn
         BqA2qMNq2MrG2ZRnMjH0DCLcBzr6fTiuHTb6O8NqaHh/QHgOAksTwHSHpDw5piSQ+Qsr
         +gng==
X-Forwarded-Encrypted: i=1; AL+hErEj4nmatjjzsAyPIusntjmSJoQWCo6DKYhY4y9+qjjGi2qxbgnYklvDC1r1qnxY02v+l+vCMnw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD09eROVJ/jJt1pNCHhW1xBDTDAGwSBtgbWr63eDKpegVYSGzV
	TY2FjPgWFnhDSFjZD/9rV6j5QOmM3XjBuARRl0qoOR647kHAnqOyyxLVSebWGWJjq1k=
X-Gm-Gg: AZFdTZcSMGH3u1w5zyGWDgvRGVSNqWED+W/ZFo41GvBndkCqMTyLC4ZdETU5Cn8Y7V9
	itrcmnY0pZ1Jxt2AINC6CJGMABqD6XNm2K/4ySqTHy8G0Xi8t4HZ/+m3IYEuC+eIRAVNIaKN8LX
	28YG3oYqkrftVjz1SIM3j9rk1z296pVMj26ZmW8viPs16hrQeweVBiiVdlL0oOPn9eO1rZLVm7K
	U8a6CpqIbEpVzMeN2GVmK+16mOmItiKrzYETWN5OEVO67mks+crSgFUKxO1EdKldhwfAteWBfES
	MKwpAHRYVMN1NuVLs0YQYCKrh/Gu6xx6SHMpMni98T4hY9HloUmGfiVZ6wXyfgfmjN/li23hIq/
	2E4QuZCQ7Vup0N5azsd+5ytZhX0KvNBjh+9AchZk/Umj0YgqKcHy4mHuImv26kgxjcnwMbw3esp
	LC/3wVXJS9xcNSCEltfahGXC/A9RrBfRL58kfk4/6EvUT/o/o1LqlUdgOnfdiZ9dIRsx0Z2wH83
	5QYv+758QrwRa/HBeR8qoxcMusN6b/e6JJVs88uj7GhO3WPDOgqBwV1OkdqA38yWnphBwb01izx
	qPFDlTP6k9BZWww7mmpe909lDAdmNmC7gfXoqOncRui/Ib0/izPwhsUD+mizPqc24PVGnKHkH9W
	I
X-Received: by 2002:a05:600d:8492:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcf8b8a7amr308514235e9.28.1798733074102;
        Thu, 31 Dec 2026 08:04:34 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm715971255e9.10.2026.12.31.08.04.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 08:04:33 -0800 (PST)
Message-ID: <fdb63dbb-05e3-487a-bc67-eff6766707bb@blackwall.org>
Date: Thu, 31 Dec 2026 18:04:31 +0200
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
Subject: Re: [PATCH net] net: bridge: orphan a prefetched socket before
 forwarding
To: Nima Shirzady <shirzady.1934@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, bridge@lists.linux.dev,
 netdev@vger.kernel.org, bpf@vger.kernel.org
References: <20261231153734.410780-1-shirzady.1934@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261231153734.410780-1-shirzady.1934@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/31/26 17:37, Nima Shirzady wrote:
> bpf_sk_assign() can attach an RCU-borrowed listener to an skb at tc
> ingress. Such a socket is held without a refcount and is only valid
> within the RCU read-side section.
> 
> The bridge rx_handler runs after tc ingress, so an skb that carries
> such a socket can enter the bridge. For a unicast forward, and for the
> last port of a flood, __br_forward() forwards the original skb rather
> than a clone; br_forward_finish() -> br_dev_queue_push_xmit() then calls
> dev_queue_xmit(), which queues the original skb past the current RCU
> section. The skb, and its sock_pfree() destructor, can then run after
> the borrowed socket has been freed, i.e. a use-after-free.
> 
> setup_pre_routing() already orphans such an skb ("Must drop socket now
> because of tproxy"), but only on the CONFIG_BRIDGE_NETFILTER path; the
> native forward path does neither. skb_do_redirect() and act_mirred
> orphan a prefetched skb for the same reason, see commit 47a06e426ed8
> ("net/sched: act_mirred: orphan a prefetched socket before redirect").
> A clone never carries a socket (skb_clone() clears skb->sk), so only
> the forwarded original needs orphaning. Orphaning earlier, before the
> rx_handler, would break local delivery, which consumes the assigned
> socket synchronously within the RCU section (br_pass_frame_up() ->
> netif_receive_skb()); __br_forward() is the single point on the
> forwarding arm that every non-cloned skb reaches.
> 
> Orphan a prefetched socket before forwarding, as the sibling paths do.
> 
> Verified with KASAN (generic): a cls_bpf filter on a bridge port
> ingress assigns a listener to injected SYN frames via bpf_sk_assign()
> with no action attached, so the frames continue into the bridge, which
> floods the unknown-unicast destination to the second port with the
> original skb. A plug root qdisc on that port buffers the forwarded skb
> indefinitely. Closing the listener, waiting out the RCU grace period
> and then releasing the plug frees the skb afterwards; without this
> change KASAN reports slab-use-after-free in sock_pfree() from
> skb_release_head_state(), with it there is no report.
> 
> I investigated this issue with the help of an AI assistant. Prompted to
> sweep the forwarding paths that can carry a socket prefetched by
> bpf_sk_assign() for ones the act_mirred fix did not cover, it identified
> the native bridge forward path and drafted this change; the KASAN
> reproducer described above was also written with its help. I reviewed
> the analysis and the patch, and verified the fix on a KASAN kernel
> myself.
> 
> Fixes: 7ae215d23c12 ("bpf: Don't refcount LISTEN sockets in sk_assign()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nima Shirzady <shirzady.1934@gmail.com>
> ---
>  net/bridge/br_forward.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/net/bridge/br_forward.c b/net/bridge/br_forward.c
> index 321e634955..e2d70637e3 100644
> --- a/net/bridge/br_forward.c
> +++ b/net/bridge/br_forward.c
> @@ -14,6 +14,7 @@
>  #include <linux/skbuff.h>
>  #include <linux/if_vlan.h>
>  #include <linux/netfilter_bridge.h>
> +#include <net/sock.h>
>  #include "br_private.h"
>  
>  struct br_fwd_dst {
> @@ -110,6 +111,11 @@ static void __br_forward(const struct br_fwd_dst *fwd,
>  			kfree_skb(skb);
>  			return;
>  		}
> +		/* A socket assigned by bpf_sk_assign() at tc ingress may be
> +		 * held without a reference, don't let it leave the RCU section.
> +		 */
> +		if (skb_sk_is_prefetched(skb))
> +			skb_orphan(skb);
>  		br_hook = NF_BR_FORWARD;
>  		skb_forward_csum(skb);
>  		net = dev_net(indev);

No, this is *NOT* a bridge bug! Sprinkling these orphans in various drivers is absolutely the wrong thing to do.
BPF sk code has no place in the bridge whatsoever, this must be fixed at the root of the problem,
go and fix it in bpf_sk_assign. You can check my bpf sk reference patchset, it can be augmented to
fix this too. This patch is also wrong, but that is even besides the point, I'm guessing you will sprinkle
these in OvS, macvlan, nft etc next, which would be wrong, too. 

Nacked-by: Nikolay Aleksandrov <razor@blackwall.org>

