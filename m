Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933528;
	b=LznEEz5FIglowjKQajPdk0aX2pqF8wqI98BE8lt4C/Q9IT8N6p3ZN8kEg8ZQko4vfbMQ
	 2oEuJvH2/+j9Tb07lj4PV3E9BjNq6Dim2a2s2y85se0+24/diWMGwXBlMkAOZmZKNYmYh
	 tgHwlyY+DLBpJvlHjQU8u7rGrHbKEoZXztHE1HFTFxsa9l/ANg8DVtUlUJwTDIf2gOR/J
	 qDCGG2v8C9qrMBNFI0Kp/Pr9RRhSwso/+137mDwHkyVViKHsIEBjLBnP0QnNTZPHG42dA
	 fzM2FX0EYkcKKQhlxFwpTNfzOfxsTqmDNxGJHwqiWx+3PDbGtbMxTUc4z343mLcjr+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933528;
	h=DMARC-Filter:DKIM-Signature:Content-Type:Received:In-Reply-To:To:
	 Subject:Message-Id:User-Agent:References:X-Original-From:Cc:
	 Mime-Version:X-Lms-Return-Path:Content-Transfer-Encoding:From:Date;
	bh=f4whpOS8CbrKwsEFYKIBjRka3vM1W3uGVXcjaOtBeJU=;
	b=OrThTLL31Z9rWGIhWftRWSA4j00Ksfo3Y2Prkyee2C1PHvbnX4Ll8FUDFPxQvtzfUDNp
	 ZT+U2yjhSKHAoR/BAy3RijGg5scZVTXfZ91k2ivCcRqUQwdtUUKWBiyFX+i7XCT55PBib
	 yeJ6b9vvbiza8ynU/WZQ4ttUV9xFqOTqNrHDFToXObfNorrWhl9PB5iZmbk0SF1tLSz3M
	 py2zd5lSehiodlgToMeET1i/hpxSymABF7Vv9HofTsYRmpGFXab64kUwbLpFpMk9YOa6I
	 DbWM5dz3AoqM46oU/VvWIWxdicPwA9TchsH+Sh5sEKMgsTi+irJESoqXD7dZLycgjrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=LvujmFis;
	arc=none smtp.remote-ip=209.127.231.56
