Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500749;
	b=l86x3VVaEvMMWsNtn073oaRpnDEHk/PkA+k1i3/lA5xVSztNsDuut2ivjveIFS6ch7gj
	 qcEXNw0U5MGyXRVSDDGM5S1ixsRPOdyA7df4zHhhDFtF+IWlKYkbIzMfz1WIweGCo76TZ
	 5LFMdMJq5mYdWlBqKyXjkg2t9pR/JGuknUFUX0MvLG4oy+/igLco+N6NmOk1z4UKAS0UD
	 s1JnxLhy1hdZMB2I/pJxo3OV1tq9TgvCAW8kVWEcOWGbdnzjHGItK+b0ByDooMoYR7GRI
	 ABMPJODWOXnIswYKm5qDewUxMbkp25bYbbDzrMinablJQSCiJCL6uOcf7qowuGuSKXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500749;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-ID:Subject:CC:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=zK+9ymJvUx2eTa3D6kNme8v0qAJYXuLGG879f1gEsto=;
	b=ZsOXi0oHJbiiwEY2fUurm+bvjcuvN8qqpqbyBQe7ImkaBKpbc04yaNOREgW+JNvG+Pup
	 /vC8mc2BBUc3e8JLRNNtYPyloyv7SUMBL5sRWRxvVxrkBirzI1AFSky5W1x9hJeLX40wJ
	 0dz1WtbmO4pOpwb68+zuLcBJa1ciKqEoZrMwoUJDib20/zTe+PFqMko9Aa+bNIUYGkLgT
	 fzXBOUyztPh3ym8DTPUdOBfCPRKtrFAxXs5jjBLFNW5WYhav+8hfD9Tdpxarj1QQqIyZs
	 ewjFUGPHtYFaeO1IbdwgKxUOb/m8XCp5Kow+RfuI6oEhWSGyg745b1zhJ134QItk66w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=n+QZc+j+;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D215606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D215606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=n+QZc+j+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797500758; x=1829036758;
  h=mime-version:content-transfer-encoding:date:message-id:
   subject:cc:from:to:references:in-reply-to;
  bh=nNw6xsX4xw5Gdmjrq5H4J23B1nKdObBzwcOanuVXcIU=;
  b=n+QZc+j+UuKl2dn3iSMe7AYl908u7QkkTniHO7zndgU1lm95gMkUdoD1
   iBzVuKl8g4ZMjfd8pelOVnuDqNSM6Meg9/pySjZnVxy9iVmFhGGC7ZFvU
   N7dMkuAqzeFImZn6vMAtdy48fb4bR32VOAbTFsSEDOtzN5k+UXv/rE4yx
   0uALFBQS6wWrMhY4bmlv0LXVNjZjJSbCcGgzDj+Dx5NEEFnOt5a1DVBt6
   zozbCksZViF4CATFsS7db4rcSCNtOR6Qm9EpJzpPism/fQwmc1nQJOmxa
   3vLhwVJFOS4lqdD/tXBesTS6QIHppyxghFQWJoTHxCqxor+27nSKLcasD
   Q==;
X-CSE-ConnectionGUID: RWGhlsB9QpK1Yka3fZ2heA==
X-CSE-MsgGUID: KwVoi0CHTDO/vz33v+PgGw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; 
   d="scan'208";a="79085558"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 17 Dec 2026 02:45:57 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 17 Dec 2026 02:45:47 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex03.mchp-main.com
 (10.10.85.151) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Thu, 17 Dec 2026 02:45:47 -0700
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
Date: Thu, 17 Dec 2026 10:45:45 +0100
Message-ID: <DNMWU2XP917S.3GNSBXD2K4VC4@microchip.com>
Subject: Re: [PATCH net-next v3 08/10] net: sparx5: track IPv4 and IPv6 FIB
 entries
CC: <Steen.Hegelund@microchip.com>, <daniel.machon@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horatiu.vultur@microchip.com>,
	<linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: <netdev-bot+sashiko@kernel.org>, <jensemil.schulzostergaard@microchip.com>
X-Mailer: aerc 0.21.0
References: <20261215-sparx5-l3-fib-tracking-v3-8-5f6325333bea@microchip.com> <179741540011.3136.17134179689042328103@kernel.org>
In-Reply-To: <179741540011.3136.17134179689042328103@kernel.org>

