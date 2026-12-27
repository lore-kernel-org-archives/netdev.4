Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798378219;
	b=cMMb3yVEJRxAs9Y2TcJLmm72lq9aOoJfTeWWTr3Kpt1gFqsKfwfj/fore1/9hKYs/6i1
	 xKfUEs91OqKM2ErKdVOEw4HkY7GLt8vkZo6ugNxL2HkqWLvqI0BH7uHqGTa/J2y2C0sG+
	 lzq7Exs+rSePW/TDPRz0AC5zK+gr/WlQhnSb13X3qUOqTjT39+13cFxuPio9G1IYrlBJW
	 7iSPj2BHmhuHaztb0rmozF7Iur0L9q18IZLCMIEsq5PxzV/rvBpL4rGKB7r2Q4JcZmXl+
	 mYrItIuCk1ljKWH5GZv8lKp9xPHj1/LvF2cLhileKOY93xbAVfylDtPxRqjZtWOQv6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ED+87ysPKoi2gYJRvJUko5E8OItDNRK1vW1jdMTsivQ=;
	b=lNQA86A2waUM3Eb0sZlW341yAS3ZmNVmokpZkQyo4Cu9S7TvCAAyN/DHIZrCOFr21qni
	 s10FIwPz1eq0ur+sCUdez10lbp/7eSdIt1qsbNu+HcY6C5FrlUGBPsiwwkn+GcHI9tv0W
	 IQUEpEgwwYS4o9FFjQA2K2vO1ygNA/sK+AhnKl2U6BcVaWEYrH1mNhXghkfCAazmaRwKA
	 aSuY75jRNDbPLD4mfDM5n5ovPOlQ/QOr/MswcI9Hej8QB9AyQISqCdeXfEfg92W6w/mTF
	 pZc/vRAwq3gqgajHGgx0RbPdQiPXzdsvhMsDgGRlLfizRM/Hs3kNcvv1JhPla1ZHlAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlpIu8vA;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159BA606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 13:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 159BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlpIu8vA
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso38763485e9.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 05:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798378217; x=1798983017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ED+87ysPKoi2gYJRvJUko5E8OItDNRK1vW1jdMTsivQ=;
        b=dlpIu8vAVA2SnFgsQt1BSepdWy0tCHrzPuipCKEJKD/NgT7xtrqItsoo2wXIbpPq/3
         8LrqGFTTwTaVcBPIJoDWJkzlYitsnRJHdAybzWSHQHnMmITR+gVFCXTf27SzUrEGCnkZ
         mnFZ46y/8S1pO5cG9ivaQcGO/zBvLCGO8hsxyNHViI8zKDxP1wH7FxfybeZ3KntivjOZ
         n+saB1yvbxQxhkcIjgg0tPgQBblowsWgeO8Ntr3NBJneYXj6b5VeO6dHe3eFeizGwUsp
         7Aoith7mL8gW6HOpVKOSvFLOfbQPc8NMOQHfUB8RP+kbQoeV1SgIX8xmghDeCkZnGRWF
         3VSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798378217; x=1798983017;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ED+87ysPKoi2gYJRvJUko5E8OItDNRK1vW1jdMTsivQ=;
        b=ujy5cE7i0tikLrdB1K9miJHrRQ4q8+aImw5PR3AAZsMsL9btBOLYg30ib/fzZ722Nz
         oyzZxjLtCJ4K7kbFbPNf/HK5PDxLYC9PVmbj9sBwI8Kp27UoE47PGTeyhVIEiNgDDhGi
         GjOY9ennGFVkMfyVyoPfavJONLWN9vhJhJMPcrikaBJXgocFfwbHmPqwHMflWhkEk87I
         /1ne1D3LX5fP0y4o5QHO8fjmic7WRdaqhvZJ3BFLcRSw+l3mEEH2SCtWQpAQaDCoDmWL
         Pp7NaXb9Lc7Y4or9N29OXzZeS3pbQX0cjM40/1XtZrgQIrAYoMVma82hwec6QFdy3XKu
         425w==
X-Gm-Message-State: AB4q+uG5yPRJWOw0B4KEaTdRVxRv+lGtlSHXlpqRJJoO88GMrYVbYIvk
	vC4MXRcfTgB/Co37WNtXBOUdiJVDi0vdBnQOvgFh5JvuiDZIcutnIcl8
