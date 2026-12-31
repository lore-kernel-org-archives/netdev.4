Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723166;
	b=pU0We+J8X0ltjR4rUpyLGWD5UbXPaC3Shu8b84XlcWDNdseegv/BXk9JEF8Rt6+a4yL7
	 D86FcwMC4k8x1TUvcsQjDFF2DLNM2ZoISgaZ6BPITx0Tj6bmT32X6uUaj0Fo1ic08ytOH
	 Zq/P0YlEQooifuajc2485URzsZwEBG1lrNag/1Ug57OYt9oE7RImr7KXs3Kom3xpExpH7
	 sm8jBIyLyavTRutfR2Sd3edUZf0fusgrSogW3oDLlPI7sOKBijkoNthBysFrRGpjbN+Os
	 MkyTEXG34wwju33Tbm8LH2Yq9Nu8xysORykarqD9P9Zatf7+PhNdkKYT8e11fmHDGbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QzjVYvclwwmmaqqZKGkY7VD4vxLgB5xW0+TCwBmTjUg=;
	b=R3srBckqMWPU6W6N9jF9wfhpQjkMhEGPhAAuRAETMNy0FFhOikii1JXdB/gYlFT1D7C8
	 t5pxBptP7Nrl21raFSHfzJPNT+kuwN9biHKX9k3X7wFH3cVSq5R6YHICcq0v8GKWzE3/T
	 xqHUmGbtQg0E1bbBAKHN7BygIEJKdtv4F3YiRygjSCkoyBryAd3u9mGff/uwIWZFOcpZ5
	 LN2CYfi9zpTFyuAkDbvT2dZ0PIKMapP4lgAJblU6SizQq5KQbE9r36Q6qwdizq+GImQk+
	 +V2H5KVUApc8BwXQw/ixDFwvTq7dGwUesHmhra4yuwfJ5hHvawOim3VTbWwskyWlmJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="XT1/brwB";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745D6606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 13:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745D6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=XT1/brwB
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso5205142f8f.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798723164; x=1799327964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QzjVYvclwwmmaqqZKGkY7VD4vxLgB5xW0+TCwBmTjUg=;
        b=XT1/brwBlIMgi07wDVhYdm3/BTPoZrov365SO6Sp7Ef6Fw7u6iIgP7GTr1+46fexFr
         9sZUNE+Uwb/tBC3Xf17iTyR1u0qoosjr5ANspf+ZIhWy8dqGB2ecJTf/3h/5qRm7lgD9
         QjxPNPN5paIMknesxc8dja/Uqvy+C9Jt6VECpTNSs4BleFOB4NefOFYNPZLnXhMjAqKi
         7wH2bvG+OcD/yxxImRAMIAKjvLu8afV7rNxwwUDLa6Jw7XSXcqYR1nfP97baKc6P5+JB
         hdH1SLbXxsnuc6tH+2ypC+iRPrkjfWqsC8LITFIybYQy/M8xP+6HC7UExKdADNYheBQg
         9Igg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798723164; x=1799327964;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzjVYvclwwmmaqqZKGkY7VD4vxLgB5xW0+TCwBmTjUg=;
        b=lfW0Ws8LKsrOJGy9jw8p1Kl/4E269L++E3geh3Va66AcCDLNgRjz8T67bZsAdJyR7C
         074v5CAGeMw/sTw7FFArHfCgSyOHcb3OErHwknspe+KH1yvlnt6djGKRcTPK5aJcVer7
         yyaTQD9jcTzGD+Lt2iNLKQKZ/F6Yt6ZpLPTroTNXEGReU7SJzbHvDptxDwHgaj2Xh/3U
         BXWOTpgkJPd3T41ecrcvd1nlbm2Gp8gxQDM0ebENNhqWAYbc1TdKzce2RSs6sHKedKlM
         lgfSAF77rF7oSQwQUy7iOF+K4xzOTZHS8LNNOoNsY9nGt4nPOM7OXrDc3wE+sCUe+eVN
         o+4w==
X-Forwarded-Encrypted: i=1; AL+hErHum5CUxoC32DZMRT7LAtjLomJ3stJSwivrp3byUOAddu5+RPsLj+666fZA/tFVK41Nlt9o6tI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbHVzeyLkz9z8glOo8gxQAkz/pYCqbeAQ1bTdRLXycjw4pBF4N
	IILcjlVuvHN7ZRTJIoric7n6o4okoDSjlP6Li5hInN3cMy3oiVnMpeK5AZlZ7XSLoSw=
