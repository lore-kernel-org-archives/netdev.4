Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271773;
	b=acHlS2uVesbN4qYAy1Mn+bsc4O8HGpRcn23bZKqYSKVgbId3pA3/Fs7yKDVh1Yi2U5UK
	 zf2q8ECMKwaaTRF8nvXRresoJlQ9et21674/Hcw4strq1RWiY+8ubNo+O4pduU2pB4EW7
	 sthXq1pAaJmWVWp7BucbkwEingzPqqzRXCE/0/wpmVVK8R/MwmEuYDMirVGuAFX65RfDD
	 zSGO/kIgdJRs5PreO0egGkkRpYAveSBw+Ws4WCbCeC4bvsh+Mv1+ru41MFflig4ylziZZ
	 vvW0oS513GGbub5T9jFvew3W70TOs6qZ62FvGF68uACQ3a1GjNcRfzYudH+E6SrkCRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271773;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=doQCCtYLTOymync3fla0jB7JfEXKc8mIEPyE9a+D/Cs=;
	b=DfNl7wJyv0CNKyRxcTRwhZH4zSJHBlEBEeS1i10+/UxcAtMWPNw6Z8eDZm+SJZTrK0Y6
	 XQvsb5ZqZisFqe6g7IvE002dBcR/ztBXWorU5D4LhYvlsj7mMEGcT+0Ef0YuFdJuG96c6
	 PUb+ACDWeWm58tum4W6vy9ZrSNMhGLHYly/jHQuV95bhjCZrNOyF5g5PCP4Ccbpx9eZhy
	 XAwJwVNKw3LWlvwuvOHCzKyRDcu0QTrnD4LxpwJmEadsew+NVBS06EtEWSngDSQABVfF6
	 trwfppusNlINiOdHLo3Kkw2SYDhOm2uHJOw3p2bjdcyg6iWrOhEdO5efdQULIaKlNbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8RKjYuz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6558B606A32C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8RKjYuz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1761F00936;
	Mon, 14 Dec 2026 18:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271773;
	bh=doQCCtYLTOymync3fla0jB7JfEXKc8mIEPyE9a+D/Cs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H8RKjYuzYqvjchNtuzjdk1VuQzHaXczDLGLJF2vDvTLNySOLEGyfpKKvpZexpTBlF
	 X6t7H2mQyo/WAFDkeaYTFtbxXqL55KhTvEGoL9HZcdeyYG0okm0KjYXA7b6K2NWKSf
	 QPDDbN5C3vX4CxybKGKv7fLKVH9+sKgScBj27VID85xLhN5+/afYGrYebKHm5/eLOH
	 ub3W1j6CMaOvDpINR5S82GT4pzqv5XIO+Vb6rnqBAmzkQJj4hmZxLlYC5H+sAuUJ+d
	 aAoHODQbpidfATeEEN2pw0CjhnzXqYM3xxWiINcterzPaTOFZAUKra4U0QwCaWJcRT
	 NEf515e9SRVNg==
Subject: Re: [PATCH net-next v2 03/10] net: microchip: vcap: index rule ids
 with an xarray
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 18:09:31 +0000
Message-ID: <179727177191.3136.526922355681252103@kernel.org>
In-Reply-To: <20261210-sparx5-l3-fib-tracking-v2-3-a267d9b3606a@microchip.com>
References: <20261210-sparx5-l3-fib-tracking-v2-3-a267d9b3606a@microchip.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The kunit test vcap_api_rule_id_test
  (drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c) is meant to…

--

net: microchip: vcap: index rule ids with an xarray

This commit replaces the list-walking rule id allocation and lookup in
the VCAP API with an xarray in struct vcap_control. vcap_alloc_rule()
reserves the id as a tagged pointer, vcap_insert_rule() stores the
installed copy in the slot, and vcap_free_rule() releases the slot with
xa_cmpxchg(). A kunit test of the id lifecycle is added.

> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
> index 675289001a001..4e833577ddee7 100644
> --- a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c

[ ... ]

> @@ -1690,6 +1691,64 @@ static void vcap_api_rule_insert_reverse_order_test(struct kunit *test)
>  	vcap_del_rule(&test_vctrl, &test_netdev, 200);
>  }
>  
> +static void vcap_api_rule_id_test(struct kunit *test)
> +{

[ ... ]

> +	rule = vcap_alloc_rule(&test_vctrl, &test_netdev, 10000, VCAP_USER_QOS,
> +			       10, 100);
> +	KUNIT_ASSERT_FALSE(test, IS_ERR(rule));
> +	vcap_free_rule(rule);
> +	KUNIT_EXPECT_NULL(test, vcap_rule_load(&test_vctrl, 100));

[Severity: Low]
Can this expectation ever fail? vcap_rule_load() returns NULL for an
empty slot. It also returns NULL for a slot that still holds the tagged
reservation:

drivers/net/ethernet/microchip/vcap/vcap_api.c:vcap_rule_load() {
	void *entry = xa_load(&vctrl->rules, id);

	if (xa_pointer_tag(entry) == VCAP_RULE_RESERVED)
		return NULL;
	return entry;
}

So this check seems to pass whether or not the xa_cmpxchg() in
vcap_free_rule() released id 100.

> +
> +	test_vcap_xn_rule_creator(test, 10000, VCAP_USER_QOS, 10, 100, 12,
> +				  3060);

This call is the next point where an unreleased id would show up. In
that case vcap_alloc_rule() returns ERR_PTR(-EEXIST), but
test_vcap_xn_rule_creator() only checks:

	KUNIT_EXPECT_PTR_NE(test, NULL, rule);

An ERR_PTR passes that check. The pointer is then passed to
vcap_set_rule_set_keyset() and the other helpers, and they dereference
it.

Wouldn't a regression in the release path then oops the kunit run
instead of showing up as a test failure?

Would checking the raw slot make this check effective? For example:

	KUNIT_EXPECT_NULL(test, xa_load(&test_vctrl.rules, 100));

A check for the reserved tag right after vcap_alloc_rule() could also
cover the reservation step.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a%40microchip.com
