Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818615;
	b=vvWe0D1Hch1u1TWL4+kjOvCcqpNF9g5mwaeDMndSNXAL/CmWHpyUzTWkyi7KQ4PZxHct
	 wfvNGyf4GoJzmBxoaI6XMdiwDjqy94DdkfuYZAuqX1OO7cHjjEaGFu2Rs/FrXXfhA6/M+
	 BvH4rVOSxUwqcAW6gM7yVktI926SEwgpJKI7J+waJPerpTMjX4N8acbHZMK8AAo5xDGGx
	 K+kIQSTvffzh2xvkkE4mIqIj+1PW6GkZusGjyFefo4g9gmMdzg87/jV4L8d2VPbcOsieu
	 fbTkZUkH70bCmkYgPC0Vzreb/ckTNYiA0HvbBZdvB/zDOEVD74AjTlf3JvTmq3SfuyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818615;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8ARS3sPpGFIFbH8wn7J81oZ/wqCdvFusGpmyhSgPpLc=;
	b=XU3j0aAd4ebLnIPPdRwqsiNXS+OCrLLJCN8dQPaTnlV4agzMe2lY39B047/KaeyX6Kdf
	 AB7WBsiZ8NS5q5PMMawCqm/bVpdWD9PiouaXPnkozLK+AO1IYuFrirW7rN3ROsBzDnrVA
	 H/t8vv4mTYg76AlNfYn6ei7T7hRmMFKGEIVkagvf3LUtA1Owk+S7rK8LjHQ0ZFJusddkr
	 WsOF5HlavfrCUGIcWmiPzLT1uHQ5LYiZJNKbQ+Xynydi5vD0TpC4CxVylaT1JMzcFbOSe
	 8z9mmluMRiYrQOpqAbp4pQaaANzdTPeKFgLgSR2Vodl47OEjGm0Eaq0EnnYYXWtZnYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJ2Tayqn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A6C606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJ2Tayqn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EDB51F0092B;
	Wed,  9 Dec 2026 12:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818614;
	bh=8ARS3sPpGFIFbH8wn7J81oZ/wqCdvFusGpmyhSgPpLc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cJ2Tayqn3CS8yNWJHPwjJq5yU7/9J+ZpMrsz1VoXLMRjn040sqGZr2IsP+bJFV58v
	 xbivYhAJJ7afAJd3IXfa9iduuopvoDd1OJoiRI8k9tv/fw1iwLo/mi7Rofa2bd+pvI
	 4Mn15Ee6eddwDbbcd3GpN0GTXCq7SKuoFydLoOWI0XKTIWZ/Qvo+nCgvCcs0mXr7IB
	 thLopGUHXTSzJTvoEwpNMkSRAhS7mHkJK0HjoALvSI6J7f5SnCru/rk6TGNzL5ie1t
	 ArHs9zV1YDWHZWBnN96YUsTqbYGCGwYoT7IXxtX5EfXQ3Ti2rWVdNCr6eXnIVNkYgp
	 OVmdcTJ6dzblg==
Subject:
 Re: [PATCH net] net: phy: air_en8811h: keep CKO enabled on first PHY attach
From: netdev-bot+sashiko@kernel.org
To: czaja52@gmail.com
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, lucienzx159@gmail.com, bjorn@mork.no
Date: Wed, 09 Dec 2026 12:16:53 +0000
Message-ID: <179681861373.3148.15367302710617724617@kernel.org>
In-Reply-To: <20261206-en8811h-cko-v1-1-1b3c7d84c09b@gmail.com>
References: <20261206-en8811h-cko-v1-1-1b3c7d84c09b@gmail.com>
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

Critical: 0 · High: 1 (2) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch leaves the root cause named in its own commit message.
- [Medium] priv->cko_is_enabled is written in only three places:
  an8811hb_clk_save_context(), en8811h_clk_save_context(), and the new…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  builds on it.
- [High] This problem wasn't introduced by this patch, but the patch
  relies on it.

--

net: phy: air_en8811h: keep CKO enabled on first PHY attach

This patch sets priv->cko_is_enabled from the hardware state in
an8811hb_clk_provider_setup() and en8811h_clk_provider_setup(), before
the CKO clock is registered. The aim is that the global
clk_restore_context() called from en8811h_resume() on the first PHY
attach no longer gates CKO, since no clk_save_context() has run yet at
that point.

> diff --git a/drivers/net/phy/air_en8811h.c b/drivers/net/phy/air_en8811h.c
> index 81aa9df08deec..02578f94d6e08 100644
> --- a/drivers/net/phy/air_en8811h.c
> +++ b/drivers/net/phy/air_en8811h.c

[ ... ]

> @@ -1066,6 +1074,12 @@ static int en8811h_clk_provider_setup(struct device *dev, struct clk_hw *hw)
>  	init.num_parents = 0;
>  	hw->init = &init;
>  
> +	/* Start from the hardware state: clk_restore_context() can run
> +	 * on PHY attach before any clk_save_context(), and must not gate
> +	 * CKO then.
> +	 */
> +	priv->cko_is_enabled = en8811h_clk_is_enabled(hw);

[Severity: High]
Does this fix the root cause the commit message describes? The changelog
says:

  Since the restore walks every registered clock, attaching one PHY gates
  CKO on all EN8811H and AN8811HB in the system.

However, en8811h_resume() and en8811h_suspend() still call the
system-wide helpers:

drivers/net/phy/air_en8811h.c:en8811h_resume() {
	clk_restore_context();

	return genphy_resume(phydev);
}

drivers/net/phy/air_en8811h.c:en8811h_suspend() {
	clk_save_context();

	return genphy_suspend(phydev);
}

