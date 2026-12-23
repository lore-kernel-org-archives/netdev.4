Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990399;
	b=2RK/WjKLQvHCJLYYY1ehiYM3aUu6B1YjG6dn8MhXOZzU8YAcBjZEGrpIX81V1SVoMpht
	 nVXYTPR+N5/c3tMa2OatTDRNs4M5dp/L0tZlLfoHkINFLgwTNGK9JOfIEsFVoKEgAFXoK
	 XY+i/Nqru9ooKFhE7tK483LewpVOy4+sJUshD7VU9iZxNoQFmZKE1g65CLCjvwxkSqSSx
	 dpMdFhgkYg9kiAhJMlePaNZKx01ba/Yi4TIVYj3YUJKiR3t0HM+BiGzi9b9lzo+F1AE8t
	 9Vn5NmgSjoAt1y/QLUADq8vYpkmxDl11NIuiP1hPJurQ020sndc0xXlWByqbEN/FRhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990399;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HYwTLTWUCS7To1TpUiqo+NOEzVJ/QgY/v6evX4IyicA=;
	b=qDvQo8rRP0LJjImYdeJm/971vB7giEAIJlRjMPrGZiEW8VqqDW+Mw5Fo7Jlu5822TT8c
	 wrJ3Sjd+Rc2b1bOtEScGX/eoVPetrmL2s6WlDJfrdeucU41t8Eb2D1bJ8CwP6hd/nBTGa
	 pBGrX7kGrN/5mPl7tZOVvQrFWhU4wYZA0cRUiFWDmKNakcs9aCqs8pa4Da1GML1KT+ewx
	 OcWeRj1Hfe4kSe9lqpGj0dNv8XqtmpTN29Hqg7cdQh6U40XaikcguNJMIxkhKYqMkVL23
	 CUOFQXKGIKHN0Ah8d3GRhvltmxlxWlQEIjtedhCPuI34EFb+uV8pe01yC0b+ecfjdSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1gmEqPv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBF8606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 01:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1gmEqPv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114FB1F000D9;
	Wed, 23 Dec 2026 01:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990398;
	bh=HYwTLTWUCS7To1TpUiqo+NOEzVJ/QgY/v6evX4IyicA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=e1gmEqPvCR6Ef5gv3kUDaRyUKoWxm7SY+zwnup5iwgXjaX3CI+7OU6aEKgYBYhUR/
	 KOx+vPBLiW8o4TmdHoIGn7BR9ZjQmnrXMPBpwg0sI4bVKgbbWE22ajn+GIGgPXDQHq
	 P0fv/ILQw27EiDw9WPg+AF8wUjgWJ4Sai4YJC+M2Nf4H0D6dVe8HWBKmNhfOJmEnIW
	 dxdjro9V9m5OSf4oMi2BwmuBbLXhi50aLnLejfc/kNp0l+REQCLls8l0pp0EKT1T1P
	 u/GyNu2zAINl5dxdY/G9gZy/6WA3vAUwe7xtTCpm5xkmr4ea6AyupFIhBgPCQ3d83v
	 1dqKpSvbB1gXg==
Subject:
 Re: [PATCH net] qlcnic: don't sleep under RCU in qlcnic_restore_indev_addr()
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: shshaikh@marvell.com, manishc@marvell.com, GR-Linux-NIC-Dev@marvell.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
Date: Wed, 23 Dec 2026 01:46:37 +0000
Message-ID: <179799039758.179043.12464490910363574127@kernel.org>
In-Reply-To: <20261218164757.3544212-1-sashal@kernel.org>
References: <20261218164757.3544212-1-sashal@kernel.org>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch adds a use-after-free race on the IPv4 address lists
  of VLAN devices.
