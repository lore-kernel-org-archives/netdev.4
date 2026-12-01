Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127853;
	b=KK0Ld2Sns/LpcJ0aU37+9QxElIX4W5srI5rCqKxPTI+1HoZUo20UT2jF/7p+b4Sfg35o
	 Jlt0/Bdz80VDNDchz27ymA8eoAB84pYznxrUpq9vyRWzT7RZNIgXQS54M0pZRG1UZF6oy
	 S+wtO5Z1tzRvCc/S/D6jN4CKZEeRjTXtBBtIkOJ620QCH30StjHnTz+q9XdoOdtATfIPo
	 wKYQP7roi8CV+jorKDmezgUGdUC47nXjT87wSHl/WcWYVPjUI3fpfr9FeSbcougt7qb08
	 yruH1K5HJDLKnyY1oZiwag6ZrYi+1OgTuUfxAE/gFH+ZneJeDNgo1aeB6z6Qg3WxP4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127853;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yMiLcDTWvfXyTV0vrH5ixqZ2InGDIyJSlPFnv0P0QUU=;
	b=JpJjvdTF0rjg/tWBvCrk9EPVBcvzu/javlj8V7rHwVQghbr1PwkYiCoBHeeD006MTvk+
	 iS2PMB3YIj5CgtXykKZ9gwBqsRGO/T1hUhSq8aNzBM7b7Ybr5HSKjL0Ff8tUSbsQuNHgs
	 njtiLRAHH1grdat5YAiyihqqKizDhsb4SDJoPnlwwejjNAPAvHhjq2bqP/IMaSkThUTsi
	 hPCJ+ZT/KM7PaGt+KBWbzS8hNLS2Jn114EMWW9kRXB4SkIYP179HDoR4di7me4IxcBcFc
	 P9t4vItToQmvhKX78xOttVuKd86eYOR2RXsaaR4LR1xDEiDHdHwgvrY+NwOJ4I5tHVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bbSHSljA;
	arc=none smtp.remote-ip=95.215.58.242
Received: from mta1.migadu.com (out-242.mta1.migadu.com [95.215.58.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B24606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 12:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bbSHSljA
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uRku7SdLQ5fJsV9EsdU/dAwS3ZLyltpP1avU+uSlJPY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796127851; v=1; x=1796732651;
 b=bbSHSljAJIFmp8f/NJaRonG4r7ULbrRHgac1JMNzMdQCKcObbnnE0Mf0ISeoMY1HXAHRQLNM
 qm7JzeIzVaSX3FkRRFWd6V08kofKXwbN+WemxJAuiEBStpL1Qj1hefMIueCE1YF7c9EIyGlPFOV
 q+zUJN9Mb1Gwg1fxcD91nf58=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 35b3a9647d027736;
	Tue, 01 Dec 2026 12:24:10 +0000
X-Mizu-Trace-ID: 35b3a9647d027736
X-Migadu-Flow: FLOW_OUT
Message-ID: <3ead136c-b984-4558-8ee0-4ad6143fca8a@linux.dev>
Date: Tue, 1 Dec 2026 20:24:06 +0800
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
Subject: Re: [PATCH v1 net] tcp: Skip active TFO blackhole detection for
 passive sockets.
To: Kuniyuki Iwashima <kuniyu@google.com>, Eric Dumazet
 <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>,
 Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
References: <20261201104011.2286047-1-kuniyu@google.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261201104011.2286047-1-kuniyu@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/1/26 6:40 PM, Kuniyuki Iwashima wrote:
> tcp_fastopen_active_detect_blackhole() checks tp->syn_fastopen,
> tp->syn_data, and tp->syn_data_acked to pause active Fast Open
> globally when an outbound TFO connection hits consecutive timeouts.
>
> However, tcp_fastopen_add_skb() also sets tp->syn_data_acked
> to 1 on passive child sockets when accepting data in SYN.
>
> When such a passive socket later hits consecutive RTOs,
> tcp_fastopen_active_detect_blackhole() misidentifies it as an
> active client socket and calls tcp_fastopen_active_disable(),
> disabling active TFO for the entire netns.
>
> This can be reproduced with the script below:
>
>     0 `sysctl -q net.ipv4.tcp_fastopen=0x203 \
>        net.ipv4.tcp_fastopen_blackhole_timeout_sec=3600 \
>        net.ipv4.tcp_early_retrans=0`
>    +0 socket(..., SOCK_STREAM|SOCK_NONBLOCK, IPPROTO_TCP) = 3
>    +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
>    +0 bind(3, ..., ...) = 0
>    +0 listen(3, 1) = 0
>    +0 setsockopt(3, SOL_TCP, TCP_FASTOPEN, [1], 4) = 0
>    +0 < S 0:1000(1000) win 32792 <mss 1460,sackOK,nop,nop>
>    +0 > S. 0:0(0) ack 1001 <...>
>    +0 accept(3, ..., ...) = 4
>    +0 %{ assert (tcpi_options & TCPI_OPT_SYN_DATA) != 0, tcpi_options }%
>    +0 read(4, ..., 1024) = 1000
>    +0 < . 1001:1001(0) ack 1 win 5840
>    +0 write(4, ..., 1000) = 1000
>    +0 > P. 1:1001(1000) ack 1001
>   +.2 > P. 1:1001(1000) ack 1001
>   +.4 > P. 1:1001(1000) ack 1001
>   +.8 > P. 1:1001(1000) ack 1001
>    +0 `nstat -z -a TcpExtTCPFastOpenBlackhole TcpExtTCPFastOpenActiveFail \
>        | grep -E "TcpExtTCPFastOpen(Blackhole|ActiveFail)\s+1"`
>
> Without the fix, the last nstat shows these incremented by
> a passive TFO sk:
>
>   TcpExtTCPFastOpenActiveFail     1                  0.0
>   TcpExtTCPFastOpenBlackhole      1                  0.0
>
> Let's skip passive TFO sk in tcp_fastopen_active_detect_blackhole().
>
> Note that tcp_rcv_fastopen_synack() sets tp->syn_data_acked to
> tp->syn_data so there is no path where only tp->syn_data_acked
> is set to 1 on the active side.
>
> We could check tp->syn_fastopen_child and return early but removing
> tp->syn_data_acked check is stable-friendly.
>
> Fixes: 7268586baa53 ("tcp: pause Fast Open globally after third consecutive timeout")

tp->syn_data_acked was already used in tcp_write_timeout before this commit.
But I think it's ok for backport. We do not backport 4.x anymore.

Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>



> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> ---
> Found by LLM with packetdrill
> ---
>  net/ipv4/tcp_fastopen.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
> index 7f7eb3cc1c04..61e57f21e4e4 100644
> --- a/net/ipv4/tcp_fastopen.c
> +++ b/net/ipv4/tcp_fastopen.c
> @@ -685,7 +685,7 @@ void tcp_fastopen_active_detect_blackhole(struct sock *sk, bool expired)
>  	 * Fast Open globally after hitting the third consecutive timeout or
>  	 * exceeding the configured timeout limit.
>  	 */
> -	if ((tp->syn_fastopen || tp->syn_data || tp->syn_data_acked) &&
> +	if ((tp->syn_fastopen || tp->syn_data) &&
>  	    (timeouts == 2 || (timeouts < 2 && expired))) {
>  		tcp_fastopen_active_disable(sk);
>  		NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPFASTOPENACTIVEFAIL);

