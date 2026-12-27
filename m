Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357516;
	b=BAcjE7/TrpoDJcEVdtWyjiP/80r5YXR8RThkk1MNkVvHXb4ycpYLVN03kNvByx0tEncu
	 JtkBWdaMkL6MQnoCehHlE2n5fGCYnwj4azf9mFDN08MTJdaVzYF5q7GfSzt6K7u0q8JIr
	 OTdtpIr2iclarDtCKdojx1zg7s6PxR5Yw0y92FDBC7NAUphfcQUrKkadS6e5iCvhKXttS
	 9eSz7+Ajf67j8pbvwYnrqr2qdHQo6/xd1OMyl7yrAsgCySq7MHgGQTiEr4z7Ks7XvwN6+
	 fNl02IW1C9349CXm7Zn0k9fACpWoXPh0SbrqbD+HaH2ulCWWyuiJDk0uZBE14FN3/5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357516;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=M7F4xnUEYB52T2yXhOEa9xHctvhC2/7bL/5B/QEuDac=;
	b=bqwcidoBQdB7XWKGh7ecq3gRmNhcHUy0FRJPGFhQBcvpVF4za5iCb7O6ablt8QurlAQA
	 +4oayYt1E+T62kv/gDsv8pAPkbRdcz1PeXHXIPXrS+22szFvyY0HjW2P4FSiWgc6JTUUK
	 mu4ykBsY2rWUkN/bOD4RuxCbQ0znf5X4HtPATxMfnWMr2/Yq1grAO4ggXL/63HnZLmiQi
	 LzGNHXvwE5bgS6RMNz8iLGvMQf+qCRUJMNoRcNx2G4BRtaWQhcI2KAL+MIbq9Fe4/46Ut
	 e90nq5FtmdP6Gu3/fmHZOw0AoLM6lSyFMSyJ+UB2FBGqiIASQx7lgSSjFCGgFM2N90Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqvgVrYO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA649606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqvgVrYO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1B351F000D9;
	Sun, 27 Dec 2026 07:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798357516;
	bh=M7F4xnUEYB52T2yXhOEa9xHctvhC2/7bL/5B/QEuDac=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bqvgVrYO4CKWIq9M6ANx/YN2woGCJBpKsByjEzFxL4WsTo0DgsktqJ38LgmIJnNNx
	 XPSms1+UR/OF7nlubFS1W1YyEn/s2V/4C5gI+QbdyGGepLn1gqsQroTCdCbRS4qoub
	 QKrjPtDlkposUlSPh0jtRnIKw6fBmORyqYO596e7C1ypXO/yxsz6fR7LVYHW5EqKSU
	 rbuoit1Hgr90G/zj1ZucEhgkVSnEabLgam5OXuBJPK66SIN31Wqm/QTBJ2iZ1CCoco
	 KVfbCyIah+jeOpwKlN/y1pI0uvBFdXP5On6YKCSD2B+2zXBb4hkKwofFvmZtZ1k/Dl
	 C12J+k/gDMnQQ==
Subject: Re: [PATCH net v2 2/2] openvswitch: test IPv6 extension-header limit
From: netdev-bot+sashiko@kernel.org
To: shawnq1@163.com
Cc: aconole@ovn.org, echaudro@ovn.org, netdev@vger.kernel.org,
 dev@openvswitch.org, pabeni@redhat.com, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, willemb@google.com,
 horms@kernel.org
Date: Sun, 27 Dec 2026 07:45:15 +0000
Message-ID: <179835751536.179043.5444598477447158801@kernel.org>
In-Reply-To: <20261223070252.727921-1-shawnq1@163.com>
References: <20261223070252.727921-1-shawnq1@163.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The at-limit half of ovs_ipv6_ext_hdr_limit_test()
  (net/openvswitch/flow_test.c:56-60) asserts only that…
- [Low] OPENVSWITCH_KUNIT_TEST (net/openvswitch/Kconfig:44-47) is a bool
  with `depends on KUNIT && OPENVSWITCH=y`, but KUNIT is a tristate.
- [Low] The Kconfig help for OPENVSWITCH_KUNIT_TEST
  (net/openvswitch/Kconfig:50) says the tests cover "flow-key updates",…
- [Low] The new KUnit entry and suite do not follow Documentation/dev-
  tools/kunit/style.rst.

--

openvswitch: test IPv6 extension-header limit

This commit adds a KUnit suite for Open vSwitch IPv6 flow-key extraction.
The test builds one packet with an extension-header chain at the limit and
one with an additional header, then checks the return value of
ovs_flow_key_update() for each.

> diff --git a/net/openvswitch/Kconfig b/net/openvswitch/Kconfig
> index 19ac9ae18f1e7..1af32e7f554cc 100644
> --- a/net/openvswitch/Kconfig
> +++ b/net/openvswitch/Kconfig
> @@ -40,3 +40,13 @@ config OPENVSWITCH
>  	  called openvswitch.
>  
>  	  If unsure, say N.
> +
> +config OPENVSWITCH_KUNIT_TEST
> +	bool "KUnit tests for Open vSwitch"

[Severity: Low]
This isn't a runtime bug, but could the new entry and suite follow
Documentation/dev-tools/kunit/style.rst more closely?