Received: from va-2-56.ptr.blmpb.com (va-2-56.ptr.blmpb.com [209.127.231.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBB8606A696
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DBB8606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=LvujmFis
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1797933517; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=f4whpOS8CbrKwsEFYKIBjRka3vM1W3uGVXcjaOtBeJU=;
 b=LvujmFisI8dJpT0aS3Mdp6XpnrsM6LSAvNaz26HZgu8WEf3Qlbzoetf4Xw3INuDEN6SPmy
 zdpCfFAFrl0dLjyBMmUkuO568k8iFErirBAg0PDGPEq803VTZU4wYFG6Q4LHfEjllKi0SG
 oC+7nVCAeyxO7ueds00ADb/padkXFP0jhQIxfQ+2Ed4FlttffUTtEp3zvAFDGQHGhpqJ9T
 sIAv2eUYKaZMlP9yNw/jfslNBJETglcLg8bfCsYihLsAydVErCGieDjo0jaDJEKzWqjyKH
 /fRZTmPuGuzenS9Vv6rn8SVECsAI5spebolRVrxQEWSCZ3Ugq8JkAEyVhp0wPg==
Content-Type: text/plain; charset=UTF-8
Received: from [127.0.0.1] ([180.152.18.210]) by smtp.feishu.cn with ESMTPS; Tue, 22 Dec 2026 17:58:34 +0800
In-Reply-To: <179708467010.3148.4944497909376408836@kernel.org>
To: <netdev-bot+sashiko@kernel.org>
Subject: Re: [PATCH v3 07/11] net/xsc: add the ethernet netdev
Message-Id: <a776fd9f-e5a0-41ea-b50e-5aa8e394dd2c@yunsilicon.com>
User-Agent: Mozilla Thunderbird
References: <20261208120512.692010-8-tianx@yunsilicon.com> <179708467010.3148.4944497909376408836@kernel.org>
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@google.com>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <leon@kernel.org>, 
	<huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<netdev@vger.kernel.org>, <kerneljasonxing@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b2a49cb+e617f6+vger.kernel.org+tianx@yunsilicon.com>
Content-Transfer-Encoding: quoted-printable
From: "Xin Tian" <tianx@yunsilicon.com>
Date: Tue, 22 Dec 2026 17:58:32 +0800

On 12/12/2026 10:11 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 3
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] xsc_set_port_admin_status() in
>    drivers/net/ethernet/yunsilicon/xsc/net/main.c returns void.
> - [Medium] net/xsc: leak of timed-out cmd entry and DMA mailboxes on slot
>    reuse
> - [Low] Baseline decision: not a valid finding at the end of the series.
> - [Low] xsc_eth_get_mac() in
>    drivers/net/ethernet/yunsilicon/xsc/net/main.c replaces every failure=
=E2=80=A6
> - [Low] net/xsc: missing trailing newline in xsc_eth_l2_addr_init()
>    warning
>
> --
>
> net/xsc: add the ethernet netdev
>
> This patch adds an auxiliary device to the xsc PCI core, plus an xsc_eth
> auxiliary driver that registers the ethernet netdev. Probe reads the MAC
> address from firmware and programs the hardware MTU. Open and close set t=
he
> port admin status, and ndo_start_xmit is a stub that drops frames.
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/dri=
vers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
>> index 8d2eda622d5f3..56e8c946519f7 100644
>> --- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> [ ... ]
>
>> @@ -59,6 +74,23 @@ struct xsc_buf {
>>   	unsigned long		size;
>>   };
>>  =20
>> +struct xsc_frag_buf {
>> +	struct xsc_buf_list	*frags;
>> +	unsigned long		npages;
>> +	unsigned long		size;
>> +	u8			page_shift;
>> +};
>> +
>> +struct xsc_frag_buf_ctrl {
>> +	struct xsc_buf_list	*frags;
>> +	u32			sz_m1;
>> +	u16			frag_sz_m1;
>> +	u16			strides_offset;
>> +	u8			log_sz;
>> +	u8			log_stride;
>> +	u8			log_frag_strides;
>> +};
> [Severity: Low]
> This isn't a bug, but nothing in this patch uses struct xsc_frag_buf or
> struct xsc_frag_buf_ctrl. The same is true of:
>
>    - the sq_size and rq_size fields of struct xsc_eth_params
>    - the opened field in struct xsc_adapter, which xsc_eth_open() and
>      xsc_eth_close() write but nothing reads
>    - the <linux/irq.h> include in net/main.c
>
> All of these get users later in the series: xsc_eth_build_queue_param(),
> xsc_eth_link_event_handler(), xsc_eth_open_channel() and the wq/cq buffer
> code. So this is only about how the patches are split.
>
> Would it be cleaner to add each one in the patch that first uses it?
 =C2=A0Agreed. We will move each of these to the patch that first uses it.
> [ ... ]
>
>> diff --git a/drivers/net/ethernet/yunsilicon/xsc/net/main.c b/drivers/ne=
t/ethernet/yunsilicon/xsc/net/main.c
>> new file mode 100644
>> index 0000000000000..e9033f35d25d4
>> --- /dev/null
>> +++ b/drivers/net/ethernet/yunsilicon/xsc/net/main.c
>> @@ -0,0 +1,270 @@
> [ ... ]
>
>> +static void xsc_set_port_admin_status(struct xsc_adapter *adapter,
>> +				      enum xsc_port_status status)
>> +{
>> +	struct xsc_event_set_port_admin_status_mbox_out out;
>> +	struct xsc_event_set_port_admin_status_mbox_in in =3D {};
>> +	int err;
>> +
>> +	in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_SET_PORT_ADMIN_STATUS);
>> +	in.status =3D cpu_to_be16(status);
>> +
>> +	err =3D xsc_cmd_exec(adapter->xdev, &in, sizeof(in), &out, sizeof(out)=
);
>> +	if (err)
>> +		netdev_err(adapter->netdev,
>> +			   "failed to set port admin status %s, err=3D%d\n",
>> +			   status =3D=3D XSC_PORT_UP ? "up" : "down", err);
>> +}
>> +
>> +static int xsc_eth_open(struct net_device *netdev)
>> +{
>> +	struct xsc_adapter *adapter =3D netdev_priv(netdev);
>> +
>> +	adapter->opened =3D true;
>> +
>> +	xsc_set_port_admin_status(adapter, XSC_PORT_UP);
>> +
>> +	return 0;
>> +}
>> +
>> +static int xsc_eth_close(struct net_device *netdev)
>> +{
>> +	struct xsc_adapter *adapter =3D netdev_priv(netdev);
>> +
>> +	adapter->opened =3D false;
>> +
>> +	netif_carrier_off(adapter->netdev);
>> +
>> +	xsc_set_port_admin_status(adapter, XSC_PORT_DOWN);
>> +
>> +	return 0;
>> +}
> [Severity: Medium]
> Can the new callers added here hit a race in the command queue that
> leaks a timed-out entry?
>
> This patch adds xsc_cmd_exec() users in xsc_eth_probe(), and in
> xsc_eth_open() and xsc_eth_close() through xsc_set_port_admin_status().
> Those can now run concurrently with xsc_event_work() on the same command
> queue. The issue itself is in cmd.c, but this is the patch where
> independent contexts start issuing commands in parallel.
>
> _xsc_cmd_exec() checks cmd->cmd_status against XSC_CMD_STATUS_TIMEDOUT
> once, without a lock, and xsc_cmd_invoke() never looks at it again:
>
> CPU1                                CPU2
> _xsc_cmd_exec()                     _xsc_cmd_exec()
>    cmd_status is NORMAL                cmd_status is NORMAL
>    xsc_cmd_invoke()
>      xsc_alloc_ent() returns idx
>      cmd->ent_arr[idx] =3D ent1
>      wait_for_completion_timeout() fails
>      cmd_status =3D TIMEDOUT
>      return -ETIMEDOUT
>
> xsc_cmd_comp_handler() for idx
>    xsc_free_ent(cmd, idx)
>    up(&cmd->sem)
>                                        xsc_cmd_invoke()
>                                          xsc_alloc_ent() returns idx
>                                          cmd->ent_arr[idx] =3D ent2
>
> On timeout, xsc_cmd_invoke() intentionally leaves ent1 and its in/out
> mailboxes owned only by cmd->ent_arr[idx], so xsc_cmd_cleanup() can free
> them at teardown. When the late response arrives, xsc_cmd_comp_handler()
> calls xsc_free_ent() and up(&cmd->sem) for that slot even though
> ent_arr[idx] still points at ent1. CPU2 then gets the recycled idx from
> xsc_alloc_ent() and overwrites cmd->ent_arr[idx] without checking it, so
> the only reference to ent1, ent1->in and ent1->out is gone.
>
> Those structures are leaked, and any dma_pool blocks attached to the
> mailboxes stay allocated, so dma_pool_destroy() in xsc_cmd_cleanup()
> will complain about busy blocks when the device is removed.
>
> Should xsc_cmd_comp_handler() keep the slot reserved (or free the entry
> itself) when it sees a response for an entry the timeout path gave up
> on? Or should the cmd_status check and the slot allocation be done under
> the same lock, so nothing new is submitted once a timeout is recorded?
 =C2=A0 A timeout is treated as an unrecoverable failure. The timed-out ent=
