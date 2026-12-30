Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658518;
	b=uAAX/zAqAJGIc3ajbJcOt19g0gU3id73iAYwwArZFnPy6p0xczoAdrkL8Nh2ZssVEog7
	 TePVLSC5ryG+51l6czdL5ydrg221sRBUWRgxbE2SZMHW5mH9Pe+/MLEf5qCoRXCkwYzTt
	 gy9AYxnsclG5oNrpmwKQFqXvl3CmqYb9ATNLu9s/wO6IfzoR+D/oNlUusUQSXqDiyvjvU
	 riuPWdVRYX/IggDnv79Wt5GXxqLB4xzU04RfknEphO4JTccBeMxXIWcXSdVNM+H030USm
	 NDcKCNuk6Ds3boY2cIb8hcsl9HQbEibc3UrQtgsgBM8h1W4lzAPGIy4258o4UznqZvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=SO+qSqmla8nVNbDZdmrCyxVMRQOUq03XRHgImoxOIPU=;
	b=j96cqbwTzLgPcV21YFiI7KF3C2Mp+Ppy3OX83zgtesLEERl88vqdEVK5u4t45KfRV5l2
	 y/hC2W8pRflXlRcIOzQeNq1zhAt0kfHFeQcjmg3rVUwsFPD7smYNCZ8302kVaqzhXTBAn
	 6huV4dD+N2qsGwPyciu4lktMyZqV56NH4fwFl0fxGd7cZEP+RemJNteOcAa+BbSF1hgLF
	 EDEZWLU+7RWSK1y5D3Pt7tz1PLfGVQFOCQmjaHC521KJSKkQx5WwMX9QiQQUl1wahwZ5y
	 fSCLX0l0SbQ4Log9qxC+5rHi8urQRHyakmoueIHRkl6MCLYE1oGatippHmC1pMqJrHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TvP2Y1Yw;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8301A606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 19:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8301A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TvP2Y1Yw
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9528b562a8eso1028957085a.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 11:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798658517; x=1799263317; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SO+qSqmla8nVNbDZdmrCyxVMRQOUq03XRHgImoxOIPU=;
        b=TvP2Y1YwQqVFVnMRxHWbmZpJ+JOMI+hJpu7z3oIFpMZ87CyTYPnrOWzFWFxKM1GiL9
         6dZ/Aadbty3e+4WrkbN5kk3irzYGhZymXRknhjJrOFzt0b4dfK/FcxINS49KcMQ2zn9u
         vY8/omcsJeqlvxlOy2fghE19qal/zaqPGXFTVsSbHoInE8ddbLM+pjzUOn3l4CXBP8vy
         bAt441TupaRitmXCGNtCES9zaZnuGdEcyxGW5K/ivIU/keuFJsWbboPd6axRDOqdm60l
         nqcJ1HAYApGvVBoNoxGKQR8hf8QwJIAD93ZWvlW0C4at2vktEL0lsuWz2pEvfsD72E2e
         k8Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658517; x=1799263317;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SO+qSqmla8nVNbDZdmrCyxVMRQOUq03XRHgImoxOIPU=;
        b=r4W1rYkHTn8QUujLZpfmQ0SW1mTTI0/LVUklQ1l2hwxaiR+/vlgAYQJEEaqomKV5vc
         G786OmDRVuFgVATYMiaI5t3ba4WAqtizxmesyhG/P1N+U4iHzYeSO3+Dixs1GKg3ztAj
         p0R2I/267Pjs/dKqLoQBUeDf42Ihm4IBL318EO/dtQFKYvMaJC5QKxvMlxhNuMT2Y7Ur
         rIsGhR10dbcJpJ9emBH4S09PLTrgiBJeuRkQdJBLUauxQU66YZpyAI6yIp7rTEUxC8xt
         q71XTMA4rMkYWXWcVV/IeO0mT6iNmSaHhe6tebB/6b5j4dkwupJDoDZ56uE3Sjs+DLX4
         Wr0Q==
X-Forwarded-Encrypted: i=1; AL+hErE7R6R5DD69KmCWMxDCnGeVXaWGj0j8otOdL/+/bKM1/ZzEc0tLu6BYi9tLNu9Skz5vglpeO2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPGSduZ275WLLpJ3Nm68cC9xezHZ3GbcIVagCACJCxmA3/VwBl
	arMbzdTez5YEGAAHY4+y3aNlpqj79JeLesmYE/lcQdAUSrxnmCPK17rp6WDhlukIGSRQwjL8Bnm
	EXyTudN3TyQ==
