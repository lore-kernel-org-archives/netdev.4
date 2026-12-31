Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748681;
	b=IGXcFhH0INKADWYzOK1Lc2KkJ607FdR36Ge8Nhauo9NMZyaF5h6jdfHA+C19E89gDWDE
	 poMafj6ZGD2aj2+vQgWKrCpw6RfE4GOHh2aiNKumZd9fNyNJoQDzMY2cZvEQ8RGve8mjG
	 1x4QilD6b1W45VPwqx3omxbqv/6MQBJqQlTO24prZghsA8D+/u0aZbqi6X0F/f7URjair
	 30lRBHzYxU340uF9erAbTI7ErndxcwFA433LRzcN/cDruoA86nr6YOa4DbAGfvQtOC21y
	 UjIQE0Hb8DDp+rd0v6Fg8r0+5wPMnPS5nHZsEVBN6Y97nmgauaMST/UWdr+fvDUe9YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=RaPQq2PUQ1OjjzYISUqmeSK9SOCoBTvO6v4xP7A2f0c=;
	b=HfuGvrLLZwGV7cdplyg5CsSQYH7hmXnsPK9lq+GomKwQvZA2PESrE3SJpjZBdt+euKm1
	 XwY8vxVBXeBmdJk71Z+628i4FeVeLCOgHtF1KV6/7nAcy41lpgtezcfnrxyqBiRqYX0hX
	 +BwGQ+9Zc8DMZWTpTPyeUyafQxDynPvi0GCE7cG/pKoaajuaLyzLdS5VA2mP0sRbASSZa
	 GLc4KknvWGOMhya5EuFQNXBT/q4ZQhi/7c6l+oJYiu9q7YCc7FzXAr+kluotOBimbmPgT
	 X4i95TpF0vfgGpm19dK4G1GAMa9LINWQ+xsXyIQSswtgw8zxixXvVIyfKCB1nkGlNyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NqdhPnP8;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1299606A686
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1299606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NqdhPnP8
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5608e3fc383so84014591cf.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:24:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798748680; x=1799353480; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaPQq2PUQ1OjjzYISUqmeSK9SOCoBTvO6v4xP7A2f0c=;
        b=NqdhPnP800DhKMIczx/ejda23yOnNeJbSxpNxghiznhomaT0b0oA1jq9TQq0o9NnNH
         hoAcVseRbluSrWjzCy70oDTAq2t5+o6hEd9H+mYwLn7NNQyDbDdNAGHFg7QiF9AjM+0y
         8oddlEUhAr+7B+ySOD0F56E/gS7SthSUAuo/OOMq3pSN89Q7rRt8ivrD3728J8szzkLl
         ROTL1RTu917c9pnfpnWuvPMmZ6CcGOGKQqhOR/GAiAi3C3hQH7f2KdTNk0/XZOkXSSfc
         C3jkmEjZzUI7+9Y4mDTiynMUP9VXyOJwUJsQ2G4D27IRlmMtvSUQMz6ci+bZQ88FRUuC
         b61w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748680; x=1799353480;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaPQq2PUQ1OjjzYISUqmeSK9SOCoBTvO6v4xP7A2f0c=;
        b=0NT7cBo4w11rk2kxCWJGfu/yByj3/ixvImdLTP9JHSJ5Y/GyMp4RLxBLeLpRYB8xFz
         2VgAcyTENOEPYqR0DwB08wQ+8AELNrYUz3ydoZYZy54hn1Po/snPm80VnRfB9QNPxsTm
         CZhw2Vys+N+lQ8QOyL+Omex4Amr9yypEm+KoA2KPaK0Q1w02kpM00hEfr7yHWuTig+fz
         6K3mC5wbU06y65xQz3/3cA8x6aJJetcGpRlxy+vMvf+YUZjKUvZoZmQdnHa1FpA7xXPm
         /T8ahVg4Qnef/JaJ0LO81dKj/dD3BE2wHlSDmcRxACqWFCuoR9kY3CLD1tEIUl7DN621
         odmQ==
X-Forwarded-Encrypted: i=1; AL+hErGRdcInGS1aAt9NTFBUwdxfADTJ0yfvuYy7BtDEOS7kLiuHI9WR881spEVzArSUMQoTOKEPUck=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8K45SN6I3SWZPD7NUYPrcN64l+lFkYYFurB2t23MDrXYLLYhs
	YmNpRHTtwP3BIOwD6ojPsFuSIjL+RnQCwbcwIjMD8s6o/4XXDHfl5WhglJT9r+bRZno47fzGj76
	ncP0X2ALeYQ==
X-Received: from qvnq9.prod.google.com ([2002:a0c:fa09:0:b0:926:4c54:fc00])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:507:b0:560:7599:80c7
 with SMTP id d75a77b69052e-5608f48ba0bmr556721411cf.44.1798748679568; Thu, 31
 Dec 2026 12:24:39 -0800 (PST)
Date: Thu, 31 Dec 2026 15:24:38 -0500
In-Reply-To: <20261230121347.672-1-yimingqian591@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230121347.672-1-yimingqian591@gmail.com>
Message-ID: <willemb.3a89da322caf6@google.com>
Subject: Re: [PATCH] net: core: add shared-frag marker GRO regression test
From: Willem de Bruijn <willemb@google.com>
To: Yiming Qian <yimingqian591@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Yiming Qian wrote:

For future: add target-tree: [PATCH net-next]

> skb_gro_receive() must preserve SKBFL_SHARED_FRAG when it moves shared
> frags into an aggregate or chains the incoming skb into frag_list.  The
> frag_list path otherwise leaves the aggregate with the marker clear,
> even though its child retains shared page-cache or user-backed frags.

The commit message describes both moving shared frags and chaining into
frag_list, yet the test only covers the frag_list fallback with lp == p.

In skb_gro_receive() the trickier case from commit 48f6a5356a33 ("net:
skbuff: propagate shared-frag marker through frag-transfer helpers") is
moving frags into an existing frag_list tail (lp != p), where both p and
lp must receive SKBFL_SHARED_FRAG, alongside the sibling
skb_gro_receive_list() helper.

Consider extending this test (or adding cases) to cover the frag-move path
(including lp != p) and skb_gro_receive_list().
 
> The production propagation is already present.  Add a KUnit regression
> test which exercises the frag_list path and checks that both the
> aggregate and the chained skb retain the shared-frag state.
> 
> Signed-off-by: Yiming Qian <yimingqian591@gmail.com>
> ---
>  net/core/gro.c      |  2 ++
>  net/core/net_test.c | 53 +++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 55 insertions(+)
> 
> diff --git a/net/core/gro.c b/net/core/gro.c
> index c093fe388df..7ff101a82af 100644
> --- a/net/core/gro.c
> +++ b/net/core/gro.c
> @@ -5,6 +5,7 @@
>  #include <net/busy_poll.h>
>  #include <trace/events/net.h>
>  #include <linux/skbuff_ref.h>
> +#include <kunit/visibility.h>
>  
>  #define MAX_GRO_SKBS 8
>  
> @@ -230,6 +231,7 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
>  	NAPI_GRO_CB(skb)->same_flow = 1;
>  	return 0;
>  }
> +EXPORT_SYMBOL_IF_KUNIT(skb_gro_receive);
>  
>  int skb_gro_receive_list(struct sk_buff *p, struct sk_buff *skb)
>  {
> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 80b41a2b6d7..905da0594d9 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c
> @@ -5,6 +5,8 @@
>  /* GSO */
>  
>  #include <linux/skbuff.h>
> +#include <linux/netdevice.h>
> +#include <net/gro.h>
>  #include <net/gso.h>
>  
>  static const char hdr[] = "abcdefgh";
> @@ -25,6 +27,56 @@ static void __init_skb(struct sk_buff *skb)
>  	skb_shinfo(skb)->gso_size = GSO_TEST_SIZE;
>  }
>  
> +static void gro_shared_frag_frag_list_test(struct kunit *test)

This inserts a GRO test in the GSO test section.

Better to add a new GRO section.


> +{
> +	struct net_device *dev;
> +	struct sk_buff *p, *skb;
> +	struct page *page;
> +	int err;
> +
> +	dev = alloc_netdev_dummy(0);
> +	KUNIT_ASSERT_NOT_NULL(test, dev);
> +
> +	p = alloc_skb(64, GFP_KERNEL);
> +	skb = alloc_skb(64, GFP_KERNEL);
> +	page = alloc_page(GFP_KERNEL);
> +	if (!p || !skb || !page) {
> +		if (page)
> +			__free_page(page);
> +		kfree_skb(p);
> +		kfree_skb(skb);
> +		free_netdev(dev);
> +		KUNIT_FAIL(test, "failed to allocate skbs");
> +		return;
> +	}
> +
> +	p->dev = dev;
> +	skb->dev = dev;
> +	skb_put(skb, 1);
> +	skb_fill_page_desc(skb, 0, page, 0, 8);
> +	skb->data_len = 8;
> +	skb->len += 8;
> +	skb->truesize += 8;

Use skb_add_rx_frag

> +	skb_shinfo(p)->gso_size = 1;
> +	skb_shinfo(skb)->flags |= SKBFL_SHARED_FRAG;
> +	NAPI_GRO_CB(p)->last = p;
> +	NAPI_GRO_CB(p)->count = 1;
> +	NAPI_GRO_CB(skb)->count = 1;
> +
> +	err = skb_gro_receive(p, skb);
> +	KUNIT_EXPECT_EQ(test, err, 0);
> +	if (!err) {
> +		KUNIT_EXPECT_TRUE(test, skb_has_shared_frag(p));
> +		KUNIT_EXPECT_TRUE(test, skb_has_shared_frag(skb));
> +		consume_skb(p);
> +	} else {
> +		kfree_skb(p);
> +		kfree_skb(skb);
> +	}
> +
> +	free_netdev(dev);
> +}
> +
>  enum gso_test_nr {
>  	GSO_TEST_LINEAR,
>  	GSO_TEST_NO_GSO,
> @@ -1929,6 +1981,7 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
>  }
>  
>  static struct kunit_case net_test_cases[] = {
> +	KUNIT_CASE(gro_shared_frag_frag_list_test),
>  	KUNIT_CASE(alloc_skb_with_frags_test_tail),
>  	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
>  	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
> -- 
> 2.34.1
> 

pw-bot: cr