- [Low] The commit message presents the sleep-under-RCU bug as specific
  to SR-IOV VFs ("On an SR-IOV VF this ends up in…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the AER slot-
  reset path for 82xx adapters deadlocks on RTNL.

--

qlcnic: don't sleep under RCU in qlcnic_restore_indev_addr()

This commit shrinks the RCU read-side section in
qlcnic_restore_indev_addr() so that it covers only the VLAN device lookup.
It takes a netdev reference to keep the VLAN device alive while
qlcnic_config_indev_addr() programs its addresses. The goal is to stop the
SR-IOV VF mailbox path from sleeping under rcu_read_lock().

> qlcnic_restore_indev_addr() holds rcu_read_lock() while it configures
> the IPv4 addresses of the VLAN devices. On an SR-IOV VF this ends up in
> qlcnic_sriov_send_bc_cmd(), which takes a mutex and waits for the PF to
> reply, so the task sleeps inside an RCU read-side critical section, for
> example on "ip link set <vf> down" with an addressed VLAN on top.

[Severity: Low]
Is the sleep really limited to VFs?

The 83xx PF ops and the VF ops both use qlcnic_83xx_config_ipaddr() as
their config_ipaddr. It calls qlcnic_issue_cmd() with cmd.type still zero
from the memset in qlcnic_83xx_alloc_mbx_args(). Zero is
QLC_83XX_MBX_CMD_WAIT, so on a PF qlcnic_83xx_issue_cmd() sleeps as well:

	case QLC_83XX_MBX_CMD_WAIT:
		if (!wait_for_completion_timeout(&cmd->completion, timeout)) {

That means any 83xx/84xx physical function with an addressed VLAN also
slept under rcu_read_lock() on down, up, reset or resume. The code change
covers PFs too, because it modifies the shared function.

Could the commit message also mention the PF case? The testing only
exercised the stand-in VF harness, so the PF path was not run.

> diff --git a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
> index 23ae76ca81dbe..b455459226d08 100644
> --- a/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
> +++ b/drivers/net/ethernet/qlogic/qlcnic/qlcnic_main.c
> @@ -4082,19 +4082,22 @@ qlcnic_config_indev_addr(struct qlcnic_adapter *adapter,
>  void qlcnic_restore_indev_addr(struct net_device *netdev, unsigned long event)
>  {
>  	struct qlcnic_adapter *adapter = netdev_priv(netdev);
> +	netdevice_tracker tracker;
>  	struct net_device *dev;
>  	u16 vid;
>  
>  	qlcnic_config_indev_addr(adapter, netdev, event);
>  
> -	rcu_read_lock();
>  	for_each_set_bit(vid, adapter->vlans, VLAN_N_VID) {
> +		rcu_read_lock();
>  		dev = __vlan_find_dev_deep_rcu(netdev, htons(ETH_P_8021Q), vid);
> +		netdev_hold(dev, &tracker, GFP_ATOMIC);
> +		rcu_read_unlock();
>  		if (!dev)
>  			continue;
>  		qlcnic_config_indev_addr(adapter, dev, event);

[Severity: High]
With rcu_read_unlock() moved up, is the walk of the VLAN device's ifa_list
in qlcnic_config_indev_addr() still protected for callers that don't hold
RTNL?

qlcnic_config_indev_addr() walks the list with an RTNL-only accessor:

#define in_dev_for_each_ifa_rtnl(ifa, in_dev)			\
	for (ifa = rtnl_dereference((in_dev)->ifa_list); ifa;	\
	     ifa = rtnl_dereference(ifa->ifa_next))

inet_free_ifa() frees in_ifaddr entries through call_rcu_hurry().
netdev_hold() keeps the VLAN net_device alive and in_dev_get() pins the
in_device, but neither one pins the individual in_ifaddr entries.

Several callers run qlcnic_restore_indev_addr() after qlcnic_up() has
already dropped RTNL:

qlcnic_up() {
	rtnl_lock();
	if (netif_running(netdev))
		err = __qlcnic_up(adapter, netdev);
	rtnl_unlock();
	...
}

These callers are qlcnic_attach_work(), qlcnic_83xx_idc_attach_driver(),
qlcnic_sriov_vf_attach(), qlcnic_sriov_vf_resume() and
qlcnic_82xx_resume().

Can this sequence happen?

recovery worker (no RTNL, no RCU)      ip addr del on the VLAN
qlcnic_config_indev_addr(vlan_dev)
  ifa = A
  qlcnic_config_ipaddr()
    sleeps waiting for mailbox reply
                                       __inet_del_ifa() (under RTNL)
                                         inet_free_ifa(A)
                                           call_rcu_hurry()
                                       grace period ends, A is freed
  reads A->ifa_next / A->ifa_address

Before this patch, the outer rcu_read_lock() was the only thing keeping
the VLAN ifa entries alive on these paths. The mailbox sleep the patch is
working around is what makes the window wide here.

On 82xx, config_ipaddr doesn't sleep, so the old RCU section fully
protected the walk. For those adapters this looks like a plain
regression.

The walk of the main netdev's ifa list on these paths was already
unprotected before this patch.

Would it work better to take RTNL around qlcnic_restore_indev_addr() in
the non-RTNL callers? Another option is to copy the addresses under RCU
and program them after rcu_read_unlock().

> +		netdev_put(dev, &tracker);
>  	}
> -	rcu_read_unlock();
>  }

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. While
checking the RTNL context of the callers of qlcnic_restore_indev_addr(),
it looked like the 82xx AER slot-reset path can deadlock on RTNL:

qlcnic_82xx_io_slot_reset() {
	...
	rtnl_lock();
	res = qlcnic_attach_func(pdev) ? PCI_ERS_RESULT_DISCONNECT :
					 PCI_ERS_RESULT_RECOVERED;
	rtnl_unlock();
	...
}

qlcnic_attach_func() {
	...
		err = qlcnic_up(adapter, netdev);
		if (err)
			goto done;

		qlcnic_restore_indev_addr(netdev, NETDEV_UP);
	...
}

qlcnic_up() then calls rtnl_lock() again.

If the netdev is running and qlcnic_attach() succeeds, does the AER
recovery thread block on itself while holding RTNL? That would leave
every other rtnl_lock() user stuck as well.

The rtnl_lock() around qlcnic_attach_func() in io_slot_reset appears to
have come in with commit 50d65d78897ff9. qlcnic_up() has always taken
RTNL itself.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218164757.3544212-1-sashal%40kernel.org
