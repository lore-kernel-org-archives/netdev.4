Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610433;
	b=WSp5aNDPk6sYezIqQqyISRNZE+WsX7XYkyfExcRZsibBLS6w70FgpazIiByRmFBR6ROe
	 Ala4V1tDapT01aBUecwOsAt7ipGBSiCGSlmNczlIyuQEssGkMp1XYs21xuvcQPQ4tRt2I
	 oXFpZFC9ushhWDuM9Win/t+9htzMz1xS6rjdl9lQzbotQovyliDzlW3q57px2oqa4Mzib
	 G2abCZv1de7D/EeC31jHGJMLsRrHF5Ngq6mRxj75RpZ1RArtJGd0j3reXNmiI0WtTdhiY
	 PdT0LEwQAnposYEEio8YlsNAgE39XY1FSABuur/R5qFmXdqlymgzbZ01WVD6XPqUBaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610433;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O82nuaZa65ew33GSQc7dnw/sEmfSd4Ncwfnsh9wNlZA=;
	b=mkYgqgjEmwH1tNH6ySnng2h7HDa47lBf8XsTIDutU0kyuiyt8SdmgDlEb46b3MJe6qD8
	 6XnXnm3KzxyUR0lv+fUXzR+coSOXjGs3jECfgVWCz0/CpAh6sloV+mgWEeva9FvtnT8KB
	 q+RbHbzAK+VormFE+ZWzPvXBeSHfBuUEEOPUzd4SMFU3lcB28bXX+t6d3umgXE/c1/3GY
	 6rTlUe196W9PVPWJOXuXihjO69+78PS/c+d6EZ0+5c+4sTLB+0ZsALC1H/KyMCKouAhnh
	 jh1bcEXjriX4zg7XPwrMsc2c0yckSvx1Y0qDDBCIo5hmZpYNk+Veo5oq3RRzsdLQHAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PesmUKAx;
	arc=none smtp.remote-ip=95.215.58.134
Received: from mta1.migadu.com (out-134.mta1.migadu.com [95.215.58.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD2E606A322
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFD2E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PesmUKAx
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pV1NppFEzx4iIyohPSVUSiojUEJZ6ZCt5vzUJhPy2Xc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796610429; v=1; x=1797215229;
 b=PesmUKAxBh+qrCWzvtboqXAG28UftnG7qaR7nHnnfaWKfHveoww6TE9U9MQNFWOR8wr74wZV
 NB/Yl6L+OkzmGP8idFgHC3FAY8GntrbVCZiXi8kuanvYsPfpbvsw0BeCD5URYMhnre/S30cPxB+
 Scv7rH29CzMKn2k9OnBasVWQ=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bfb1e06ea90c8d8f;
	Mon, 07 Dec 2026 02:27:09 +0000
X-Mizu-Trace-ID: bfb1e06ea90c8d8f
X-Migadu-Flow: FLOW_OUT
Message-ID: <f9a53a3a-d829-4997-98ea-262eb4fa62b2@linux.dev>
Date: Mon, 7 Dec 2026 10:26:57 +0800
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
Subject: Re: [PATCH bpf 1/2] bpf: lwt: fix NULL deref in IPv6 reroute
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 Fernando Fernandez Mancera <fmancera@suse.de>, Junseo Lim
 <zirajs7@gmail.com>, Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
 Leon Hwang <leon.hwang@linux.dev>, Yuqiang Sun <izaiahsun@gmail.com>,
 Peter Oskolkov <posk@google.com>, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261122041401.189733-1-jiayuan.chen@linux.dev>
 <DNCMBFMJW17C.36HNP6GCWA26K@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <DNCMBFMJW17C.36HNP6GCWA26K@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/5/26 3:24 PM, Alexei Starovoitov wrote:
> On Sun Nov 22, 2026 at 4:13 AM UTC, Jiayuan Chen wrote:
>> After an lwt prog pushed an IPv6 header, bpf_lwt_xmit_reroute() hands
>> skb->sk to ip6_dst_lookup_flow(). When the flow has no source address,
>> the lookup reads inet6_sk(sk)->srcprefs, and inet6_sk() is NULL for
>> example when:
>>
>>  - skb->sk is a request_sock, e.g. for a SYN-ACK.
>>  - skb->sk is an IPv4 socket, the IPv6 header was pushed on an IPv4
>>    packet.
>>
>> KASAN: null-ptr-deref in range [0x0000000000000040-0x0000000000000047]
>> RIP: 0010:ip6_route_output_flags+0x279/0x4c0
>> Call Trace:
>>  <TASK>
>>  ip6_dst_lookup_tail.constprop.0+0x26e/0x1050
>>  ip6_dst_lookup_flow+0x101/0x1e0
>>  bpf_lwt_xmit_reroute+0xc18/0x18b0
>>  bpf_xmit+0x28f/0x400
>>  lwtunnel_xmit+0x2a7/0x620
>>  ip_finish_output2+0xa67/0x1f80
>>  __ip_finish_output+0x510/0x7e0
>>  ip_finish_output+0x2f/0x320
>>  ip_output+0x171/0x3e0
>>  ip_push_pending_frames+0x200/0x260
>>  raw_sendmsg+0x114c/0x3680
>>  inet_sendmsg+0xdf/0x100
>>  __sys_sendto+0x3ef/0x500
>>  __x64_sys_sendto+0xe0/0x1b0
>>  x64_sys_call+0x1375/0x27e0
>>  do_syscall_64+0xe7/0x630
>>  entry_SYSCALL_64_after_hwframe+0x76/0x7e
>>  </TASK>
>>
>> Pass the full socket, and no socket if it is not an IPv6 one while the
>> flow has no source address.
>>
>> Fixes: 3bd0b15281af ("bpf: add handling of BPF_LWT_REROUTE to lwt_bpf.c")
>> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
>> ---
>>  net/core/lwt_bpf.c | 6 +++++-
>>  1 file changed, 5 insertions(+), 1 deletion(-)
>>
>> diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
>> index 72c86ff2a847..33f710d92106 100644
>> --- a/net/core/lwt_bpf.c
>> +++ b/net/core/lwt_bpf.c
>> @@ -278,7 +278,11 @@ static int bpf_lwt_xmit_reroute(struct sk_buff *skb)
>>  		fl6.daddr = iph6->daddr;
>>  		fl6.saddr = iph6->saddr;
>>  
>> -		dst = ip6_dst_lookup_flow(net, skb->sk, &fl6, NULL);
>> +		if (ipv6_addr_any(&fl6.saddr) &&
>> +		    sk && sk->sk_family != AF_INET6)
>> +			sk = NULL;
>> +
>> +		dst = ip6_dst_lookup_flow(net, sk, &fl6, NULL);
> 
> Is this still needed? Resend if necessary.
> 
> pw-bot: cr


The issue still exist.

If we can only move forward aftger gettting an ack from netdev folks,
it is pretty difficult nowadays. We'll just have to leave the issue here.