ry is

 =C2=A0 not kept registered, since no late completion is expected.

> [Severity: Medium]
> Should xsc_eth_open() be told when the port admin command fails?
>
> xsc_set_port_admin_status() returns void. If xsc_cmd_exec() fails for
> XSC_CMD_OP_SET_PORT_ADMIN_STATUS, the error is only logged. This covers a
> firmware status mapped through xsc_cmd_status_to_err() (-EOPNOTSUPP,
> -EINVAL, -EBUSY, ...) and also a command timeout (-ETIMEDOUT).
>
> xsc_eth_open() then leaves adapter->opened set to true and returns 0. The
> stack marks the interface up and "ip link set up" reports success, but th=
e
> hardware port is still administratively down. Nothing re-sends the
> command or reads the state back, so the two stay out of sync until the
> next successful close/open.
>
> The reverse case happens in xsc_eth_close(). If XSC_PORT_DOWN fails, the
> netdev goes down but the physical port stays admin-up, and the link
> partner still sees link.
>
> Since ndo_open is allowed to fail, could the helper return err and
> xsc_eth_open() return it with opened left false?
>
> The final xsc_eth_open() later in the series still calls the void helper
> this way and returns 0.

 =C2=A0 This command is best effort: it is sent after the channel is alread=
y up,
 =C2=A0 and the firmware may legitimately reject it (for example on a VF, w=
ith
 =C2=A0 port_link_en, multi-function arbitration, or with old firmware). Th=
