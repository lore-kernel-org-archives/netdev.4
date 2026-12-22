Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935337;
	b=FcH1sMSyHoacAG4I6w0nfjpzjhphfq6yF+TUz1PImewJ3GVKwOhdDpZaewzIxqmSm+I2
	 nfuGhYWzqT1tDD+3Y279zqjloozoOQUjXlRoBhD2WdFEYz8itw1NSSVTZZivpm9H9wyvn
	 8fj4XqKiXgIWxLBAZ6VTBoiDnLx7lDkWMyNlQvvLf8Uh1c7ubg51o7sFoT84Bov0mUzzT
	 5t01LVoUw+HIzG3mTCNkWQjCI4msNibSHYBMxNMRbMMUUzrAJB9B1k1FfxktTDkE5A4I8
	 LaPqasKrfTGerRgDzudZ57LQyy5tJhA3j/A78nAqSDYRIV98/R/FP5d0yG65ex5PtSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935337;
	h=DMARC-Filter:DKIM-Signature:Subject:Message-Id:X-Lms-Return-Path:
	 Received:Cc:Date:Content-Transfer-Encoding:User-Agent:To:From:
	 Mime-Version:References:X-Original-From:Content-Type:In-Reply-To;
	bh=BPCwjORtj3vAyMLl2FxnSrNjXHB0JnEOxSWPQ5kkII0=;
	b=m9BvuCXbcFeFgfU2lf5YdBBFL6Rh+ogrFMrbQSOXXRZ2zbStDgOX0DvTeY6DUgSv+2up
	 +RRakREXsqp+y0F+IcLhVMeYWg+POZlYyiFb/TfjScD5wVioHNfRyzA3rKvyanTsDgBjL
	 iOC4J7LRQ8HQXwh8F8U3buiSyvBENrn/5dAqdehGGf6kSfusVoLLm2PxefL+yHOGVLalM
	 c4bLDzJXfstAngf0RRrT7aEZZ2eaDBIQ7YzNTGqTmdKGBpqqQFmnaKdKKP2jIHNoZQFjk
	 q/7MEJeOfvaIEBHqR93UzGZ/XLCB9h/pG4kEWSJA4QDljaGCjcVdpvGDzbkNXxLrPYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=GqvA5Mvz;
	arc=none smtp.remote-ip=209.127.231.44