X-Received: from qkbj25.prod.google.com ([2002:a05:620a:5239:b0:949:75e8:9e97])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2946:b0:951:66e2:4ab5
 with SMTP id af79cd13be357-9562983ebf7mr5109702385a.3.1798658517212; Wed, 30
 Dec 2026 11:21:57 -0800 (PST)
Date: Wed, 30 Dec 2026 14:21:56 -0500
In-Reply-To: <20261225103923.2552814-1-shawnq1@163.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261225103923.2552814-1-shawnq1@163.com>
Message-ID: <willemb.21610c70be538@google.com>
Subject: Re: [PATCH net v4 2/2] net: test IPv6 checksum extension-header limit
From: Willem de Bruijn <willemb@google.com>
To: Shawn Shao <shawnq1@163.com>, netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com, xuanqiang.luo@linux.dev, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, xen-devel@lists.xenproject.org, daniel@iogearbox.net, 
	idosch@nvidia.com, justin.iurman@gmail.com, almasrymina@google.com
Content-Type: text/plain; charset="utf-8"

Shawn Shao wrote:
> Add KUnit coverage for skb_checksum_setup_ipv6() at the configured
> 12-header limit, one header beyond it, and a long nonlinear IPv6 chain.
> Check that the long skb remains nonlinear and that skb_headlen() stays
> bounded after the helper rejects the chain.
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Changes in v4:
> - Include the Ethernet header in the generated frame and check the exact
>   65,534-byte frame size.
> - Remove the CONFIG_IPV6 guards and assert that skb_headlen() stays bounded.
> 
> Tested: UML net_core KUnit passed all 33 tests.
> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 80b41a2b6d7f8..47669cca7f1ac 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c
> @@ -4,8 +4,136 @@
>  
>  /* GSO */
>  
> +#include <linux/highmem.h>
> +#include <linux/if_ether.h>
> +#include <linux/ipv6.h>
>  #include <linux/skbuff.h>
> +#include <linux/slab.h>
> +#include <linux/udp.h>
>  #include <net/gso.h>
> +#include <net/ipv6.h>
> +
> +#define NET_TEST_IPV6_EXT_HDR_LEN 8
> +
> +static struct sk_buff *net_test_ipv6_checksum_skb(unsigned int nr_ext,
> +						  unsigned int linear_len)
> +{
> +	struct ipv6_opt_hdr *exthdr;
> +	struct ipv6hdr *ip6h;
> +	struct ethhdr *eth;
> +	struct sk_buff *skb;
> +	struct udphdr *uh;
> +	unsigned int net_len, frame_len, off, frag_nr = 0;
> +	u8 *packet;
> +
> +	net_len = sizeof(*ip6h) + nr_ext * NET_TEST_IPV6_EXT_HDR_LEN +
> +		  sizeof(*uh);
> +	frame_len = ETH_HLEN + net_len;
> +	if (linear_len > frame_len || linear_len < ETH_HLEN + sizeof(*ip6h))
> +		return NULL;
> +
> +	packet = kvzalloc(frame_len, GFP_KERNEL);
> +	if (!packet)
> +		return NULL;
> +
> +	eth = (struct ethhdr *)packet;
> +	eth->h_proto = htons(ETH_P_IPV6);
> +	ip6h = (struct ipv6hdr *)(packet + ETH_HLEN);
> +	ip6h->version = 6;
> +	ip6h->payload_len = htons(net_len - sizeof(*ip6h));
> +	ip6h->nexthdr = nr_ext ? NEXTHDR_DEST : IPPROTO_UDP;
> +	for (off = 0; off < nr_ext; off++) {
> +		exthdr = (struct ipv6_opt_hdr *)(packet + ETH_HLEN +
> +						 sizeof(*ip6h) +
> +						 off * NET_TEST_IPV6_EXT_HDR_LEN);
> +		exthdr->nexthdr = off + 1 == nr_ext ? IPPROTO_UDP : NEXTHDR_DEST;
> +	}
> +
> +	uh = (struct udphdr *)(packet + frame_len - sizeof(*uh));
> +	uh->len = htons(sizeof(*uh));
> +
> +	skb = alloc_skb(linear_len, GFP_KERNEL);
> +	if (!skb)
> +		goto out_free_packet;
> +
> +	skb_put_data(skb, packet, linear_len);
> +	for (off = linear_len; off < frame_len; ) {
> +		unsigned int frag_len = min_t(unsigned int, PAGE_SIZE,
> +					      frame_len - off);
> +		struct page *page = alloc_page(GFP_KERNEL);
> +		void *addr;
> +
> +		if (!page)
> +			goto out_free_skb;
> +		addr = kmap_local_page(page);
> +		memcpy(addr, packet + off, frag_len);
> +		kunmap_local(addr);

This is all more complex than needed

The frame can be allocated without optional fallback to vmalloc.

As a matter of fact, the frame does not need to be allocated at all,
as the skb linear and frags are allocated and can be filled in
directly.

The page allocation can just use alloc_page(GFP_KERNEL | __GFP_ZERO),
at which point page_address() is safe to use

> +		skb_add_rx_frag(skb, frag_nr++, page, 0, frag_len, PAGE_SIZE);
> +		off += frag_len;
> +	}
> +
> +	skb_pull(skb, ETH_HLEN);
> +	skb_reset_network_header(skb);
> +	skb->protocol = htons(ETH_P_IPV6);
> +	kvfree(packet);
> +	return skb;
> +
> +out_free_skb:
> +	kfree_skb(skb);
> +out_free_packet:
> +	kvfree(packet);
> +	return NULL;
> +}
> +
> +static void skb_checksum_setup_ipv6_ext_hdr_limit_test(struct kunit *test)
> +{
> +	struct sk_buff *skb;
> +	unsigned int len;
> +	int err;
> +
> +	len = sizeof(struct ipv6hdr) +
> +	      IP6_MAX_EXT_HDRS_CNT * NET_TEST_IPV6_EXT_HDR_LEN +
> +	      sizeof(struct udphdr);
> +	skb = net_test_ipv6_checksum_skb(IP6_MAX_EXT_HDRS_CNT,
> +					 ETH_HLEN + len);
> +	KUNIT_ASSERT_NOT_NULL(test, skb);
> +	err = skb_checksum_setup(skb, false);
> +	KUNIT_EXPECT_EQ(test, err, 0);
> +	KUNIT_EXPECT_EQ(test, skb_transport_offset(skb),
> +			len - sizeof(struct udphdr));
> +	kfree_skb(skb);
> +
> +	skb = net_test_ipv6_checksum_skb(IP6_MAX_EXT_HDRS_CNT + 1,
> +					 ETH_HLEN + len +
> +					 NET_TEST_IPV6_EXT_HDR_LEN);

Please split this into two tests: one at the boundary condition,
and one 1 beyond it.

> +	KUNIT_ASSERT_NOT_NULL(test, skb);
> +	err = skb_checksum_setup(skb, false);
> +	KUNIT_EXPECT_EQ(test, err, -EPROTO);
> +	kfree_skb(skb);
> +}
> +
> +static void skb_checksum_setup_ipv6_long_nonlinear_test(struct kunit *test)
> +{
> +	const unsigned int nr_ext = 8184;
> +	const unsigned int frame_len = ETH_HLEN + sizeof(struct ipv6hdr) +
> +			nr_ext * NET_TEST_IPV6_EXT_HDR_LEN + sizeof(struct udphdr);
> +	const unsigned int linear_len = ETH_HLEN + sizeof(struct ipv6hdr);
> +	struct sk_buff *skb;
> +	unsigned int linear_limit;
> +
> +	KUNIT_ASSERT_EQ(test, frame_len, 65534U);
> +	skb = net_test_ipv6_checksum_skb(nr_ext, linear_len);
> +	KUNIT_ASSERT_NOT_NULL(test, skb);
> +	KUNIT_EXPECT_EQ(test, skb->len, frame_len - ETH_HLEN);
> +	KUNIT_EXPECT_TRUE(test, skb_is_nonlinear(skb));
> +	KUNIT_EXPECT_EQ(test, skb_checksum_setup(skb, false), -EPROTO);
> +	linear_limit = sizeof(struct ipv6hdr) +
> +		       (IP6_MAX_EXT_HDRS_CNT + 1) *
> +		       NET_TEST_IPV6_EXT_HDR_LEN +
> +		       sizeof(struct ipv6_opt_hdr);
> +	KUNIT_EXPECT_LE(test, skb_headlen(skb), linear_limit);
> +	kfree_skb(skb);
> +}
>  
>  static const char hdr[] = "abcdefgh";
>  #define GSO_TEST_SIZE 1000
> @@ -1930,6 +2058,8 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
>  
>  static struct kunit_case net_test_cases[] = {
>  	KUNIT_CASE(alloc_skb_with_frags_test_tail),
> +	KUNIT_CASE(skb_checksum_setup_ipv6_ext_hdr_limit_test),
> +	KUNIT_CASE(skb_checksum_setup_ipv6_long_nonlinear_test),
>  	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
>  	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
>  			 ip_tunnel_flags_test_gen_params),
> 


