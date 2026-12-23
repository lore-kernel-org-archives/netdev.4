Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009682;
	b=PfknleHRSo0LcZvZDtuJ44chHWrxkpijGZzs0BAfrpYBJjaLkCLwpXiulKWxwDBihsn1
	 1Tbfw6BPuVhKvTaXsmR5EUIt28xCDzbvrPs48R6h7EJnkAcMD0p6cJxFqT5AOhfEswwe1
	 FxDTkAzHqZUIH5E8BmLu+G/PcjZtvhsUYDMr9qDFOg2GBrExOuQLu49yT0BNxGtWEpnsB
	 DiqqwJVaG9A4d6Rkmj+Qv6jr7jFfnVigCN4dyBOsFd2BPMpR5prUIVbhYmLBdObhlTHq2
	 1yEk7ZcKcmleiQNL8yK0iO8YHgn0mhkoK/s2k5KvRZdDjuPccxtoGeKVt7McrOruDMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009682;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A+f940Udovr3frsG8Cod8+IXNjoOwoiQvTqL6MsmdsM=;
	b=JtbhRINQx6nk71Pz0JrrT5IvBUd6EmlemumeTckBbFmZ64T71/wPtT3UCFRD1GpBCzde
	 e9NF9vPq/7LZ/LWjF0RfdLZAiBTQSjS3B6kdK6LO9Cn9i59TQlFsKtmHOEiMnGQtRt0I6
	 79zUgO1/qxkwxrSRL7Ae0iSktg4v+h+Ks323oWKwo9iHzdQbTjhz8GZHnv8Qje6QdaCEE
	 NscP+mB473/YIt+VHQBSRKMhpsBamMFAYIQVQ2Td9SjU7e2vdH7iuB8hgZm7AV/Rvm5bF
	 eUZzaZnGuVSKqIyxhmacEqYOCAZgMpG5svGmRRKGC6h9ue8yVKtod7/JzddUieyC9GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=baZuAnro;
	arc=none smtp.remote-ip=91.218.175.72
Received: from mta0.migadu.com (out-72.mta0.migadu.com [91.218.175.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF09606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=baZuAnro
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=naPsR3VRo1WiYL64i90v8NvAiHak8HQoSU0sGQ5XZhs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798009679; v=1; x=1798614479;
 b=baZuAnroc9VhnRQa2dhpLpqQEPmNXXt2In9/vJhaKxX7dM9jgMLXelEXLsExwFrJIKjtagny
 ow0SoPvKAk+BsM4hSHSp3cjtC0pjDn8CtoQeqrZku0BeunVwHYBFGatmsVlrnkbJyIxIucVBeVd
 VYaApb0tmLMxiHDmFzBirCiI=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 55a87a65bdf14982;
	Wed, 23 Dec 2026 07:07:59 +0000
X-Mizu-Trace-ID: 55a87a65bdf14982
X-Migadu-Flow: FLOW_OUT
Message-ID: <42a6a1ca-5188-4042-8a76-158156980d30@linux.dev>
Date: Wed, 23 Dec 2026 16:07:50 +0900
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
Subject: Re: [PATCH net v2 2/2] net: add KUnit tests for IPv6 checksum header
 limit
To: shaos <shawnq1@163.com>, netdev@vger.kernel.org
Cc: Xuanqiang Luo <luoxuanqiang@kylinos.cn>, Wei Liu <wei.liu@kernel.org>,
 Paul Durrant <paul@xen.org>, xen-devel@lists.xenproject.org,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
References: <20261222111553.216693-1-shawnq1@163.com>
 <20261222111608.216721-1-shawnq1@163.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261222111608.216721-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/22 at 20:16 shaos wrote:
> From: Shawn Shao <shawnq1@163.com>
> 
> Add KUnit coverage for skb_checksum_setup() with IPv6 extension-header
> chains. Cover the configured limit, a chain one header over the limit,
> and a long nonlinear skb with 8,184 Destination Options headers.
> 
> The longest IPv6 packet is 65,520 bytes before its Ethernet header and
> 65,534 bytes as an Ethernet frame, within Xen's 65,535-byte TX limit.
> 
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Tested: UML net_core KUnit passed all 22 cases, including both new tests.
> 
>  net/core/net_test.c |  119 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 119 insertions(+)
> 
> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 47f5dc0fa5cf6..ee9bfc25ce78d 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c
> @@ -4,9 +4,124 @@
>  
>  /* GSO */
>  
> +#include <linux/ipv6.h>
>  #include <linux/skbuff.h>
> +#include <linux/udp.h>
> +#include <linux/vmalloc.h>

Not needed, kvzalloc()/kvfree() come from <linux/slab.h> (via skbuff.h).

> +#include <net/ipv6.h>
>  #include <net/gso.h>
>  
> +#if IS_ENABLED(CONFIG_IPV6)

Is this #if needed? skb_checksum_setup_ipv6() and IP6_MAX_EXT_HDRS_CNT
are built unconditionally even with CONFIG_IPV6=n.

> +#define NET_TEST_IPV6_EXT_HDR_LEN 8
> +

[...]

> +static void skb_checksum_setup_ipv6_long_nonlinear_test(struct kunit *test)
> +{
> +	const unsigned int nr_ext = 8184;
> +	unsigned int len;
> +	struct sk_buff *skb;
> +
> +	len = sizeof(struct ipv6hdr) + nr_ext * NET_TEST_IPV6_EXT_HDR_LEN +
> +	      sizeof(struct udphdr);
> +	skb = net_test_ipv6_checksum_skb(nr_ext, 128);
> +	KUNIT_ASSERT_NOT_NULL(test, skb);
> +	KUNIT_EXPECT_EQ(test, skb->len, len);
> +	KUNIT_EXPECT_TRUE(test, skb_is_nonlinear(skb));
> +	KUNIT_EXPECT_EQ(test, skb_checksum_setup(skb, false), -EPROTO);
> +	kfree_skb(skb);

Consider also checking skb_headlen(skb) after skb_checksum_setup()
(e.g. <= sizeof(struct ipv6hdr) + (IP6_MAX_EXT_HDRS_CNT + 1) *
NET_TEST_IPV6_EXT_HDR_LEN) to verify the walk stopped early without
linearizing the 64KB chain.

Also please wrap the three >80-column lines flagged by checkpatch.

Thanks!
