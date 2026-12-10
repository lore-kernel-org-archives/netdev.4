Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904464;
	b=cGV4/UI7esz1y7qMDz9LXGjCsbltB7p/m779dShpbLrEMGxwlTcLWBsuDMltcMe6A++N
	 ju940xlbsq1/fSUIbPc8OkVnGbFEtAJ3jgHuwGrRLg53fy8f7xlwb4qZ63llaG/VCZbwW
	 vpf8kyRzxygNqQ2FQMbFiI4cKT87LLG3yH6SfiAX5v0nhwbixX8HVEd/EvYpdtK4qblVz
	 A4zmh54oz8cKnvHXpBqEg4Hu3KWTMT6cOFez8+YKDfscgwnfDb+AYGtZv79rJyjJl9FPa
	 HQJM+Bw2v1XeAEsQgOHypmaxX2LjahB3HOt2hRpIuCPmmLmPGuBDDdUT++EdaK+rwiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904464;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-ID:CC:From:To:
	 Subject:X-Mailer:References:In-Reply-To;
	bh=MMq39zut0lKlnsGqOT8iNJBicRKbAfesRdbcheZzbfQ=;
	b=qC1GaxOIbXuFEZhadjQzzmVlTDl7umISTduL6jYVfohe9T6mL3P4FTmN4eL3bi2qTb34
	 BpXEM5yq++esDlPZfPOIwfl+YiDZPADSb6DhXrtRmEOlMmS/1n55v5hF90q7DGQ10Cisl
	 gkWoUdl3cgJHbS/FGPybBosM79aIoKSqzdMj9yAHl13GqPH/QXi/zP2l9c9jtOZe7HoxJ
	 E/0/Rs11wO1JXmmm+3eTgL3Lkt1oFbGLvzpWKv//AHiGPOQSNoPP1e8uN4aK4iLIGZ/wW
	 WKhoM7QTgarbkUqRV0YRpwIrOKaB0NAbKWfytZtbcoVg8fF30RRtA7rQ73+1zh7gJeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=rFs1eieE;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA24606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=rFs1eieE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796904464; x=1828440464;
  h=mime-version:content-transfer-encoding:date:message-id:
   cc:from:to:subject:references:in-reply-to;
  bh=C3+sDwF8Yd6Ur1SS1aPVDNmZrV5O6PN+APVtjpBo2xU=;
  b=rFs1eieEMTkIEVI/rRzJ4o6MSO4U+QzSbLABTQ37AWpyF6E1Sl7UnEmL
   3ZUVjZYFflvvTvyyXY3XfFqAFbGiZXNja1+UvWf5gI3T2KgkTywVlL39+
   CJ9megj07Q72AQeTKR3hMBDzRMFGZ7eiCa3jIyHHhn3M34cMrcGedpHtS
   qXs7EnZEKJtLXTlyBOXEEZVkyebknTHoL2LahjMgHmZrwUqU3rgC1RdkS
   CqR0lLX/RsqdXJI/ZSANaFJzeR3VVjGjgELVxiXmPuAvoq/qtb7LJooNt
   9832EZhRPWFZRo71nuknLZsGFe8W1ZaRsQDOjInMVfhgSYVQJcadW/KT7
   Q==;
X-CSE-ConnectionGUID: G5io0+JOThiWw2v25Rujhg==
X-CSE-MsgGUID: MGHFv1ZfTd6RJQ03gopu6w==
X-IronPort-AV: E=Sophos;i="6.29,89,1794898800"; 
   d="scan'208";a="67926520"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 05:07:43 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex02.mchp-main.com (10.10.87.72) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 10 Dec 2026 05:07:42 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 05:07:42 -0700
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 10 Dec 2026 13:07:40 +0100
Message-ID: <DNH1GX8CWF3R.AO3G19611WH3@microchip.com>
CC: <Steen.Hegelund@microchip.com>, <daniel.machon@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>,
	<linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: <netdev-bot+sashiko@kernel.org>, <jensemil.schulzostergaard@microchip.com>
Subject: Re: [PATCH net-next 8/9] net: sparx5: trap tracked FIB entries to
 the CPU
X-Mailer: aerc 0.21.0
References: <20261207-sparx5-l3-fib-tracking-v1-8-bb83dbbff918@microchip.com> <179687332209.3148.4086333157468116724@kernel.org>
In-Reply-To: <179687332209.3148.4086333157468116724@kernel.org>

On Thu Dec 10, 2026 at 4:28 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch adds the first sparx5 VCAP user that runs without
>   RTNL, and its rules can end up with the same auto-generated rule id as=
=E2=80=A6
> - [Medium] net: sparx5: O(N^3) VCAP rule ID allocation when offloading
>   FIB routes
> - [Low] net: sparx5: redundant sparx5_rr_fib_flush() in
>   sparx5_rr_router_init()
>
> --
>
> net: sparx5: trap tracked FIB entries to the CPU
>
> This commit programs an LPM VCAP rule with an all-zero MAC ARP action for
> every tracked FIB entry, so the chip redirects matching traffic to the CP=
U.
> It also installs a fe80::/10 link-local trap rule at router init, before
> the FIB notifier is registered.
>
>> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/dri=
vers/net/ethernet/microchip/sparx5/sparx5_router.c
>> index 2c065e21767db..0e789d85b8022 100644
>> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
>> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
>
> [ ... ]
>
>> @@ -423,11 +545,110 @@ sparx5_rr_fib_entry_create(struct sparx5 *sparx5,=
 struct sparx5_rr_fib_key *key,
>>  	return ERR_PTR(err);
>>  }
>> =20
>> +static int
>> +sparx5_rr_lpm_arp_entry_create(struct sparx5 *sparx5,
>> +			       struct sparx5_iaddr *addr,
>> +			       u32 prefix_len, unsigned char mac[ETH_ALEN],
>> +			       u16 evmid, struct sparx5_rr_hw_route *hw_route)
>> +{
>> +	struct net_device *pdev =3D sparx5->router->port_dev;
>> +	struct vcap_control *vctrl =3D sparx5->vcap_ctrl;
>> +	u32 priority =3D sparx5_rr_lpm_prio(prefix_len);
>> +	struct vcap_rule *rule;
>> +	u32 mac_msb, mac_lsb;
>> +	int err;
>> +
>> +	sparx5_rr_split_mac(mac, 32, &mac_msb, &mac_lsb);
>> +
>> +	rule =3D vcap_alloc_rule(vctrl, pdev, VCAP_CID_PREROUTING_L0,
>> +			       VCAP_USER_L3, priority, 0);
>
> [Severity: Medium]
> Does this scale to a full routing table?

No, its does not. I tested with thousands of rules and it was worse than I
thought. I will add a patch moving the VCAP api to use an xarray for id
allocation instead of the current linear scan. It fixes this O(n**3)
problem and also the id allocation race below.

> [Severity: Medium]
>
> Can this LPM rule get the same auto-generated VCAP rule id as a TC flower
> rule?

Yes. Every caller so far holds RTNL, the router work does not.

As mentioned above I fix this in v2. The rule ids are kept in an xarray in
struct vcap_control, and vcap_alloc_rule() reserves the id with xa_alloc(),=
 or
xa_insert() for an id given by the caller.

An id is held from allocation until the rule is freed or deleted,
so no second allocation can get it, and allocation no longer scans the
rule lists.

pw-bot: cr
