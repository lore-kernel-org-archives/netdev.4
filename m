Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241339;
	b=Vth6zYU2Zuq7eQ9LP2bX/zlsVe7jxzEFe2nXpWeCWjEtMacgRDQnoYrK/WIMTM4RoQE2
	 NAuwVHXOHe7N50e9/a5o9Ap+zToBISpPPmA6AMGP8/9U8+f7C3evg/4dgH3B32uLkfv8n
	 OFSAhQ4Y4nc4v/mXvoLPS9RhAxKoIXlGSyvIsiFBRH2mWBU8MVWkfcEisApxkeo5uMzps
	 pVJTa741WOoE2M/x6uVBlu7B0SLPf1WSwP3kjXx1PuL871SZRVk6XLlyn6P/amBsckfRa
	 V/t2Fj9OZl/pQacuq65GfCDaN6ciF7sooKtSOB46ZMge6tkUiX5zwdipu65YCsajQhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241339;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CEFHzUa3Pb0+eDye4ZoiAQtpWpbgdGmNoV0dalufZmI=;
	b=oGbkqOIkbmu1EUS7myuMvXvB9kr3SZ8jywPVpfvhuiHmIuVAUzDHd8pT/2+Vy7aZSgps
	 kTUcRcB/RMkYbMIVlyKvFNyhwtJYx5lU+M+Beur8QItjInoA77h1QgaluazRyv1OCsGM0
	 ayvgc61TGpA3AKaNDCYqIyO03zrwoDZGS4OxyKGu9bB2D3FIE2e0a4TcY1WaxH0iP2bfr
	 6yBHxUl8xKsPU5kMvAJ9Y/s+1H2iooVryWi4WXwP2ujQXoTdI0wmCWNP9SspNdokpWxSW
	 r+BQXwa8LZHoYI+4ljNlvvg+piIRIEbbTaMnHNP8DOR++s+wPS88J/7XmQ4DM2uM04Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0On4AyL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C509606A680
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0On4AyL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16F641F00936;
	Mon, 14 Dec 2026 09:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241338;
	bh=CEFHzUa3Pb0+eDye4ZoiAQtpWpbgdGmNoV0dalufZmI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z0On4AyLYGdPnZSOxgAcNHVImxHaWsU7tLt7baMyD9BbUkBLZB1Q8ZORJZCnjd1uh
	 IXzxfQoKuQiIkF4WkXiXPWdTgXai04+GgmHli9SzYRswQZ91xgZYM9PONsViNlIYGo
	 9fSsaJJ/0jGiYysYxNFb9nePHhLxI3YbUQc7C7JXD4bP32nrDbjOb5nt4BGm+rwPTc
	 +RlOCFJEEpVxvZwxdNlb9Q68kQP1jHc9eJKmMwxqpbdEHjhtSNTqdoJWObF+gZtuOS
	 vajkkVo9BTi5uEBHXbgRyHllXzzlW4sNjv3OmwpXmrlIIf8Y7fxt1Ry0hUupRTwQm4
	 6lgeR9zDjir2g==
Subject: Re: [PATCH net-next 8/8 repost1] selftests: tc-testing: cover failed
 changes that must not commit
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, fejes@inf.elte.hu,
 vladimir.oltean@nxp.com, shawnq1@163.com, victor@mojatatu.com
Date: Mon, 14 Dec 2026 09:42:17 +0000
Message-ID: <179724133765.3136.10637596412566132695@kernel.org>
In-Reply-To: <SER-FAOP.v1.r1.20261210035509-8@mojatatu.com>
References: <SER-FAOP.v1.r1.20261210035509-8@mojatatu.com>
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

- [Low] Test 9c28 in tools/testing/selftests/tc-testing/tc-
  tests/qdiscs/fq.json is named "Change FQ with an invalid bucket log…
- [Low] Test 244e in tools/testing/selftests/tc-testing/tc-
  tests/qdiscs/fq_pie.json is named "Change FQ-PIE with an invalid flow…

--

selftests: tc-testing: cover failed changes that must not commit

This adds tdc cases for the fq, fq-pie, htb and fw change paths. Each case
sends a request the kernel has to reject and then checks that the live
state did not change. The cases are meant to fail on an unpatched kernel
and pass once the series' fixes are applied.

> diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq.json
> index 24faf4e12dfa0..9850915e8034a 100644
> --- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq.json
> +++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq.json
> @@ -399,5 +399,20 @@
>          "matchPattern": "qdisc fq 1: root refcnt [0-9]+ limit 1p",
>          "matchCount": "1",
>          "teardown": ["$TC qdisc del dev $DEV1 handle 1: root"]
> +    },
> +    {
> +        "id": "9c28",
> +        "name": "Change FQ with an invalid bucket log keeps the limits unchanged",
> +        "category": ["qdisc", "fq"],
> +        "plugins": {"requires": "nsPlugin"},
> +        "setup": [
> +            "$TC qdisc add dev $DUMMY handle 1: root fq limit 10000 flow_limit 100"
> +        ],
> +        "cmdUnderTest": "$TC qdisc change dev $DUMMY handle 1: root fq limit 5555 flow_limit 6666 buckets 1",
> +        "expExitCode": "2",
> +        "verifyCmd": "$TC qdisc show dev $DUMMY",
> +        "matchPattern": "qdisc fq 1: root refcnt [0-9]+ limit 10000p",

[Severity: Low]
The test name says "limits", and both the setup and the rejected change
set flow_limit. The matchPattern only checks limit, though. Should it also
check that flow_limit is still 100p?

In fq_change(), sch->limit and q->flow_plimit are committed by two
separate writes:

net/sched/sch_fq.c:fq_change() {
    ...
	if (tb[TCA_FQ_FLOW_PLIMIT])
		WRITE_ONCE(q->flow_plimit,
			   nla_get_u32(tb[TCA_FQ_FLOW_PLIMIT]));
    ...
}

Suppose a later change commits q->flow_plimit before the BUCKETS_LOG check
returns -EINVAL, while sch->limit is still protected. This test would keep
passing.

Other tests in this file already match the longer form:

        "matchPattern": "qdisc fq 1: root refcnt [0-9]+ limit 10000p flow_limit 100p",

Could 9c28 use the same pattern?

> +        "matchCount": "1",
> +        "teardown": ["$TC qdisc del dev $DUMMY handle 1: root"]
>      }
>  ]
> diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
> index 229fe1bf4a906..74462ee716038 100644
> --- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
> +++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/fq_pie.json
> @@ -40,5 +40,20 @@
>          "matchPattern": "qdisc fq_pie 1: root refcnt [0-9]+ limit 1p",
>          "matchCount": "1",
>          "teardown": ["$TC qdisc del dev $DEV1 handle 1: root"]
> +    },
> +    {
> +        "id": "244e",
> +        "name": "Change FQ-PIE with an invalid flow count keeps the limit unchanged",
> +        "category": ["qdisc", "fq_pie"],
> +        "plugins": {"requires": "nsPlugin"},
> +        "setup": [
> +            "$TC qdisc add dev $DUMMY handle 1: root fq_pie limit 10240 flows 1024"
> +        ],
> +        "cmdUnderTest": "$TC qdisc change dev $DUMMY handle 1: root fq_pie limit 123 flows 1",

[Severity: Low]
Is "invalid flow count" the right name for this test? The value used here,
flows 1, is inside the valid range [1..65536].

In fq_pie_change(), the immutability check comes before the range check:

net/sched/sch_fq_pie.c:fq_pie_change() {
    ...
		if (q->flows) {
			NL_SET_ERR_MSG_MOD(extack,
					   "Number of flows cannot be changed");
			goto flow_error;
		}
		if (!flows || flows > 65536) {
    ...
}

On a change, q->flows is already allocated. That means only the "Number of
flows cannot be changed" branch runs, and the range check is never reached.

The commit message calls this "an immutable flow count", which fits what
the test does. In 9c28 in the same patch, though, "invalid" means out of
range (buckets 1).

Would it be clearer to rename this test, for example to "immutable flow
count"? If out-of-range coverage is also wanted, it could go in a separate
case.

> +        "expExitCode": "2",
> +        "verifyCmd": "$TC qdisc show dev $DUMMY",
> +        "matchPattern": "qdisc fq_pie 1: root refcnt [0-9]+ limit 10240p",
> +        "matchCount": "1",
> +        "teardown": ["$TC qdisc del dev $DUMMY handle 1: root"]
>      }
>  ]

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/SER-FAOP.v1.r1.20261210035509%40mojatatu.com
