Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886818;
	b=OmHYsDJBKeea5eu54KAYFcWhhvM6CGXPE6if3AC55vF2gWLbxhIZsVv6CmsMM7SYFhJ1
	 zfWGY6FXltjZtT+E1in1T541FBN1j4EIqAAoddoKb+L8jfdxDk2ZpfP2CbNUwcGD/BsXn
	 wx2wmkUr0qsk2rTKAaEx6DGo20M7v6aMydu2MCA7JXtJXbSOxOJerkdyn2d4oL1kU1JrH
	 WDUn3hlL4U8ysz9nSost2ovQ3m+GZeYa+7BOWQnm8Jbbp0mADm3gFGNRfgZe90roCw9Ab
	 d69etsJNQhMIfqieACHGBZODHKLVZyG7uGyzIxbNJXInss4jS0oZn1/AeKBw+IQ9nvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886818;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wqEtDv69IiwvX0d9aFCv0gH5zhVkeBBj+RcYbv8nloA=;
	b=dGdsUmg757fcA5aN535ymZjwVY3/ZdNH31Bhhndi9V5L8yRBE4Ld2nwCbteLZe+OmfPW
	 rKvuL/Mke82fKTIgrN7kPmjuUMXvLhpnhBNYfYaEkNU26cKj4GCsEZ4B4ZVDlzp0cbylX
	 gYbkztxX62/emSJD8+qJ7kDX+MJzU76rmHJKCGWt7FnWtyKEcWU/76QNGfJh8VtsJn6pP
	 VS9taBiHeQkm24DdztGMw9G/9yDtSsMu1fFUzlLbSfIY9KRp/gB/rdIq7tg0u2IeUb7xT
	 MHDNvwquMjxecgUpXXQs7RZDv+Wo540wzHKTzxUZ7WwBGADn1f181A4Lc1TEMPHTxww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dxfJxlRJ;
	arc=none smtp.remote-ip=91.218.175.146
Received: from mta0.migadu.com (out-146.mta0.migadu.com [91.218.175.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C27606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dxfJxlRJ
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aUVhcPnmaG6i9y2PLXMfiS5VJ/t5dlGnBfLw3rARmHM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796886815; v=1; x=1797491615;
 b=dxfJxlRJCbSN1S0vfEVf01uQLzgPpIXBHi/HqLd8OOdaTNUXIUXEj/QHCi8FffdswltLAv7K
 FkElura3O7b78m4Vh5//KnMLrlk0bOzZWtVdvjWZ7ap77G57FaXAX0kaKK/LR1jvcSa0qIoX7U4
 krxK/jq40ukFf+taUWDBQLdQ=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 883129ede1c6bbff;
	Thu, 10 Dec 2026 07:13:35 +0000
X-Mizu-Trace-ID: 883129ede1c6bbff
X-Migadu-Flow: FLOW_OUT
Message-ID: <f3874f21-e582-4abf-90a8-856c64147e45@linux.dev>
Date: Thu, 10 Dec 2026 15:13:27 +0800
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
Subject: Re: [PATCH net-next] tcp: make tcp_timewait_state_process() drop
 monitor friendly
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
References: <20261208105508.315881-1-jiayuan.chen@linux.dev>
 <179681388265.3148.8748584531483119769@kernel.org>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <179681388265.3148.8748584531483119769@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/9/26 6:58 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The fix is incomplete for RSTs that kill a timewait socket.
> 
> --
> 
> tcp: make tcp_timewait_state_process() drop monitor friendly
> 
> This patch sets *drop_reason to SKB_CONSUMED in
> tcp_timewait_state_process() in two cases: when a FIN moves a FIN_WAIT2
> timewait socket into TIME_WAIT, and when an RST kills a FIN_WAIT2 timewait
> socket. As a result, sk_skb_reason_drop() calls trace_consume_skb() for
> these packets instead of reporting them as NOT_SPECIFIED drops.
> 
>> diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
>> index 934012cdac276..9def69562231d 100644
>> --- a/net/ipv4/tcp_minisocks.c
>> +++ b/net/ipv4/tcp_minisocks.c
>> @@ -143,8 +143,10 @@ tcp_timewait_state_process(struct inet_timewait_sock *tw, struct sk_buff *skb,
>>  			return tcp_timewait_check_oow_rate_limit(
>>  				tw, skb, LINUX_MIB_TCPACKSKIPPEDFINWAIT2);
>>  
>> -		if (th->rst)
>> +		if (th->rst) {
>> +			*drop_reason = SKB_CONSUMED;
>>  			goto kill;
>> +		}
> 
> [Severity: Medium]
> Does this cover every RST that kills a timewait socket? The assignment is



This is intentional. As the commit message says, only the two common
ways to close a connection are handled.

The case here is an RST that arrives after the FIN:

client                    server
close()
  FIN  ------------------->
       <------------------- ACK
       <------------------- FIN   client enters TIME_WAIT
  ACK  ------------------->
       <------------------- RST

This is not common. The server has already sent its FIN, so it normally
has no reason to send an RST after that.

With a Linux server, it needs shutdown(SHUT_WR), then close() with
unread data, and close() has to run before the last ACK arrives.
Otherwise the socket is already in TCP_CLOSE and __tcp_close() does not
send an RST:

      /* If socket has been already reset (e.g. in tcp_reset()) - kill it. */
      if (sk->sk_state == TCP_CLOSE)
          goto adjudge_to_death;




> made only on the FIN_WAIT2 jump to kill:. The kill: label itself is inside
> the real TIME_WAIT branch of tcp_timewait_state_process():
> 
> 	if (!paws_reject &&
> 	    (TCP_SKB_CB(skb)->seq == rcv_nxt &&
> 	     (TCP_SKB_CB(skb)->seq == TCP_SKB_CB(skb)->end_seq || th->rst))) {
> 		...
> 		if (th->rst) {
> 			...
> 			if (!READ_ONCE(twsk_net(tw)->ipv4.sysctl_tcp_rfc1337)) {
> kill:
> 				inet_twsk_deschedule_put(tw);
> 				return TCP_TW_SUCCESS;
> 			}
> 
> Consider an in-window RST that reaches a socket already in the TIME_WAIT
> substate, with no PAWS reject, no PSP drop and the default
> sysctl_tcp_rfc1337 == 0. Control falls straight into kill: and
> *drop_reason is never set.
> 
> tcp_v4_rcv() then gets to discard_it and does:
> 
> 	SKB_DR_OR(drop_reason, NOT_SPECIFIED);
> 	sk_skb_reason_drop(sk, skb, drop_reason);
> 
> so this RST is still reported through kfree_skb with reason
> NOT_SPECIFIED. tcp_v6_rcv() does the same.
> 
> The header comment of the function treats this as a normal close:
> 
>  * * When TIME-WAIT socket receives RST, it means that another end
>  *   finally closed and we are allowed to kill TIME-WAIT too.
> 
> Could the assignment go right after the kill: label instead, so that one
> line covers both the FIN_WAIT2 and the TIME_WAIT RST paths?
> 
>>  
>>  		if (th->syn && !before(TCP_SKB_CB(skb)->seq, rcv_nxt))
>>  			return TCP_TW_RST;
> 
> [ ... ]
> 