The guide says a test entry must be visible only if CONFIG_KUNIT_ALL_TESTS is
not enabled, while this prompt is unconditional:

	bool "KUnit tests for Open vSwitch" if !KUNIT_ALL_TESTS

The guide also asks for underscores rather than dashes in names, and for the
symbol to be named CONFIG_<name>_KUNIT_TEST, where <name> is the suite name.
In net/openvswitch/flow_test.c, ovs_flow_test_suite has:

	.name = "openvswitch-flow",

Would openvswitch_flow work here, with the Kconfig symbol renamed to match?

The guide also prefers tests/<suite>_kunit.c for the file name over the
flow_test.c form used here.

> +	depends on KUNIT && OPENVSWITCH=y

[Severity: Low]
Can this break the vmlinux link when CONFIG_KUNIT=m and CONFIG_OPENVSWITCH=y?

KUNIT is a tristate, and sym_calc_visibility() in scripts/kconfig/symbol.c
promotes a modular dependency to y for bool symbols. That makes
OPENVSWITCH_KUNIT_TEST=y selectable with KUNIT=m, and it is also the default
when CONFIG_KUNIT_ALL_TESTS=m.

The net/openvswitch/Makefile change then links flow_test.o into the built-in
openvswitch.o:

	openvswitch-$(CONFIG_OPENVSWITCH_KUNIT_TEST) += flow_test.o

With KUNIT=m, the assertion code used by flow_test.c is only in kunit.ko, so
the link would fail with undefined references to symbols such as
__kunit_do_failed_assertion, __kunit_abort and kunit_binary_assert_format.

Should this be the following instead, similar to MCTP_TEST in
net/mctp/Kconfig?

	depends on KUNIT=y && OPENVSWITCH=y

> +	default KUNIT_ALL_TESTS
> +	help
> +	  This builds KUnit tests for Open vSwitch flow-key extraction.
> +	  The tests cover IPv6 extension-header parsing and flow-key updates.

[Severity: Low]
Is the "flow-key updates" part of this help text accurate? The test in
net/openvswitch/flow_test.c never reads any field of the resulting
sw_flow_key.

Besides extracting the key, ovs_flow_key_update() in net/openvswitch/flow.c
clears the invalid flag on success:

	res = key_extract(skb, key);
	if (!res)
		key->mac_proto &= ~SW_FLOW_KEY_INVALID;

ovs_ipv6_ext_hdr_limit_test() starts both cases with mac_proto set to
MAC_PROTO_NONE, so SW_FLOW_KEY_INVALID is already clear before each call.

The test would still pass if the flag were never cleared on success, or if it
were cleared after -E2BIG and a partial key was marked valid.
is_flow_key_valid() in net/openvswitch/actions.c relies on this flag.

Could both cases start with MAC_PROTO_NONE | SW_FLOW_KEY_INVALID and check the
flag after each call? Checking key.ipv6.exthdrs in the at-limit case would
also cover the parsed result.

> +	  They are available only when Open vSwitch is built into the kernel.
> +	  Say N unless you are enabling KUnit tests.

[ ... ]

> diff --git a/net/openvswitch/flow_test.c b/net/openvswitch/flow_test.c
> new file mode 100644
> index 0000000000000..1e6e05d40ba51
> --- /dev/null
> +++ b/net/openvswitch/flow_test.c
> @@ -0,0 +1,81 @@

[ ... ]

> +static void ovs_ipv6_ext_hdr_limit_test(struct kunit *test)
> +{
> +	struct sw_flow_key key = { .mac_proto = MAC_PROTO_NONE };
> +	struct sk_buff *skb;
> +	int err;
> +
> +	skb = ovs_test_ipv6_ext_hdrs(false);
> +	KUNIT_ASSERT_NOT_NULL(test, skb);
> +	err = ovs_flow_key_update(skb, &key);
> +	KUNIT_EXPECT_EQ(test, err, 0);

[Severity: Medium]
Does a return value of 0 show that the at-limit chain was actually parsed?

The limit is applied twice on this path. The get_ipv6_ext_hdrs() walk leads to
-E2BIG, but ipv6_find_hdr() in net/ipv6/exthdrs_core.c has its own check:

	if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
		return -EBADMSG;

parse_ipv6hdr() in net/openvswitch/flow.c turns any ipv6_find_hdr() failure
into -EPROTO, and key_extract_l3l4() then hides it:

	case -EPROTO:
		skb->transport_header = skb->network_header;
		error = 0;
		break;

If ipv6_find_hdr() rejected the at-limit chain, for example through an
off-by-one in its own check, ovs_flow_key_update() would still return 0 and
this test would pass.

Checking key.ip.proto would not help with this packet, since parse_ipv6hdr()
presets it to NEXTHDR_NONE and the chain also ends in IPPROTO_NONE.

Could the test also check that skb_transport_offset(skb) equals the following?

	sizeof(struct ipv6hdr) + IP6_MAX_EXT_HDRS_CNT * 8

Alternatively, the chain could end in a UDP header, with key.ip.proto and the
ports checked.

> +	kfree_skb(skb);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223070217.727849-1-shawnq1%40163.com
