Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956463;
	b=UgZTeredh3Xk8/dDrEMkN8hOQm7MACsglqaz6UqXMIp+1p2NXqTAKiDi/IhUQ19WZHD/
	 Zp3YhjB3yb+vrEAH0V60I8aI5kYHQdts8E1rtZcWzqbAYbtJRYbfWzuM+/CH3IyQrUkXF
	 u/co5nM38+FVxwnb2/TM9dBLlAi/neIW53SSbfqZNuoI/6iZUDI0ga4K//ORBRWJ/U2IG
	 gMqPKmtmiOi7fDti8VxCCzzMH1ir4P7gxukm7njUp21bwiNYVEhRLKb+NEXEZv19Lps86
	 iUgd4JgQ2QN74pLYKOGAoVJYAVCrMBS8IZ5o0RuUbOuV+Vy+/ZMQ0pLNwqJcxcZ4vog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956463;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DpsoaShnhzSMvNbX0g5YEeIcF1HlGITYEgF1XuJAHDk=;
	b=IKx7muic6X6XUzwInVmwuXYpKeiFnjZ96gTGjC5wLeGqIKko6If7WQAhhTPg55VnFlDF
	 /XxJ9Er4iCpScdGIjdj4InMd4v3rDUf51LZWBY+B/7tSVOCWjMWPyOeDmQDvUNRD4wGjC
	 CtK7S7SKbYwJQ/isA9CeNcjQu77QGWYn9s/QFuUFurOY6v5i1cEaCIv7iMGQexn0bRFa4
	 5Qrse04j37XltZQMSGuX2xUjOKD0n8owq8kQlcKjkQvrrbcWmgUlaS6SdG7GL1r4J0WXb
	 FCEBWd9ng1AdJr6tmmK5bpI6FhTnkslKvmK5bF90icJGmEFC330ZWu5fvga53F+r54A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cdg0oyjx;
	arc=none smtp.remote-ip=91.218.175.125
Received: from mta0.migadu.com (out-125.mta0.migadu.com [91.218.175.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65EC606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cdg0oyjx
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iZZ0PkfPxO+ZssLX74BXziz6pd53new0ZXhmaf10WA8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796956460; v=1; x=1797561260;
 b=Cdg0oyjxU0YGP46osPzZBnIvB1uj3CbC04n8tp7ukFBfU9r4Fbqgoay6Dj5/R2EKKSgCaUHq
 7cboo8AJEVuhNH9T3k3EKDI9vaRsJDhGDKtS3Z8wLCkT6IB+sZYVz0ah6d8uFs2m8cbAdqlCgtQ
 MbqMTXP8rict85ajItFXW6GU=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9e687059a33a9565;
	Fri, 11 Dec 2026 02:34:20 +0000
X-Mizu-Trace-ID: 9e687059a33a9565
X-Migadu-Flow: FLOW_OUT
Message-ID: <1bc86f5a-2e3f-4c5f-96df-10d899c017ec@linux.dev>
Date: Fri, 11 Dec 2026 10:34:13 +0800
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
Subject: Re: [RFC] Optional TCP control-header NOP padding against encrypted
 Wi-Fi frame-size side channels
To: =?UTF-8?B?546L6Ieq5by6?= <ziqiangwang@mail.tsinghua.edu.cn>,
 netdev@vger.kernel.org
References: <120e2c57.45cc0.1a259e41e00.Coremail.ziqiangwang@mail.tsinghua.edu.cn>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <120e2c57.45cc0.1a259e41e00.Coremail.ziqiangwang@mail.tsinghua.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/9/26 4:20 PM, 王自强 wrote:
> Dear Linux Networking Maintainers,
> 
> 
> We are writing to share our findings on an off-path TCP injection side channel over encrypted Wi-Fi networks (published at NDSS 2025, "Off-Path TCP Hijacking in Wi-Fi Networks: A Packet-Size Side Channel Attack") and to inquire about the feasibility of an optional TCP-layer hardening mitigation in the Linux kernel.
> 
> 
> 1. Problem Summary
> Even under WPA2/WPA3 link-layer encryption, 802.11 data frame sizes remain observable and correlate deterministically with upper-layer packet sizes. Because Linux TCP emits distinct header sizes for IPv4 RST (54 B), pure ACK with Timestamps (66 B), and D-SACK ACK with Timestamps and SACK (78 B), an unprivileged off-path attacker sharing the same WLAN can distinguish these responses by encrypted frame length to infer active TCP 4-tuples, sequence numbers, and acknowledgment numbers.
> 
> 
> 2. Prototype Evaluation
> To eliminate size distinguishability among pure TCP control segments while preserving full wire-level compatibility, we prototyped a Linux Netfilter (NF_INET_LOCAL_OUT) module that pads pure IPv4 RST (+24 B) and pure ACK (+12 B) headers with standard TCPOPT_NOP options to a uniform 44-byte TCP header (78-byte Ethernet frame, leaving data-carrying segments unchanged).
> 
> 
> Across 12 paired runs per workload under TCP CUBIC (100 Mbps, 60 ms base RTT; median after one-pass Tukey 1.5x IQR filtering), the measured overheads are modest:
>   - Bulk download (30 s): 0.07% bandwidth overhead, 0.58% latency change
>   - Web browsing (1,000 reqs): 0.41% bandwidth overhead, 0.26% latency change
>   - Interactive (128/256 B): 3.71% bandwidth overhead, 0.01% latency change
> 
> 
> 3. Question for the Community
> Would the networking maintainers consider an optional, disabled-by-default hardening sysctl (e.g., net.ipv4.tcp_pad_control_headers) implemented directly in the TCP output path worth exploring, or are there practical stack, hardware-offload, or middlebox considerations that argue against uniform control-header padding?
> 
> 
> Our proof-of-concept and technical details are available at:
> https://github.com/Internet-Architecture-and-Security/Packet-Size-Side-Channel-Attack


I think you are on-link and can sniffer all packets.

This is a link-layer traffic-analysis problem and the fix belongs at the medium or a tunnel.