X-Gm-Gg: AZFdTZfiP0Nk0IkKQ+f1beQCG21F0SHBsAUj3h0Y3YicTyhTuzKeLpJM7PJ3YGDHGvM
	DbNQ8C8MO1vUfQ/jZd+kFMmwz1zWrGOLTgfDFDpcOurRJH2fFz983/PTTGNX9mezPoQblGnDJ84
	tvOzk59VpYJNu+kct1OqiVY4YbU4aF7LwSAdVOgvisdH5odn03jhS9l69maXOarFvBacH3bK0eH
	6FFF+2MqmqQh3ybf6sjbqXbHOyeQiF96wKT81+ei7kqlnOlZ7RGU7q/zhRpkcC/SuATjmnYiwrb
	PkbOMg2WIrKUfILfIk66Via1S8MKdc2iRJbLew2qQ7ilKPWxC6VZWCQY4I8PatzdIBXa6LrzKUB
	7yj+DVNf+RwcNsszM1JViIqtc9N7cMmA6k3o7AqiQsBP2gFp4Ijd5ynq+MaQoJQxC7t/trvTmFv
	Ssh7x3rxc5Mgb3uGoBpVoSnW/Ug+vE/fSw17jkRWxkyDhcgfupw3VuEIIC/m3eMW2u5lxTihote
	64R/4aK3Bl0zjhkPUEYoVJ5bueX/CMoubLccRiWw6SzhwS9dKGt2vBET8qNHlQ6wjm3g+/edbJ6
	aZoM4C7CwTXUdQqyak263oz97fpqrOvfOEMEzm4L5cp7O84URG48IHc=
X-Received: by 2002:a05:6000:18a9:b0:4ef:83b3:fc2e with SMTP id ffacd0b85a97d-4effbcca0d9mr46943203f8f.42.1798723163563;
        Thu, 31 Dec 2026 05:19:23 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm24828208f8f.0.2026.12.31.05.19.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 05:19:23 -0800 (PST)
Message-ID: <876e5563-016c-4b45-967b-33687a233ede@blackwall.org>
Date: Thu, 31 Dec 2026 15:19:21 +0200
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
Subject: Re: [PATCH net] net: bridge: use RTM_NEWLINK for VLAN membership
 notifications
To: zengwenzheng@ncti-gba.cn, idosch@nvidia.com, netdev@vger.kernel.org
Cc: horms@kernel.org, teel4res@gmail.com, pabeni@redhat.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, bridge@lists.linux.dev,
 willemb@google.com, Ido Schimmel <idosch@nvidia.com>
References: <20261231-bridge-vlan-notify-v1-1-f6ec739fe2cd@ncti-gba.cn>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261231-bridge-vlan-notify-v1-1-f6ec739fe2cd@ncti-gba.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 19:49, Zeng Wenzheng via B4 Relay wrote:
> From: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
> 
> Cheng Yongkang reported that adding a VLAN with RTM_NEWVLAN sends
> RTM_SETLINK to RTNLGRP_LINK listeners. Removing it with RTM_DELVLAN
> sends RTM_DELLINK even though the port is still present. Both events
> also lack IFLA_PROTINFO because br_fill_ifinfo() only includes it
> for RTM_NEWLINK on a port.
> 
> br_vlan_rtm_process_one() maps the VLAN command to a link operation
> for br_process_vlan_info() and reuses it as the notification type.
> Keep the mapping for the operation, but notify listeners with
> RTM_NEWLINK, as br_setlink() and br_dellink() already do.
> 
> The report described a multi-agent workflow and QEMU testing.
> To reproduce, attach a dummy port to a bridge, listen on RTMGRP_LINK
> and add and remove VLAN 123 on the port using the VLAN API.
> On x86_64 and arm64 QEMU guests, both operations now emit one
> RTM_NEWLINK with IFLA_PROTINFO. Repeating the add emits no event.
> The legacy link API still behaves the same. The test used a standalone
> rtnetlink client, without kernel instrumentation or error injection.
> Kernel selftests were not run.
> 
> Developed with assistance from OpenAI Codex.
> 
> Fixes: f26b296585dc ("net: bridge: vlan: add new rtm message support")
> Reported-by: Cheng Yongkang <teel4res@gmail.com>
> Closes: https://lore.kernel.org/r/20261022091618.3651826-1-teel4res@gmail.com/
> Signed-off-by: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
> ---
> net: bridge: use RTM_NEWLINK for VLAN membership notifications
> ---
>  net/bridge/br_vlan.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/bridge/br_vlan.c b/net/bridge/br_vlan.c
> index f88b8c0d4da0..ecc8854d7baa 100644
> --- a/net/bridge/br_vlan.c
> +++ b/net/bridge/br_vlan.c
> @@ -2295,7 +2295,7 @@ static int br_vlan_rtm_process_one(struct net_device *dev,
>  
>  		/* notify first if anything changed */
>  		if (changed)
> -			br_ifinfo_notify(cmdmap, br, p);
> +			br_ifinfo_notify(RTM_NEWLINK, br, p);
>  
>  		if (err)
>  			return err;
> 
> ---
> base-commit: 6fd6541e74a6a6b6e5d5683230fd2df8d6eefaff
> change-id: 20261231-bridge-vlan-notify-d173bfaad830
> 
> Best regards,
> --  
> Zeng Wenzheng <zengwenzheng@ncti-gba.cn>

(+CC Ido)
No. This is wrong. Ask your bot why this would break uapi. The ship
has sailed long time ago. Also next time make sure to CC all maintainers.

Nacked-by: Nikolay Aleksandrov <razor@blackwall.org>


