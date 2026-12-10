Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904838;
	b=HefFgMgsCY/GKaBQXUTRYTW6nujVeKRsXBaeFvPvFBFQL0JxOKmdPzGVsQ7/595kbG5m
	 s9H28veuxYrgtdraEH7jBFaIkY7SnnI0Jyd/GlmymzVDWq9awQuXW/tTKmV3wleM/OBsx
	 nb7Md5u/IgpJjGjWmImonSQgvK+hkvot9/96fXg8ms/eS+yKni9qG2Sap8zY+g8vpNXlp
	 0XxfJQrXYrN3YreFpfYbhmlpCARn/U+WSrSi6nFkJAMKelQ6ddJNC0QWzIwl2ib5Txhj/
	 v+qiC0FjRi1a+Kk6+yQPrP1cXxPfsITF2eGw4hP5DQfpikk1rZL8BJdNiUypv0gE/3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904838;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-ID:CC:From:To:
	 Subject:X-Mailer:References:In-Reply-To;
	bh=Id7rPUvX+muIt9Y4seikDl831qekqygi2sqLF1SN10I=;
	b=GlByuaHCvtl+XUFZsyPq+A0OMGJHQlQ+jdDjdszMpQRr8TcwGQRMWDcjJqfKME7Awhpl
	 6knwRZ0qD/TASwGcinKH1NTJTgZIEYn76v4NCD7HPKRmCBLlLihEE4+TMvTmO02jOQy0I
	 1qTehTbZsW6hR8vuymfttYp4moXwysC91+pD975f+PjcvIPzfadGwcXpV+W+H6tRYFVT8
	 R7gP/EgjJ2ROfU68a8hLnqwEAr1vgDdau/kq0Enwstvr1Bvow6zzdukG/rUD3zC4bsR4T
	 c0ek/qEBcR0PaN+Zg+CZYJTftayYhFIxZqVU2wUDaJbAU9SVgiLPYfFNne0drg8SuqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=KQ+zZ5SV;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53CA606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=KQ+zZ5SV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796904846; x=1828440846;
  h=mime-version:content-transfer-encoding:date:message-id:
   cc:from:to:subject:references:in-reply-to;
  bh=mmYj/njzEGQUcwtH2TzTl4n6vWhxwD5G77way3NwBlw=;
  b=KQ+zZ5SVibvXA+lO39PsQna4C6/4xBTzTC5DWm2/LQs2xneeptiUhIl/
   gm2bh3DeDpDRmYTXV8crAMh9iVTbjfxb66XKiJy9He2hgB7FFHUpNXtqK
   /x7aVqkCLD3GLk1WzM6v5Mb2jkWABLGSpnB3wXVPH08IYacQoGGJ5b9pO
   7QEz11pGwe2l42FVaK673y85Yui4IpqSsS1/f1hdNlC1xRkc/+EhElqd3
   EPiDJoWXlVjur/HUDvBL+s3mYgYuz/G7cMo1qh6yPuc8kd3RG7EyJBycE
   wfn7SEJtmIww25YsqMZMl0wog8YX/aNpZuwV0PaIMN83NYZxyXGtPo0jg
   Q==;
X-CSE-ConnectionGUID: /x+pRDKKQXm7ay0yneJggA==
X-CSE-MsgGUID: +RJ5IohySWmfiCLWECzpqA==
X-IronPort-AV: E=Sophos;i="6.29,89,1794898800"; 
   d="scan'208";a="67728338"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:14:06 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 05:13:56 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 05:13:56 -0700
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
Date: Thu, 10 Dec 2026 13:13:54 +0100
Message-ID: <DNH1LP4Y61Z6.BDZWKOK3SGW3@microchip.com>
CC: <Steen.Hegelund@microchip.com>, <daniel.machon@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>,
	<linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: <netdev-bot+sashiko@kernel.org>, <jensemil.schulzostergaard@microchip.com>
Subject: Re: [PATCH net-next 7/9] net: sparx5: track IPv4 and IPv6 FIB
 entries
X-Mailer: aerc 0.21.0
References: <20261207-sparx5-l3-fib-tracking-v1-7-bb83dbbff918@microchip.com> <179687332071.3148.5135560252304513704@kernel.org>
In-Reply-To: <179687332071.3148.5135560252304513704@kernel.org>

On Thu Dec 10, 2026 at 4:28 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] sparx5_rr_fib_event() runs kzalloc_obj(*fib_work, GFP_ATOMIC)
>   for every AF_INET/AF_INET6 FIB_EVENT_ENTRY_REPLACE/APPEND/DEL in=E2=80=
=A6
> - [Low] The block comment at the top of sparx5_router.c says without
>   qualification: "Every route in the main and local tables gets a fib=E2=
=80=A6
>
> --
>
> net: sparx5: track IPv4 and IPv6 FIB entries
>
> This commit registers a FIB notifier in the sparx5 router code. It keeps =
a
> software copy of IPv4 and IPv6 routes from the main and local tables in a=
n
> rhashtable, holding references to the kernel fib_info and fib6_info objec=
ts.
> FIB events are deferred from atomic context to the ordered router workque=
ue,
> and no LPM rules are programmed yet.
>
>> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/dri=
vers/net/ethernet/microchip/sparx5/sparx5_router.c
>> index 068bf8c71b78c..2c065e21767db 100644
>> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
>> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
>
> [ ... ]
>
>> @@ -21,10 +25,40 @@
>>   * 1) Router legs, which correspond to IP interfaces. They can have mul=
tiple IPs
>>   *    attached and are associated with a VLAN, and are identified in ha=
rdware
>>   *    by their VMID.
>> + *
>> + * 2) Fib entries, which correspond to entries in the routing table.
>> + *    > ip route add 6.6.0.0/16 nexthop via 1.0.10.10
>> + *    creates a fib entry for 6.6.0.0/16. Every route in the main and
>> + *    local tables gets a fib entry.
>>   */
>
> [Severity: Low]
> This isn't a bug, but is this comment accurate? sparx5_rr_fib_replace() a=
nd
> sparx5_rr_fib6_append() both return early through
> sparx5_rr_fib_info_should_ignore():

Fixed in v2, the comment now lists the IPv6 multicast, link-local and
source-specific exclusions.

[...]

>> +	fib_work =3D kzalloc_obj(*fib_work, GFP_ATOMIC);
>> +	if (!fib_work)
>> +		return NOTIFY_BAD;
>
> [Severity: Medium]
> Can this NOTIFY_BAD make route updates fail because of this driver?

Only when the GFP_ATOMIC allocation of the work item fails, and that is
intended. It is what mlxsw_sp_router_fib_event() and prestera do, both
allocate before any table check and return NOTIFY_BAD on failure.

A route the driver never hears about is worse than a vetoed one. From
the later patches of this work on, a shorter prefix can be offloaded as
a forwarding rule, and it would then forward the traffic of the missed
route in hardware. Vetoing the update keeps the kernel and the hardware
in agreement.

[...]

> After a lost DEL, does the sparx5_rr_fib_entry keep its fib_info
> (fib_clntref) or fib6_info (fib6_ref) reference for a route that no longe=
r
> exists?

Yes, until a later REPLACE of the same key or until the driver is
unbound, as in mlxsw. It needs a GFP_ATOMIC failure on the DEL itself.
