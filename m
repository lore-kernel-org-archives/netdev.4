Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788789;
	b=GHpXvWRmGXtkp1d+pXwWoQ2yRoRnuy/3vjrxT1b3vaTK4ESMxuXx6/KuEQMmHYcbPczY
	 qGDr1Vyxc88CKXDPi4CYS42UD8LCEAvniFZiX73kwcKKaCJs6pmznGfT76MXozZIvvbkf
	 48BP2aqSfGCU4nsT6PWBTPP5+DMFK+gm5AcfyqfUKdBoRBCaErHWoNvEDMsBazG9YMGmj
	 643oeNGDf3qN6qondryGl7gpnqtM4APZ+ddhY1/aBolvOOwkH5CObscrACU8G/oGJfOAT
	 IgEmcThHbuYtiNB3O77FOLMazfa2umWMzxn+atedZTZ0kQFL+tAXMNQJAjVX34jLagw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ajbury5b3NwQKPnAF4VciRyo6vtffJAmJtTMI/YKzZI=;
	b=u0SZwViOeQ6NT8oFSZXF72eOGsXXiieNQqNacDQ5zst74vFegfCiwVar5L1gsOUne0G4
	 0m4eK2PpGV1iA3jGVdsEYtS7CeP4SyKK+2LwSBv/Y36oJ6g7nQLQgkWLFrRaDtDqwqCnZ
	 cpMc43fqqJigCD2BydQfTv+k9TPyVuH1PgXHgsdEN+bKM7UV6m1tEYltmexkk22kO1Pzl
	 CqpSW4lQ9ynCqRPnOSeSmV8+x3uyXBHrgPp75/1mKczdCCouU71rUaX9s7859/W8PnqZD
	 RehcejgtfCROcqaHzU/OcEAEm2bx/tkZAKHI1qJWYxABswFLEssS38q2UlIFY0wX3sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Al/gMHcu";
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AF8606A688
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79AF8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Al/gMHcu
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so105029685a.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788788; x=1797393588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ajbury5b3NwQKPnAF4VciRyo6vtffJAmJtTMI/YKzZI=;
        b=Al/gMHcuSOoNTKOqlOU8alIBkCeGSOkND0dILSR4q3lBYpkCqBHl1Iw3e4DLF7YAO9
         yAYI6la7XCGuixYRfqqfMZUJfsMfACE+2i0TGo5wF6pDqivYeJ+hQ9L5q/uIn/za3zTv
         WNRAPJi9CmUNmts1m35OBIOZCCPWlFJxzhzIL9grj7XnfkVq1YMWfSWrbjpnDLMKCYan
         q0Drr8VzapeCE6xjf9m4WbrfhxKXtjcDPf6WXeN81d8+uVJHuGh/cj2Q4ow5YVyeGaM5
         REEDj6sfi1MAhmviVyh03vhN08i3p2r0VDmAzl5PiZaevN28VZOQ5g4RqvZi8ba0i2rT
         SafA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788788; x=1797393588;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ajbury5b3NwQKPnAF4VciRyo6vtffJAmJtTMI/YKzZI=;
        b=EJEunk6x2pjm0XBz9Ef/yE34WiDe8uR+AVis6XqbJuCrDvub826gNYtAPtJZud/1Hd
         PUVYB0+50FXTgCjpUf4WS2ocbY0i47lMulhmzVJ2DqNF3xgSZYHiac18TOQIdwRuKhHo
         81m+k7pIAdls7H4DpEPTrf3beUOPw272DgIzhFiKNz6vCcEXNjT6LTxJqd/TRRP8vUX3
         cHrhCLWevdyGkvwKCgM7Z2KUzukneQ+7LOS6FeBOBO9Wsg5+czaYvugzNUn/4Eiv5qzR
         Cd3s4LAFp9Hyze2ovKVbOTf43n+bPSz3bivxZyX544YzY2Acxp/ti/rf+pwdxn/ydy2V
         CKig==
X-Forwarded-Encrypted: i=1; AL+hErEf/h+L4DOr1txJJ0r6h2jqggM0J9FzRgVCnCeML4iC1vE7HjnMO33JwAlXyn3eDlIhW+QF1dc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9y+IS6whHwhADTwIRG2BsiS+7+last+0VpWJV4M2EtDsZoQ8FL
	2YIUQLzm7bWk/ufsCNDW7epgYw8WSHIdEU2GRkzbS4qXsQ0DAV2Y60fI6dRxVdWdVaGNHXb9yoi
	tIlRwLoHR6Q==
X-Received: from qkkp5.prod.google.com ([2002:a05:620a:1125:b0:94a:746c:2766])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:6f0e:b0:94a:934:6e87
 with SMTP id af79cd13be357-94ac2f85daamr251916785a.50.1796788787724; Tue, 08
 Dec 2026 19:59:47 -0800 (PST)