On Wed Dec 16, 2026 at 11:03 AM CET, netdev-bot+sashiko wrote:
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
> - [Medium] In sparx5_rr_fib_event()
>   (drivers/net/ethernet/microchip/sparx5/sparx5_router.c), a failed=E2=80=
=A6
> - [Low] In drivers/net/ethernet/microchip/sparx5/sparx5_router.c,
>   sparx5_rr_fib_event() returns a bare NOTIFY_BAD when a GFP_ATOMIC=E2=80=
=A6
>
> --
>
> net: sparx5: track IPv4 and IPv6 FIB entries
>
> This commit registers a FIB notifier and keeps a software copy of every
> route in the main and local tables. Each entry is keyed by prefix, prefix
> length and table, and holds references to the kernel fib_info or to the
> fib6_info siblings. FIB events are moved out of atomic context onto the
> ordered router workqueue, and no LPM rules are programmed yet.
>
>> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/dri=
vers/net/ethernet/microchip/sparx5/sparx5_router.c
>> index 068bf8c71b78c..06c6ff7830dd0 100644
>> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
>> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
>
> [ ... ]
>
>> @@ -487,6 +1078,72 @@ static int sparx5_rr_inetaddr_event_handle(struct =
sparx5 *sparx5,
>>  	return NOTIFY_DONE;
>>  }
>> =20
>> +/* Handle fib events. Called in atomic context, with rcu_read_lock(). *=
/
>> +static int sparx5_rr_fib_event(struct notifier_block *nb, unsigned long=
 event,
>> +			       void *ptr)
>> +{
>
> [ ... ]
>
>> +	router =3D container_of(nb, struct sparx5_router, fib_nb);
>> +
>> +	fib_work =3D kzalloc_obj(*fib_work, GFP_ATOMIC);
>> +	if (!fib_work)
>> +		return NOTIFY_BAD;
>
> [Severity: Low]
> What errno does userspace get when this GFP_ATOMIC allocation fails?
>
> call_fib_notifiers() passes the result through notifier_to_errno().
> NOTIFY_BAD is NOTIFY_STOP_MASK | 0x0002. Once the mask is stripped, the
> result is NOTIFY_OK - 2, which is -EPERM.
>
> fib_table_insert() and fib6_add_rt2node() reject and undo the route on an=
y
> non-zero notifier result. So "ip route add" would fail with "Operation no=
t
> permitted" and no extack message, rather than -ENOMEM.
>
> The allocation also runs before any filtering.
> sparx5_rr_fib_info_should_track() and sparx5_rr_fib_info_should_ignore()
> only run later in the work item. Routes the driver never tracks can be
> vetoed too, such as routes in other tables or IPv6 multicast and
> link-local routes.
>
> The same path runs during the initial dump in register_fib_notifier().
> fib_net_dump() returns the error directly and nothing retries it, so a
> temporary allocation failure would make sparx5_rr_router_init() fail with
> -EPERM.
>
> The err_free_work path behaves the same way when sparx5_rr_fib6_work_init=
()
> fails to allocate rt_arr.
>
> Would it be better to return notifier_from_errno(-ENOMEM) here? Could the
> table and ignore filtering also run before the allocation?
>
> [Severity: Medium]
> What happens to the tracked entry if this allocation fails for a
> FIB_EVENT_ENTRY_DEL event? The same question applies to the rt_arr
> allocation in sparx5_rr_fib6_work_init().
>
> No work is queued, so sparx5_rr_fib4_del() and sparx5_rr_fib6_del() never
> run. The core ignores notifier errors on delete:
>
> net/ipv4/fib_trie.c:fib_notify_alias_delete() {
>     ...
> 	call_fib_entry_notifiers(net, fib_event, key, KEYLENGTH - slen,
> 				 fa_to_notify, extack);
>     ...
> }
>
> fib6_del_route() also ignores the return value of
> call_fib6_entry_notifiers(). The kernel removes the route anyway.
>
> The sparx5_rr_fib_entry then stays in fib_ht and fib_list. It keeps the
> reference taken in sparx5_rr_fib_entry_fib4_info_set() or
> sparx5_rr_fib_entry_fib6_info_add(). Only a later REPLACE for the same ke=
y,
> a dump flush, or sparx5_rr_router_deinit() releases that reference.
>
> Can this leak the fib_info and pin the egress netdev? fib_check_nh*() tak=
es
> netdev_hold() on the nexthop device. The matching netdev_put() in
> fib_nh_common_release() only runs after fib_clntref drops to zero.
>
> Every main and local route is tracked, whatever its egress device. Suppos=
e
> a DEL is lost during a device teardown flush. Could unregister_netdevice(=
)
> then keep waiting for that device to become free until the sparx5 router
> is torn down?
>
> NOTIFY_BAD also sets NOTIFY_STOP_MASK, so FIB notifiers registered after
> this one would not see the DEL either.
>
> In the later patches of the series, the stale entry would also keep an LP=
M
> trap rule programmed in hardware. This code is unchanged at the end of th=
e
> series.

Yes, until a later REPLACE of the same key, a dump flush or the router
deinit. It needs a GFP_ATOMIC failure on the DEL itself. mlxsw
(mlxsw_sp_router_fib_event()) and prestera allocate their work item the
same way and have the same behaviour on a lost DEL.