X-Gm-Gg: AZFdTZf+79JQf+uJ9uUMQbH/cdg4JuHBqc2NkdyMX71meM/ktMMW8DIxCYhHJvDw+To
	V5yoEmJYK6dBT2g6Kpe0jEmouDbgbVfnG7Wmht8BFflj7BtJoirskUtre4N0C+DspLYjRXRxqdn
	6TQquLzuj78vdo5wkRf3BVoOzSRFdRPajtUxMp9gyQ4eiZ4SG7KkB0ca0LkhBMyTvdNc8usaQmO
	msawnUW5/pu0ETRc6anDgpLNfCKxJxB/63XgremgTKhwLUNsTh9qwQiILzNwF/nmZvQPdfNkSgR
	47Vb0qKCnzj1iVQdQS7YKFN2SjkXIDxf2aToftg07j0+1SZKcrF6dQMJAeJXrfk3n+oDNzONmdi
	mnS7KafKQf9tQRSYgsDwgC2sw4DYR934B6KQKS16/gV7yl4y/WKuY0XC9f5/InLJA90KV52H1Pe
	3w5tlImxGIuGMcj+HGqz4TkSeDUF9zEaKF/OpT5sE9NMJltKMymTUdE3iWsdy4fvzFWR4PoN5Oi
	BCv6VXAVO+rYZCnrjIwDDX/JysE/XsYgE/0iXUlMJz0p8Pp/g24eLx0F5MFvPCvtOfEBwuCSlwh
	6Fb7mlQs3Z0OrvqCjjUeGQjtKFk8/yC+A+AtwqdN/beZ8n29YyRhB2/8Ynb1MQtfcGWoB4Kb8Wl
	XFZr7/F+Qd9SPg72KRsv/DZCS82VX
X-Received: by 2002:a05:600c:4616:b0:4bd:8206:e828 with SMTP id 5b1f17b1804b1-4bdccf5d191mr216536325e9.12.1798378217233;
        Sun, 27 Dec 2026 05:30:17 -0800 (PST)