Date: Tue, 08 Dec 2026 22:59:46 -0500
In-Reply-To: <179632710033.3146.5432425460925812356@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202194338.3593396-1-tariqt@nvidia.com> <179632710033.3146.5432425460925812356@kernel.org>
Message-ID: <willemb.e1bd7d63aeaa@google.com>
Subject: Re: [PATCH net] net/mlx5: Serialize command interface flush
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	willemb@google.com, gal@nvidia.com, leon@kernel.org, 
	linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com, 
	saeedm@nvidia.com, shayd@nvidia.com, udar@nvidia.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The patch only partly closes the permit-splitting deadlock it
>   targets.
>=20
> --
>=20
> net/mlx5: Serialize command interface flush
>=20
> This commit adds a mutex, cmd->flush_lock, around mlx5_cmd_flush(). Two
> concurrent flushes can split the cmd->vars.sem permits and spin forever,
> and the mutex prevents that. The scenario given is the fatal health work
> calling enter_error_state() without intf_state_mutex while the PCI error
> handler enters error state.
>=20
> > diff --git a/drivers/net/ethernet/mellanox/mlx5/core/cmd.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/cmd.c
> > index 84583dc5eb1c0..4874c81b642a8 100644
> > --- a/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
> > +++ b/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
> > @@ -1876,6 +1876,7 @@ void mlx5_cmd_flush(struct mlx5_core_dev *dev)
> >  	struct mlx5_cmd *cmd =3D &dev->cmd;
> >  	int i;
> > =20
> > +	mutex_lock(&cmd->flush_lock);
> >  	for (i =3D 0; i < cmd->vars.max_reg_cmds; i++) {
> >  		while (down_trylock(&cmd->vars.sem)) {
> >  			mlx5_cmd_trigger_completions(dev);
>=20
> [Severity: High]
> Does this cover every function that collects all the permits?
>=20
> Two other functions in cmd.c also take every cmd->vars.sem permit one at =
a
> time, and they do not take flush_lock:
>=20
> drivers/net/ethernet/mellanox/mlx5/core/cmd.c:mlx5_cmd_allowed_opcode() {
>     ...
> 	for (i =3D 0; i < cmd->vars.max_reg_cmds; i++)
> 		down(&cmd->vars.sem);
> 	down(&cmd->vars.pages_sem);
>     ...
> }
>=20
> mlx5_cmd_change_mod() has the same loop. It is reached through
> mlx5_cmd_use_events() and mlx5_cmd_use_polling().
>=20
> If one of these runs at the same time as mlx5_cmd_flush(), the two can
> still split the max_reg_cmds permits. The collector would then sleep in
> down() forever.
>=20
> mlx5_cmd_flush() would spin in its down_trylock() loop. Calling
> mlx5_cmd_trigger_completions() there would not help. No regular command
> slot can be allocated while the two collectors hold every permit, so
> ~bitmask & MLX5_CMD_MASK is 0 and nothing is completed.
>=20
> This looks reachable in the scenario from the commit message. The fatal
> health work drops intf_state_mutex before it flushes:
>=20
> mlx5_fw_fatal_reporter_err_work()
>     mutex_unlock(&dev->intf_state_mutex);
>     enter_error_state(dev, false);
>         mlx5_cmd_flush()
>=20
> mlx5_pci_err_detected() calls mlx5_unload_one() before
> mlx5_drain_health_wq():
>=20
> mlx5_pci_err_detected()
>     mlx5_enter_error_state(dev, false);
>     mlx5_error_sw_reset(dev);
>     mlx5_unload_one(dev, false);
>     mlx5_drain_health_wq(dev);
>=20
> The unload path reaches both collectors:
>=20
> mlx5_unload_one()->mlx5_unload()->mlx5_eq_table_destroy()->destroy_async_=
eqs()
>     mlx5_cmd_allowed_opcode(dev, MLX5_CMD_OP_DESTROY_EQ);
>     mlx5_cmd_use_polling(dev);
>         mlx5_cmd_change_mod()
>=20
> create_async_eqs() on the load path calls mlx5_cmd_allowed_opcode() and
> mlx5_cmd_use_events() in the same way.
>=20
> If this happens, the PCI error handler or the load/unload thread sleeps
> forever in an uninterruptible down() while holding devl_lock and
> intf_state_mutex. The health kworker keeps spinning in mlx5_cmd_flush().
>=20
> Should mlx5_cmd_allowed_opcode() and mlx5_cmd_change_mod() take the same
> mutex? If so, a more general name than flush_lock would fit better. The
> comment in struct mlx5_cmd in include/linux/mlx5/driver.h ("serialize
> command interface flush") would need updating as well.
>=20
> >  			cond_resched();
>=20

Please respond to this report