e
 =C2=A0 carrier state is driven by the link event and
 =C2=A0 xsc_core_query_vport_state(), so a failure here is only logged.

> [ ... ]
>
>> +static int xsc_eth_get_mac(struct xsc_core_device *xdev, u8 *mac)
>> +{
>> +	struct xsc_query_eth_mac_mbox_out *out;
>> +	struct xsc_query_eth_mac_mbox_in in;
>> +	int err;
>> +
>> +	out =3D kzalloc_obj(*out, GFP_KERNEL);
>> +	if (!out)
>> +		return -ENOMEM;
>> +
>> +	memset(&in, 0, sizeof(in));
>> +	in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_QUERY_ETH_MAC);
>> +
>> +	err =3D xsc_cmd_exec(xdev, &in, sizeof(in), out, sizeof(*out));
>> +	if (err || out->hdr.status) {
>> +		netdev_warn(xsc_dev_to_netdev(xdev),
>> +			    "get mac failed! err=3D%d, out.status=3D%u\n",
>> +			    err, out->hdr.status);
>> +		err =3D -ENOEXEC;
>> +		goto exit;
>> +	}
> [Severity: Low]
> Is there a reason to overwrite the error from xsc_cmd_exec() with
> -ENOEXEC?
>
> xsc_cmd_exec() already returns a non-zero errno for every non-OK firmware
> status:
>
> drivers/net/ethernet/yunsilicon/xsc/pci/cmd.c:xsc_cmd_exec() {
>      ...
> 	err =3D _xsc_cmd_exec(xdev, in, in_size, out, out_size);
> 	if (err =3D=3D -EREMOTEIO)
> 		err =3D xsc_cmd_status_to_err((struct xsc_outbox_hdr *)out);
>
> 	return err;
> }
>
> That makes the out->hdr.status test redundant. Replacing err also hides
> the real cause, such as -ETIMEDOUT or -EOPNOTSUPP. As a result, the "get
> mac failed %d, generate random mac..." warning in xsc_eth_l2_addr_init()
> always prints -8.
>
> xsc_eth_set_hw_mtu() passes the real err through. Could this function do
> the same?
 =C2=A0 Agreed. We will pass through the real errno returned by xsc_cmd_exe=
c()
 =C2=A0 instead of overwriting it with -ENOEXEC, so the actual failure reas=
on is
 =C2=A0 preserved.