Received: from ?IPV6:2a02:a03f:a75e:9a00:f0fd:2a22:993e:a4f2? ([2a02:a03f:a75e:9a00:f0fd:2a22:993e:a4f2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm36426300f8f.33.2026.12.27.05.30.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 05:30:16 -0800 (PST)
Message-ID: <5a7d0f3b-5253-4342-a879-01c717260e3a@gmail.com>
Date: Sun, 27 Dec 2026 14:30:16 +0100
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
Subject: Re: [PATCH net v4 2/2] seg6: drop the packet if no outer source
 address is available
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrea.mayer@uniroma2.it, liuhangbin@kylinos.cn
References: <20261223171930.7695-3-justin.iurman@gmail.com>
 <179818682973.179043.2846730260349864339@kernel.org>
Content-Language: en-US
From: Justin Iurman <justin.iurman@gmail.com>
In-Reply-To: <179818682973.179043.2846730260349864339@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/25/26 09:20, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] When source address selection fails, bpf_push_seg6_encap() in
>    net/core/filter.c returns the error to the BPF program but leaves the…
> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the patch adds
>    another instance of it.
> - [Medium] This problem wasn't introduced by this patch, but the HMAC
>    failure path in __seg6_do_srh_encap() (net/ipv6/seg6_iptunnel.c) still…
> 
> --
> 
> seg6: drop the packet if no outer source address is available
> 
> This commit makes set_tun_src() return the error from ipv6_dev_get_saddr()
> and selects the outer source address before skb_cow_head() and skb_push().
> When no source address is available, the lwtunnel and seg6local callers now
> drop the packet, and the BPF callers return the error to the program.
> 
>> diff --git a/net/ipv6/seg6_iptunnel.c b/net/ipv6/seg6_iptunnel.c
>> index 76a0d8515d7be..f5002a26495fc 100644
>> --- a/net/ipv6/seg6_iptunnel.c
>> +++ b/net/ipv6/seg6_iptunnel.c
> 
> [ ... ]
> 
>> @@ -164,8 +167,14 @@ static int __seg6_do_srh_encap(struct sk_buff *skb, struct ipv6_sr_hdr *osrh,
>>   	struct ipv6hdr *hdr, *inner_hdr;
>>   	struct ipv6_sr_hdr *isrh;
>>   	int hdrlen, tot_len, err;
>> +	struct in6_addr saddr;
>>   	__be32 flowlabel;
>>   
>> +	err = set_tun_src(net, dev, &osrh->segments[osrh->first_segment],
>> +			  &saddr, route_tunsrc);
> 
> [Severity: High]
> This is a pre-existing issue, but the patch adds another instance of it. Can
> osrh change between validation and this read when the SRH comes from a BPF
> program?
> 
> bpf_push_seg6_encap() in net/core/filter.c validates the SRH in place and
> passes the same pointer on, without a private copy:
> 
> 	if (!seg6_validate_srh(srh, len, false))
> 		return -EINVAL;
> 	...
> 		err = seg6_do_srh_encap(skb, srh, IPPROTO_IPV6);
> 
> The verifier accepts a map value pointer for this argument, so another CPU
> or user space can modify the SRH after the check:
> 
> CPU1
> bpf_push_seg6_encap()
>    seg6_validate_srh()         <- hdrlen and first_segment are valid
> 
> CPU2
> array_map_update_elem()       <- or a write through an mmap of the map
>    raises hdrlen or first_segment
> 
> CPU1
>    seg6_do_srh_encap()
>      __seg6_do_srh_encap()     <- reads both fields again
> 
> The older part of this is in __seg6_do_srh_encap():
> 
> 	hdrlen = (osrh->hdrlen + 1) << 3;
> 	...
> 	memcpy(isrh, osrh, hdrlen);
> 
> If hdrlen was raised after validation, can this memcpy() read up to 2048
> bytes from a buffer that may be only 24 bytes long, and place adjacent
> kernel memory in the outgoing packet?
> 
> The new part is the osrh->first_segment read in the hunk above. If it was
> raised to 255, the daddr passed to ipv6_dev_get_saddr() is 4088 bytes past
> the start of the SRH, and it is dereferenced when no tunnel source is
> configured. Before the patch, this address came from the copy in the skb.
> 
> The outer source address can now also be selected for a different SID than
> the one later written to hdr->daddr.
> 
> Would copying the SRH to private memory before validating it in
> bpf_push_seg6_encap() close both windows?
> 
>> +	if (unlikely(err))
>> +		return err;
> 
> [Severity: Medium]
> Does this early return leave the skb marked as encapsulated for the BPF
> callers, even though no outer header was pushed?
> 
> bpf_push_seg6_encap() in net/core/filter.c updates the skb before the call
> that can now fail here:
> 
> 	case BPF_LWT_ENCAP_SEG6:
> 		skb_reset_inner_headers(skb);
> 		skb->encapsulation = 1;
> 		err = seg6_do_srh_encap(skb, srh, IPPROTO_IPV6);
> 		break;
> 	...
> 	bpf_compute_data_pointers(skb);
> 	if (err)
> 		return err;
> 
> Neither change is undone on error. With no seg6 tunnel source configured in
> the netns and no usable source address, both of these now return
> -EADDRNOTAVAIL with skb->encapsulation still set:
> 
>    bpf_lwt_push_encap() with BPF_LWT_ENCAP_SEG6
>    bpf_lwt_seg6_action() with End.B6.Encaps
> 
> A failing skb_cow_head() could already have this effect, but source address
> selection is a persistent, configuration-driven trigger. Previously that
> case returned success with an outer header in place, so the flag matched
> the packet.
> 
> If the program treats the error as non-fatal and returns BPF_OK, the plain
> packet continues through bpf_input() or input_action_end_bpf() with the
> stale flag, and __netif_skb_features() then applies the tunnel offload
> features:
> 
> 	if (skb->encapsulation)
> 		features &= dev->hw_enc_features;
> 
> As one example, ice_tx_csum() in the ice driver takes its encapsulation
> branch, finds TCP as the outer protocol, and ends up here:
> 
> 		default:
> 			goto checksum_sw_fb;
> 	...
> checksum_sw_fb:
> 	if (first->tx_flags & ICE_TX_FLAGS_TSO)
> 		return -1;
> 
> Would a forwarded TCP/IPv6 GSO packet be dropped in this state?
> 
> bpf_lwt_push_ip_encap() sets the inner headers and skb->encapsulation only
> after skb_cow_head() has succeeded. Could bpf_push_seg6_encap() do something
> similar, or restore the state when the encapsulation fails without pushing?
> 
>> +
>>   	hdrlen = (osrh->hdrlen + 1) << 3;
>>   	tot_len = hdrlen + sizeof(*hdr);
>>   
>> @@ -213,7 +222,7 @@ static int __seg6_do_srh_encap(struct sk_buff *skb, struct ipv6_sr_hdr *osrh,
>>   	isrh->nexthdr = proto;
>>   
>>   	hdr->daddr = isrh->segments[isrh->first_segment];
>> -	set_tun_src(net, dev, &hdr->daddr, &hdr->saddr, route_tunsrc);
>> +	hdr->saddr = saddr;
>>   
>>   #ifdef CONFIG_IPV6_SEG6_HMAC
>>   	if (sr_has_hmac(isrh)) {
> 
> [Severity: Medium]
> This isn't a bug introduced by this patch, but can the HMAC failure path in
> __seg6_do_srh_encap() still leave a partly built outer header on the skb?
> 
> The error return comes after skb_push(), and skips both the payload_len
> write and the checksum update:
> 
> 		err = seg6_push_hmac(net, &hdr->saddr, isrh);
> 		if (unlikely(err))
> 			return err;
> 	}
> #endif
> 
> 	hdr->payload_len = htons(skb->len - sizeof(struct ipv6hdr));
> 
> 	skb_postpush_rcsum(skb, hdr, tot_len);
> 
> seg6_push_hmac() returns -ENOENT when the SRH has the HMAC flag set but its
> key ID is not configured, and -EINVAL when the HMAC TLV is missing or
> malformed.
> 
> bpf_push_seg6_encap() then returns the error to the BPF program without
> removing the pushed header. If the program ignores the error and returns
> BPF_OK, can the packet go out with two stale headroom bytes in the outer
> payload_len field?
> 
> seg6_do_srh_encap_red() has the same early return, but only the lwtunnel
> paths reach it, and they drop the skb on error.
> 
> [ ... ]
> 

The bpf SRH race, the stale skb->encapsulation, and the HMAC error path 
are all pre-existing issues and will be fixed separately. It doesn't 
prevent this patch from being merged. We'll sync up with Andrea to take 
care of them.
