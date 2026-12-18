Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592511;
	b=WZoo/YMOvDTYs1uGRDO0aUcWgBpOJlhS++g7mZDsoOFulMOridZtrrfE1nBKZN0jfoFn
	 G3mN6ZavPOn4IDouqiGINHOZglVCoiYUnwQwNZv8ggmkaZNfQyZ4ocsC37lBpvPobDDVS
	 sCz5NJqNun7UWIJoNrUqdklscdv/WoBbGbSoAUQ9KFrfLXuVZkgKNhsnQL2M+AJxz4hfp
	 M2Z6a9/3yeUu15aGY6FfbMdCtZoWa3rgrsX2GYR8TjixWZkOYvROkp4qRyrwtsia9Jx+s
	 c3wTvFY5ebX+rjsJls+N0X3yfjjLrc78BP4Qrxr57BrIEopM7IBsM+A3vouJQVRMmyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592511;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+/tEl7nONsu/c3T1PuFXHB6mSf+jOLwz5Epv80fQPLg=;
	b=PZhlz0E4Ak1LUZL5l7xIiSHxUqEkhf+3WjFcfGF2r/DdTwokJJHpV18DJzWbItSUdBlh
	 +tTvobO6Fo0z70wY+rlX5Oc1OvYjLLuu9eEaatvX86vSVcUcna423g+3C0X3nMKkaEDDF
	 EEYfriKfUy+nLhIMmVZAxrvTduYLLZ6lFRQVQsaGeQTyxUHdK280m2tM3JpSJTQw/Xuyt
	 AWt6E497RNo3DtXhWyJKqPDQvRVP5WmVWQf9jYYbPg72h7frs2mn31E5Pv3Rrm3QqVmHX
	 pwNOGmyYd/K4E+9F3tO4iHvhnK7m/zKZ5TDfvDWTpQdzhEb92+qd9zgCsBOh+lHUDFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="FxEy/88l";
	arc=none smtp.remote-ip=95.215.58.240
Received: from mta1.migadu.com (out-240.mta1.migadu.com [95.215.58.240])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFE8606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEFE8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FxEy/88l
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yfmtTJ59DhEiAd2J6/7q6VWx1MesN+CDhHYg8PzFnJA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797592508; v=1; x=1798197308;
 b=FxEy/88lcVcqHNQJKWMOU13GMxGlh5s4ARsTwIe5AD9rq+uCjVz1MNvXrClq4K3deYyPlOZU
 D7xTEAkBDGnSWtRF+/LRQ8rzSSPxPefQOS9HEx3MHzMkdprFojw2nv5XfYrtCZxASw0TpO2huzM
 3FGAI1nfRP/61yjCt5Ae6j3w=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ca1c6df9cc4c95fe;
	Fri, 18 Dec 2026 11:15:07 +0000
X-Mizu-Trace-ID: ca1c6df9cc4c95fe
X-Migadu-Flow: FLOW_OUT
Message-ID: <27d13cdd-191d-4832-95fb-1e02b14d5f53@linux.dev>
Date: Fri, 18 Dec 2026 20:14:57 +0900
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
Subject: Re: [PATCH net] net: bound IPv6 extension-header parsing in checksum
 setup
To: Shawn Shao <shawnq1@163.com>, netdev@vger.kernel.org
Cc: wei.liu@kernel.org, paul@xen.org, xen-devel@lists.xenproject.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org
References: <20261218074242.141103-1-shawnq1@163.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261218074242.141103-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/18 at 16:42 Shawn Shao wrote:
> Code review found that Xen netback calls skb_checksum_setup() for a guest
> TX request marked XEN_NETTXF_csum_blank before passing it to
> netif_receive_skb(). The IPv6 helper walks the complete extension-header
> chain, unlike the receive-side IPv6 parser, which stops after
> IP6_MAX_EXT_HDRS_CNT headers.
> This lets a guest force unnecessary parsing work in netback for each packet.
> 
> A guest can submit a 65,514-byte Ethernet frame containing 8,184 eight-byte
> Destination Options headers. A KUnit test confirmed that the unmodified
> helper reaches the UDP header after scanning the whole chain.

14 + 40 + 8184 * 8 + 8 = 65534 bytes, not 65514.
On nonlinear skbs from xen-netback (XEN_NETBACK_TX_COPY_LEN = 128), this
also triggers thousands of __pskb_pull_tail() calls.

> Bound the walk to IP6_MAX_EXT_HDRS_CNT and return -EPROTO before processing
> an over-limit header. The 12-header control and long-chain KUnit tests pass
> with the fix. The KUnit test calls the helper directly; no live Xen
> guest/backend test or separate networking selftest was run.
> 
> KUnit reproducer, kernel config, and baseline/fixed logs:
> https://gist.github.com/shaos26/1515a6843dc587c0e96d9ce00574e3c5

Since you already have a KUnit test, please consider adding it to
net/core/net_test.c as a second patch in the series.

> Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> 
> ---
> 
>  net/core/skbuff.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..f01c4b31daaea 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -75,6 +75,7 @@
>  #include <net/gso.h>
>  #include <net/hotdata.h>
>  #include <net/ip6_checksum.h>
> +#include <net/ipv6.h>
>  #include <net/xfrm.h>
>  #include <net/mpls.h>
>  #include <net/mptcp.h>
> @@ -6085,6 +6086,7 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
>  	u8 nexthdr;
>  	unsigned int off;
>  	unsigned int len;
> +	int exthdr_cnt = 0;
>  	bool fragment;
>  	bool done;
>  	__sum16 *csum;
> @@ -6102,6 +6104,12 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
>  
>  	len = sizeof(struct ipv6hdr) + ntohs(ipv6_hdr(skb)->payload_len);
>  	while (off <= len && !done) {
> +		if (nexthdr != NEXTHDR_NONE && ipv6_ext_hdr(nexthdr) &&
> +		    unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT)) {
> +			err = -EPROTO;
> +			goto out;
> +		}
> +
>  		switch (nexthdr) {

ipv6_ext_hdr() is out-of-line, so this adds a function call on the fast path
for every normal IPv6 packet, even though the switch right below already
matches those exact five headers (and NEXTHDR_NONE is rejected later anyway).

Check the limit after the switch instead, like ip6_protocol_deliver_rcu()
does, reusing the existing !done -> -EPROTO path:

    while (off <= len) {
        switch (nexthdr) {
        ...
        default:
            done = true;
            break;
        }
        if (done || unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
            break;
    }

Thanks.