Received: from va-2-44.ptr.blmpb.com (va-2-44.ptr.blmpb.com [209.127.231.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8005A606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 10:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8005A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=GqvA5Mvz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1797935330; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=BPCwjORtj3vAyMLl2FxnSrNjXHB0JnEOxSWPQ5kkII0=;
 b=GqvA5MvzWMh3pbIy6rTY35frFZgE33AM3H4Q8UdrKvXq3rUlZ8dRmBoRcoPLZUezEEfALW
 FFomGfmfaUkjJ3mhR0VqZ6sD+jC2LAgiJq4BEeW0R0DBDjVqjpPoOnxJuG5XGDpkvYu6/8
 EBEWm9OkmtQqKr4eTiN6IyrJb03WCh4jhdx3x6H62ohOxq6ZUF0Sm9coPdxA/l/cbXPscH
 FeAaR0U9ybwSxJPlg40DFKTy9rhACraLBHdnrtlFWlSsgQEUIWKShPQvOm0Syg0JTW4BSf
 QF532bcOqiVf0mVxctzGpoQWELsJn6Tlm+5F/K5RRyUn26WaqXv7IpH3lAdFvw==
Subject: Re: [PATCH v3 09/11] net/xsc: report link state changes
Message-Id: <9d80bd9a-eb35-427b-be26-d4dc0a61b7bb@yunsilicon.com>
X-Lms-Return-Path: <lba+26b2a50e0+4e16cf+vger.kernel.org+tianx@yunsilicon.com>
Received: from [127.0.0.1] ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 22 Dec 2026 18:28:48 +0800
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <leon@kernel.org>, 
	<huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
Date: Tue, 22 Dec 2026 18:28:47 +0800
Content-Transfer-Encoding: quoted-printable
User-Agent: Mozilla Thunderbird
To: <netdev-bot+sashiko@kernel.org>
From: "Xin Tian" <tianx@yunsilicon.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208120517.692010-10-tianx@yunsilicon.com> <179708467259.3148.5607369837117993607@kernel.org>
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <179708467259.3148.5607369837117993607@kernel.org>

On 12/12/2026 10:11 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 3
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] If the vport-state query fails, the carrier is left stale and
>    nothing re-queries it.
> - [Low] The commit message says the carrier now tracks the link 'instead
>    of being set once at open'.
> - [Low] The patch adds `struct mutex state_lock` to struct xsc_adapter
>    and initialises it with mutex_init() in xsc_eth_probe(), but never=E2=
=80=A6
> - [Low] net/xsc: missing release-acquire ordering on link_event_handler
>
> --
>
> net/xsc: report link state changes
>
> This patch adds a vport state query to the PCI layer. xsc_eth_open() and =
a
> new link event handler registered with the PCI layer use it to set the
> carrier. A state_lock mutex is added to serialize open and close against
> the link event handler.
>
>> The interface's carrier has to follow the physical link, which the
>> firmware can change while the interface is up. Query the virtual port
>> state and re-query it on every port event, so the carrier tracks the
>> link instead of being set once at open.
> [Severity: Low]
> Is the "instead of being set once at open" part accurate?
>
> In the parent commit ("net/xsc: add the single TX/RX channel"),
> xsc_eth_open() never called netif_carrier_on(). The only carrier calls
> were netif_carrier_off() in xsc_eth_netdev_init() and xsc_eth_close().
>
> That parent commit also says the interface "must not be opened".
>
> As far as I can tell, this patch is the first one that turns the carrier
> on at all. Could the commit message say that, rather than describe it as =
a
> change to existing behaviour?
You're right. We will reword the commit message
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/main.c b/drivers/ne=
t/ethernet/yunsilicon/xsc/net/main.c
>> index e259d47213d0c..172fd8cbc9853 100644
>> --- a/drivers/net/ethernet/yunsilicon/xsc/net/main.c
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
> [ ... ]
>
>> @@ -839,24 +903,43 @@ static void xsc_set_port_admin_status(struct xsc_a=
dapter *adapter,
>>   static int xsc_eth_open(struct net_device *netdev)
>>   {
>>   	struct xsc_adapter *adapter =3D netdev_priv(netdev);
>> +	bool link_up;
>>   	int ret;
>>  =20
> [ ... ]
>
>>   	adapter->opened =3D true;
>> -
>>   	xsc_set_port_admin_status(adapter, XSC_PORT_UP);
>>  =20
>> -	return 0;
>> +	ret =3D xsc_eth_get_link_status(adapter, &link_up);
>> +	if (ret) {
>> +		netdev_warn(netdev, "failed to query link status, err=3D%d\n", ret);
>> +		ret =3D 0;
>> +	} else if (link_up) {
>> +		netdev_info(netdev, "Link up\n");
>> +		netif_carrier_on(adapter->netdev);
>> +	} else {
>> +		netdev_info(netdev, "Link down\n");
>> +	}
> [Severity: Medium]
> If xsc_eth_get_link_status() fails here, open still returns success. The
> HCA is enabled and the port is admin up, but the carrier stays off.
>
> The carrier is always off when we get here, because xsc_eth_netdev_init()
> and xsc_eth_close() both call netif_carrier_off().
>
> What queries the link again after this? The only other path is
> xsc_event_work()->xsc_eth_link_event_handler(). That path runs only when
> the firmware reports XSC_CMD_EVENT_RESP_CHANGE_LINK:
>
> xsc_event_work() {
>      ...
> 		if (event & XSC_CMD_EVENT_RESP_CHANGE_LINK) {
> 			...
> 			handler =3D READ_ONCE(xdev->link_event_handler);
> 			if (handler)
> 				handler(xdev);
>      ...
> }
>
> If the physical link is already up and stays up, can the interface show
> no carrier indefinitely?
>
> The link event handler has the same gap:
>
> xsc_eth_link_event_handler() {
>      ...
> 	err =3D xsc_eth_change_link_status(adapter);
> 	if (err)
> 		netdev_err(adapter->netdev, "failed to change linkstatus, err=3D%d\n",
> 			   err);
>      ...
> }
>
> Say the query fails while handling a link-down event. The event is
> consumed, and the carrier stays on over a dead link until the next event
> or an admin down/up.
>
> xsc_core_query_vport_state()->xsc_cmd_exec() can fail with -ETIMEDOUT. It
> can also return an error that xsc_cmd_status_to_err() maps from a non-zer=
o
> firmware status.
>
> Would it make sense to treat a failed query as link down, or to schedule =
a
> retry? In either failure case the carrier no longer tracks the link, whic=
h
> is what the commit message promises.
>
> The same code is still present at the end of the series, in "net/xsc: add
> the receive path".
 =C2=A0 We will unify open and the link event handler on=20
xsc_eth_change_link_status()
 =C2=A0 and treat a failed query as link down, so the carrier does not hold=
 a=20
stale
 =C2=A0 state.

 =C2=A0 A failed query indicates a serious firmware or link problem, and th=
e=20
driver
 =C2=A0 can only handle it on a best-effort basis.
>> +
>> +	goto out;
>>  =20
>>   err_sw_deinit:
>>   	xsc_eth_sw_deinit(adapter);
>> +out:
>> +	mutex_unlock(&adapter->state_lock);
>>   	return ret;
>>   }
> [ ... ]
>
>> @@ -1027,6 +1114,8 @@ static int xsc_eth_probe(struct auxiliary_device *=
adev,
>>   	adapter->xdev =3D xdev;
>>   	xdev->eth_priv =3D adapter;
>>  =20
>> +	mutex_init(&adapter->state_lock);
>> +
> [Severity: Low]
> Is anything ordering the adapter setup in xsc_eth_probe() against the
> handler becoming visible to xsc_event_work()?
>
> xsc_irq_event_register() stores xdev->link_event_handler with a plain
> WRITE_ONCE(), and xsc_event_work() loads it with a plain READ_ONCE()
> before calling handler(xdev). The event workqueue and the event IRQ
> are already live when xsc_eth_probe() runs, since xsc_irq_eq_create()
> is called before xsc_adev_init() in xsc_pci_init().
>
> xsc_eth_link_event_handler() then reads xdev->eth_priv and passes
> adapter->state_lock to mutex_lock(). Neither load has an address or
> data dependency on the handler pointer, only a control dependency
> through the call. On arm64, powerpc or riscv, can the worker observe
> the new handler but stale contents of eth_priv or state_lock?
>
> xsc_eth_probe() also sets xdev->eth_priv before calling mutex_init()
> on state_lock, so a handler that sees the adapter can find a mutex
> that was never initialized. With CONFIG_DEBUG_MUTEXES or lockdep
> enabled, mutex_lock() would then warn on the lock magic or on the
> zeroed dep_map.
>
> On a non-debug build the mutex comes zeroed from alloc_etherdev() and
> opened is still false, so the practical impact is small. The window in
> this probe path is also narrow, since the firmware commands issued by
> xsc_eth_nic_enable() sit between mutex_init() and the register call.
> That only helps the writer side though; it does not order the loads on
> the worker CPU.
>
> Would it make sense to publish the handler with smp_store_release() in
> xsc_irq_event_register() and read it with smp_load_acquire() in
> xsc_event_work(), and to call mutex_init() before xdev->eth_priv is
> set? xsc_irq_event_register() is exported, so any other caller would
> depend on the same ordering.
>
> This is still present at the end of the series.

 =C2=A0 We will use smp_store_release()/smp_load_acquire() for
 =C2=A0 link_event_handler, and initialize state_lock before xdev->eth_priv=
 is
 =C2=A0 published.

>
> [Severity: Low]
> Is there a matching mutex_destroy() for state_lock?
>
> The probe error paths (err_unregister_event and err_free_netdev) and
> xsc_eth_remove() all call free_netdev(). free_netdev() frees the
> netdev_priv memory that holds the mutex, and mutex_destroy() is never
> called first.
>
> Should mutex_destroy(&adapter->state_lock) be called before free_netdev()
> on both paths? This is still missing at the end of the series.
>
>>   	err =3D xsc_eth_nic_init(adapter);
>>   	if (err) {
>>   		netdev_err(netdev, "xsc_eth_nic_init failed, err=3D%d\n", err);
 =C2=A0 We will add mutex_destroy(&adapter->state_lock) before free_netdev(=
)=20
on the

 =C2=A0 error paths and in xsc_eth_remove().


 =C2=A0 Thanks=EF=BC=8C

 =C2=A0 Xin

> [ ... ]
>