clk_restore_context() walks clk_root_list and clk_orphan_list and runs
every provider's .restore_context through clk_core_restore_context().
So on the first attach:

phy_attach_direct()
  phy_resume()
    en8811h_resume()
      clk_restore_context()
        clk_core_restore_context() on every root and orphan clock

every other clock provider in the system still gets a restore with no
earlier save. Other drivers implement .restore_context too. For example,
clk_divider_restore_context() in drivers/clk/ti/divider.c writes the
saved value into the hardware divider register:

	val |= divider->context << divider->shift;
	ti_clk_ll_ops->clk_writel(val, &divider->reg);

Without an earlier clk_divider_save_context(), that value was never read
from hardware.

Every later ifdown/ifup of any EN8811H or AN8811HB port also saves and
replays the whole SoC clock tree, along with every other PHY's CKO
state.

Would it be better to drop the global clk_save_context() and
clk_restore_context() calls and save/restore only this instance's
&priv->hw, together with the initial value set here?

[Severity: Medium]
Can this probe-time value go stale before the first restore?
cko_is_enabled is written only here and in the save_context ops. The
enable op turns CKO on in hardware without updating it:

static int en8811h_clk_enable(struct clk_hw *hw)
{
	...
	return air_phy_buckpbus_reg_modify(phydev, EN8811H_CLK_CGM,
					   EN8811H_CLK_CGM_CKO,
					   EN8811H_CLK_CGM_CKO);
}

The restore op gates CKO based only on the cached value and ignores the
framework's enable_count:

static void en8811h_clk_restore_context(struct clk_hw *hw)
{
	...
	if (!priv->cko_is_enabled)
		en8811h_clk_disable(hw);
}

If CKO can be off in hardware at probe time, the value set here is 0. A
DT consumer of the exported clock could then call clk_prepare_enable()
before the netdev is opened. The first attach, via
phy_attach_direct()->phy_resume()->en8811h_resume()->clk_restore_context(),
would then gate CKO while the clock framework still counts it as
enabled. That seems to contradict "a restore without a prior save keeps
CKO as it is".

A similar sequence can happen after a save:

  consumer clk_disable_unprepare()  -> en8811h_clk_disable()
  any port down -> en8811h_suspend() -> cko_is_enabled = 0
  consumer clk_prepare_enable()     -> en8811h_clk_enable()
  any port up   -> en8811h_resume()  -> en8811h_clk_disable()

In both cases the chip fed by CKO loses its reference clock while the
framework reports the clock as enabled. The same applies to
an8811hb_clk_enable(), an8811hb_clk_restore_context() and the value set
in an8811hb_clk_provider_setup().

> +
>  	ret = devm_clk_hw_register(dev, hw);
>  	if (ret)
>  		return ret;

[Severity: High]
This isn't a bug introduced by this patch, but the clk_ops this change
builds on do sleeping MDIO accesses. en8811h_clk_enable(),
en8811h_clk_disable() and en8811h_clk_is_enabled(), and the an8811hb
versions, go through air_phy_buckpbus_reg_modify() and
air_phy_buckpbus_reg_read(). Those call phy_select_page(), which takes
the MDIO bus mutex.

include/linux/clk-provider.h documents .enable and .disable as "Called
with enable_lock held. This function must not sleep.", and says
.is_enabled must not sleep. The framework calls them under enable_lock,
a spinlock taken with IRQs disabled:

clk_prepare_enable()
  clk_enable()
    clk_core_enable_lock()
      clk_enable_lock()            <- spin_lock_irqsave
        clk_core_enable()
          en8811h_clk_enable()
            air_phy_buckpbus_reg_modify()
              phy_select_page()    <- takes the MDIO bus mutex

clk_disable_unused_subtree() also calls .is_enabled and .disable under
enable_lock at late_initcall_sync, if the PHY has probed by then.

A DT consumer using CKO to clock another chip is exactly the board
setup this patch targets. Can that consumer's clk_prepare_enable() end
up sleeping in atomic context here?

Also, en8811h_clk_provider_setup() registers the clock with:

	init.flags = 0;

Without CLK_IGNORE_UNUSED, clk_disable_unused() can gate a CKO that no
consumer has claimed, while the cko_is_enabled value set at probe stays
1. Does that work against the goal of keeping CKO as the firmware left
it?

[Severity: High]
This is a pre-existing issue, but en8811h_suspend() and en8811h_resume()
call clk_save_context() and clk_restore_context() from ordinary process
context. Those functions walk clk_root_list, clk_orphan_list and each
core->children list with plain hlist_for_each_entry(), and take neither
prepare_lock nor enable_lock:

drivers/clk/clk.c:clk_core_restore_context() {
	if (core->ops && core->ops->restore_context)
		core->ops->restore_context(core->hw);

	hlist_for_each_entry(child, &core->children, child_node)
		clk_core_restore_context(child);
}

Their documentation says they run "deep within the suspend code". Here
they run on every PHY suspend/resume (ifdown/ifup and
phy_attach_direct()), while other parts of the clock framework change
the lists under their own locks.

For example, clk_reparent(), reached from clk_set_parent() or from
orphan adoption when a new provider registers, does
hlist_del(&core->child_node). That poisons ->next, and the unlocked
walker can follow it. clk_unregister() of another provider frees
clk_core objects the walker may be using.

Suppose another EN8811H or AN8811HB is unbound while this PHY's resume
is inside that PHY's restore_context, which sleeps on MDIO I/O. Could
the walker then use the freed devm priv and clk_core?

Two PHYs suspending and resuming at the same time would also read and
write every instance's cko_is_enabled with no common lock.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206-en8811h-cko-v1-1-1b3c7d84c09b%40gmail.com