> [ ... ]
>
>> @@ -0,0 +1,270 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/* Copyright (C) 2021-2026, Shanghai Yunsilicon Technology Co., Ltd.
>> + * All rights reserved.
>> + */
>> +
>> +#include <linux/netdevice.h>
>> +#include <linux/etherdevice.h>
>> +#include <linux/auxiliary_bus.h>
>> +#include <linux/irq.h>
>> +
>> +#include "common/xsc_core.h"
>> +#include "common/xsc_cmd.h"
>> +#include "xsc_eth_common.h"
>> +#include "xsc_eth.h"
>> +
>> +static void xsc_eth_build_nic_params(struct xsc_adapter *adapter)
>> +{
>> +	struct xsc_eth_params *params =3D &adapter->nic_param;
>> +
>> +	params->mtu =3D ETH_DATA_LEN;
>> +}
>> +
>> +static void xsc_eth_netdev_init(struct xsc_adapter *adapter)
>> +{
>> +	netif_carrier_off(adapter->netdev);
>> +}
>> +
>> +static void xsc_set_port_admin_status(struct xsc_adapter *adapter,
>> +				      enum xsc_port_status status)
>> +{
>> +	struct xsc_event_set_port_admin_status_mbox_out out;
>> +	struct xsc_event_set_port_admin_status_mbox_in in =3D {};
>> +	int err;
>> +
>> +	in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_SET_PORT_ADMIN_STATUS);
>> +	in.status =3D cpu_to_be16(status);
>> +
>> +	err =3D xsc_cmd_exec(adapter->xdev, &in, sizeof(in), &out, sizeof(out)=
);
>> +	if (err)
>> +		netdev_err(adapter->netdev,
>> +			   "failed to set port admin status %s, err=3D%d\n",
>> +			   status =3D=3D XSC_PORT_UP ? "up" : "down", err);
>> +}
>> +
>> +static int xsc_eth_open(struct net_device *netdev)
>> +{
>> +	struct xsc_adapter *adapter =3D netdev_priv(netdev);
>> +
>> +	adapter->opened =3D true;
>> +
>> +	xsc_set_port_admin_status(adapter, XSC_PORT_UP);
>> +
>> +	return 0;
>> +}
>> +
>> +static int xsc_eth_close(struct net_device *netdev)
>> +{
>> +	struct xsc_adapter *adapter =3D netdev_priv(netdev);
>> +
>> +	adapter->opened =3D false;
>> +
>> +	netif_carrier_off(adapter->netdev);
>> +
>> +	xsc_set_port_admin_status(adapter, XSC_PORT_DOWN);
>> +
>> +	return 0;
>> +}
>> +
>> +static int xsc_eth_set_hw_mtu(struct xsc_core_device *xdev,
>> +			      u16 mtu, u16 rx_buf_sz)
>> +{
>> +	struct xsc_set_mtu_mbox_out out;
>> +	struct xsc_set_mtu_mbox_in in;
>> +	int err;
>> +
>> +	memset(&in, 0, sizeof(struct xsc_set_mtu_mbox_in));
>> +	memset(&out, 0, sizeof(struct xsc_set_mtu_mbox_out));
>> +
>> +	in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_SET_MTU);
>> +	in.mtu =3D cpu_to_be16(mtu);
>> +	in.rx_buf_sz_min =3D cpu_to_be16(rx_buf_sz);
>> +	in.mac_port =3D xdev->mac_port;
>> +
>> +	err =3D xsc_cmd_exec(xdev, &in, sizeof(struct xsc_set_mtu_mbox_in), &o=
ut,
>> +			   sizeof(struct xsc_set_mtu_mbox_out));
>> +	if (err) {
>> +		netdev_err(xsc_dev_to_netdev(xdev),
>> +			   "failed to set hw_mtu=3D%u rx_buf_sz=3D%u, err=3D%d, status=3D%d\=
n",
>> +			   mtu, rx_buf_sz, err, out.hdr.status);
>> +		return err;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +static netdev_tx_t xsc_eth_xmit_stub(struct sk_buff *skb,
>> +				     struct net_device *netdev)
>> +{
>> +	dev_kfree_skb(skb);
>> +	return NETDEV_TX_OK;
>> +}
>> +
>> +static const struct net_device_ops xsc_netdev_ops =3D {
>> +	.ndo_open		=3D xsc_eth_open,
>> +	.ndo_stop		=3D xsc_eth_close,
>> +	.ndo_start_xmit		=3D xsc_eth_xmit_stub,
>> +};
>> +
>> +static void xsc_eth_build_nic_netdev(struct xsc_adapter *adapter)
>> +{
>> +	struct net_device *netdev =3D adapter->netdev;
>> +
>> +	netdev->netdev_ops =3D &xsc_netdev_ops;
>> +
>> +	netdev->min_mtu =3D ETH_DATA_LEN;
>> +	netdev->max_mtu =3D ETH_DATA_LEN;
>> +	netdev->mtu =3D ETH_DATA_LEN;
>> +}
>> +
>> +static int xsc_eth_nic_init(struct xsc_adapter *adapter)
>> +{
>> +	xsc_eth_build_nic_params(adapter);
>> +	xsc_eth_netdev_init(adapter);
>> +	xsc_eth_build_nic_netdev(adapter);
>> +
>> +	return 0;
>> +}
>> +
>> +static int xsc_eth_get_mac(struct xsc_core_device *xdev, u8 *mac)
>> +{
>> +	struct xsc_query_eth_mac_mbox_out *out;
>> +	struct xsc_query_eth_mac_mbox_in in;
>> +	int err;
>> +
>> +	out =3D kzalloc_obj(*out, GFP_KERNEL);
>> +	if (!out)
>> +		return -ENOMEM;
>> +
>> +	memset(&in, 0, sizeof(in));
>> +	in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_QUERY_ETH_MAC);
>> +
>> +	err =3D xsc_cmd_exec(xdev, &in, sizeof(in), out, sizeof(*out));
>> +	if (err || out->hdr.status) {
>> +		netdev_warn(xsc_dev_to_netdev(xdev),
>> +			    "get mac failed! err=3D%d, out.status=3D%u\n",
>> +			    err, out->hdr.status);
>> +		err =3D -ENOEXEC;
>> +		goto exit;
>> +	}
>> +
>> +	ether_addr_copy(mac, out->mac);
>> +	netdev_dbg(xsc_dev_to_netdev(xdev),
>> +		   "get mac %02x:%02x:%02x:%02x:%02x:%02x\n",
>> +		   mac[0], mac[1], mac[2], mac[3], mac[4], mac[5]);
>> +
>> +exit:
>> +	kfree(out);
>> +	return err;
>> +}
>> +
>> +static void xsc_eth_l2_addr_init(struct xsc_adapter *adapter)
>> +{
>> +	struct net_device *netdev =3D adapter->netdev;
>> +	u8 mac[ETH_ALEN] __aligned(2) =3D {0};
>> +	int ret =3D 0;
>> +
>> +	ret =3D xsc_eth_get_mac(adapter->xdev, mac);
>> +	if (ret) {
>> +		netdev_warn(netdev, "get mac failed %d, generate random mac...",
>> +			    ret);
>> +		eth_random_addr(mac);
>> +		netdev->addr_assign_type =3D NET_ADDR_RANDOM;
>> +	} else if (!is_valid_ether_addr(mac)) {
>> +		netdev_warn(netdev, "invalid mac %pM from firmware, generate random m=
ac...\n",
>> +			    mac);
>> +		eth_random_addr(mac);
>> +		netdev->addr_assign_type =3D NET_ADDR_RANDOM;
>> +	} else {
>> +		netdev->addr_assign_type =3D NET_ADDR_PERM;
>> +	}
>> +	eth_hw_addr_set(netdev, mac);
>> +}
>> +
>> +static int xsc_eth_nic_enable(struct xsc_adapter *adapter)
>> +{
>> +	struct xsc_core_device *xdev =3D adapter->xdev;
>> +
>> +	xsc_eth_l2_addr_init(adapter);
>> +
>> +	return xsc_eth_set_hw_mtu(xdev, XSC_SW2HW_MTU(adapter->nic_param.mtu),
>> +				  XSC_SW2HW_RX_PKT_LEN(adapter->nic_param.mtu));
>> +}
>> +
>> +static int xsc_eth_probe(struct auxiliary_device *adev,
>> +			 const struct auxiliary_device_id *adev_id)
>> +{
>> +	struct xsc_adev *xsc_adev =3D container_of(adev, struct xsc_adev, adev=
);
>> +	struct xsc_core_device *xdev =3D xsc_adev->xdev;
>> +	struct xsc_adapter *adapter;
>> +	struct net_device *netdev;
>> +	int err;
>> +
>> +	netdev =3D alloc_etherdev(sizeof(struct xsc_adapter));
>> +	if (!netdev)
>> +		return -ENOMEM;
>> +
>> +	netdev->dev.parent =3D &xdev->pdev->dev;
>> +	adapter =3D netdev_priv(netdev);
>> +	adapter->netdev =3D netdev;
>> +	adapter->pdev =3D xdev->pdev;
>> +	adapter->dev =3D &adapter->pdev->dev;
>> +	adapter->xdev =3D xdev;
>> +	xdev->eth_priv =3D adapter;
>> +
>> +	err =3D xsc_eth_nic_init(adapter);
>> +	if (err) {
>> +		netdev_err(netdev, "xsc_eth_nic_init failed, err=3D%d\n", err);
>> +		goto err_free_netdev;
>> +	}
>> +
>> +	err =3D xsc_eth_nic_enable(adapter);
>> +	if (err) {
>> +		netdev_err(netdev, "xsc_eth_nic_enable failed, err=3D%d\n", err);
>> +		goto err_free_netdev;
>> +	}
>> +
>> +	err =3D register_netdev(netdev);
>> +	if (err) {
>> +		netdev_err(netdev, "register_netdev failed, err=3D%d\n", err);
>> +		goto err_free_netdev;
>> +	}
>> +
>> +	return 0;
>> +
>> +err_free_netdev:
>> +	xdev->eth_priv =3D NULL;
>> +	free_netdev(netdev);
>> +
>> +	return err;
>> +}
>> +
>> +static void xsc_eth_remove(struct auxiliary_device *adev)
>> +{
>> +	struct xsc_adev *xsc_adev =3D container_of(adev, struct xsc_adev, adev=
);
>> +	struct xsc_core_device *xdev =3D xsc_adev->xdev;
>> +	struct xsc_adapter *adapter =3D xdev->eth_priv;
>> +
>> +	unregister_netdev(adapter->netdev);
>> +
>> +	free_netdev(adapter->netdev);
>> +
>> +	xdev->eth_priv =3D NULL;
>> +}
>> +
>> +static const struct auxiliary_device_id xsc_eth_id_table[] =3D {
>> +	{ .name =3D XSC_PCI_DRV_NAME "." XSC_ETH_ADEV_NAME },
>> +	{},
>> +};
>> +MODULE_DEVICE_TABLE(auxiliary, xsc_eth_id_table);
>> +
>> +static struct auxiliary_driver xsc_eth_driver =3D {
>> +	.name =3D "eth",
>> +	.probe =3D xsc_eth_probe,
>> +	.remove =3D xsc_eth_remove,
>> +	.id_table =3D xsc_eth_id_table,
>> +};
>> +module_auxiliary_driver(xsc_eth_driver);
>> +
>> +MODULE_LICENSE("GPL");
>> +MODULE_DESCRIPTION("Yunsilicon XSC ethernet driver");
> [Severity: Low]
> This isn't a bug, but the warning on the xsc_eth_get_mac() failure path
> is missing its trailing newline, unlike the invalid MAC warning in the
> else-if branch right below it. Without the newline the printk record is
> left open, so a later continuation print can get appended to the same
> line in the log.
>
> This is unchanged at the end of the series as well. Could the newline be
> added here?

OK~


Thanks=EF=BC=8C

Xin
