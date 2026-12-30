Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671688;
	b=xU5MF3Vz6YaHCfHBKcjVYGpZPiOYGESAxDw7oK3B6UxzlSxloVx9Xr4qwyfPA3Ne3PI7
	 z9kKJZ2LuSPL8DHwp3G+NV4jD8X3DR+VtXoF61dTEAaUTqgbK//vHhwLGyPBtn9BRxNaO
	 uKJqtiaDXLTbqiLPN/9vm9/8IVmZ+f85HEdIxt8occ6o3Ve4Qje3xThwxtH5BL68WWzbu
	 C6hGyTmWRoPEqdUp2mvzSTWNBbwsbAxYkHxsT4iVaJEnLiagHpyKKnJ2hkyvcUtmoG5GY
	 6f94RsS2TxFMdm706bCh8f/8OENyTeabJf3BdS/0cwRh3Ufe5huTh+Stn/usOrAka5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671688;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kVAysMQRj7cER1fKmUVbJRUgEMLprzDtUaCboqyRl2E=;
	b=3Mc/i3TyID5EiLpraMp4veVsvlMZkgIuRdkJ5imkZvQ4c5d6r623P9b/Ludm/e2AjrDW
	 73Kz32iYMJHc06IQJsaTMCFeScDKs5H88NniWGMKmIWDuVjh24/pfFm80inqtIKP5/wn1
	 HUEcRGfhkxmJw2mphra7ibbWLvutQU8SgbG2NgZy8r6ASFnsRqDtGLqePSRQ7qchef6Av
	 szXav2V7ahzTHT8rp7gJUUHuuGIBIPzsv4PXUAwCSmsJBLbWXI/UGnOZSZfKP+zdbCczn
	 WVdiucJ5fFxBnQ6rBU1uLYUtlgz/oTiDzCIRS3j+26QNXdXJY86ViiiDbOy9wYv9U1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMZgHZF+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC034606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMZgHZF+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED621F000DA;
	Wed, 30 Dec 2026 23:01:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798671688;
	bh=kVAysMQRj7cER1fKmUVbJRUgEMLprzDtUaCboqyRl2E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aMZgHZF+nyzXlc8XFGNb6zEY7vg78nJ5NV+6S4jHdnerFLP02tuOMvGZBrj+mA9iD
	 jL0tSVXlOu2gtXNYNusEdzZH1Inlf83s8zT3cuAKqfZ/vLKInlvtamFNpMVeDRxFhP
	 K3dwacH01FyIGawkyYcAjPJLNj7/jNXtRoae8JZHI9lSwmc8+yvQO1jR8z/YZ9yR6h
	 5wcm9nPJ3IbSoRMAtS2LmJnBKXmk7b4J+Rxgwv/UX3dbdOdC+YSxlxYuqi6uOUPzy9
	 u1XUoAj71OH1lB9Ii2W36XRgvLDJljTRJMs2SGp0XI1rMHnVUmEOJ+7PB0XnVoajK+
	 /N41xmumxr2Og==
Subject: Re: [PATCH net] net: dsa: keep hw-tc-offload on while a port has
 rules in hardware
From: netdev-bot+sashiko@kernel.org
To: github@couchlock.de
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, linux@armlinux.org.uk, jiri@resnulli.us,
 netdev@vger.kernel.org
Date: Wed, 30 Dec 2026 23:01:26 +0000
Message-ID: <179867168694.2435140.5214179759533695280@kernel.org>
In-Reply-To: <20261228-offload-off-v1-1-034ee45b9919@couchlock.de>
References: <20261228-offload-off-v1-1-034ee45b9919@couchlock.de>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 3 (1) · Medium: 5 (1) · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] dsa_user_add_cls_flower() erases the cookie whenever
  ds->ops->cls_flower_add() returns an error, assuming a failed add…
- [High] The emptiness check in dsa_user_set_features() is not atomic
  with the tc_can_offload() check and rule insertion in the flow block…
- [High] The WARN_ON_ONCE() in nft_flow_rule_offload_abort(), which the
  changelog gives as the reason for refusing the feature change, can…
- [Medium] dsa_user_del_cls_flower() erases the cookie before calling
  ds->ops->cls_flower_del() and does not restore it when the driver…
- [Medium] Cookies stored by dsa_user_add_cls_flower() are removed only
  by a later FLOW_CLS_DESTROY or at port destruction, and nf_tables has…
- [Medium] dsa_user_set_features() returns -EBUSY for the complete
  feature set when only NETIF_F_HW_TC has to be refused.
- [Medium] dsa_user_add_cls_flower() ignores the previous entry returned
  by xa_store() and erases the cookie on any driver error.
- [Medium] net: dsa: indexing XArray by raw kernel pointers causes deep
  tree churn
- [Low] The permanent changelog describes the fix as 'Refuse to turn the
  feature off while the port has rules in hardware' and mentions no side…
- [Low] The new error message in dsa_user_set_features() calls the
  feature 'hw_tc_offload'.
- [Low] dsa_user_set_features() uses xa_empty() to decide that no flower
  rules exist, but xa_empty() only tests xa_head == NULL.
- [Low] dsa_user_create() initialises both flower_rules xarrays, but its
  error path frees the netdevice without xa_destroy().

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the global
  dsa_user_block_cb_list is modified without a common lock.
- [Medium] This problem wasn't introduced by this patch, but the same
  kind of stranded hardware state remains for offloaded qdiscs on DSA…

--

net: dsa: keep hw-tc-offload on while a port has rules in hardware

This commit adds an ndo_set_features callback to DSA user ports that refuses
to turn hw-tc-offload off while the port has matchall or flower rules in
hardware. Flower rule cookies are now tracked in two per-port xarrays, one
for egress and one for ingress. The aim is to avoid rules being left behind
in the switch when they are deleted after the feature was turned off.

> Refuse to turn the feature off while the port has rules in hardware, as
> mlxsw, mlx5, i40e and others do. The rules have to be deleted first; the
> kernel log says so. DSA knows the matchall rules of a port already. Store
> the cookies of the flower rules as well, in an xarray, as that has its own
> lock and nft calls in without the rtnl lock.

[ ... ]

> ---

[ ... ]

> Things to know. The first two are the same with the other drivers that
> refuse:
> - The request stays in wanted_features. ethtool over netlink does nothing
>   when the same one comes again, so after the rules are gone the feature
>   has to be turned on and then off. Until then a change of another feature
>   of the port fails as well.
> - nft adds a rule without the rtnl lock. One that is added at the very
>   moment the feature is turned off can still end up in the hardware with
>   the feature off.
> - Offloaded qdiscs (TBF, ETS, RED) check the feature in the same way and
>   are not covered here.

[Severity: Low]
This isn't a bug, but could these three points move into the commit message
body?

They are below the --- separator, so they will not reach git history. The
permanent changelog only says "Refuse to turn the feature off while the port
has rules in hardware" and mentions neither the side effect of the -EBUSY
return in dsa_user_set_features() on other features, nor the nft window, nor
the uncovered qdiscs.

> diff --git a/net/dsa/user.c b/net/dsa/user.c
> index d4c855271e9ca..9a2156313b930 100644
> --- a/net/dsa/user.c
> +++ b/net/dsa/user.c
> @@ -1593,13 +1593,24 @@ static int dsa_user_add_cls_flower(struct net_device *dev,

[ ... ]

> -	return ds->ops->cls_flower_add(ds, port, cls, ingress);
> +	err = xa_err(xa_store(&p->flower_rules[ingress], cls->cookie,
> +			      xa_mk_value(0), GFP_KERNEL));
> +	if (err)
> +		return err;

[Severity: Medium]
Is an xarray a good fit when the index is a raw kernel pointer?

The cookie passed to xa_store() in dsa_user_add_cls_flower() is the
address of the struct cls_fl_filter for tc, or of the struct nft_rule
for nf_tables. Documentation/core-api/xarray.rst says:

	The XArray implementation is efficient when the indices used are
	densely clustered; hashing the object and using the hash as the
	index will not perform well.

On 64-bit the top bits of such an address are set, so xas_expand() sizes
the tree for the full index range and xas_create() allocates one xa_node
per level. That is 11 nodes of 576 bytes, about 6.3 KB, for the first
rule in each array, and 16 levels with CONFIG_BASE_SMALL=y.

A leaf node covers only 64 consecutive index values, which is 64 bytes
of address space here. Two filters practically never share a leaf, so
each further rule typically costs another one or two nodes to record a
single cookie. With a shared tc block this is repeated for every port,
and many DSA switches are small embedded systems.

The store also happens before ds->ops->cls_flower_add() is called. A tc
flower rule without skip_sw or skip_hw that the driver rejects still
allocates these nodes, and xa_erase() then frees them again through
call_rcu(). If the array was empty, that is the whole 11-level path for
each rejected rule.

Would an rhashtable keyed by cls->cookie, or another small hash table,
suit this better? It would still need locking that works for nf_tables,
which calls in without the rtnl lock.

Could the allocation for rejected rules be avoided as well? Inserting
only after the driver has accepted the rule would do that, but a failed
insert would then have to remove the rule from the hardware again. Which
order do you prefer?

[Severity: Medium]
Can a cookie stored here in dsa_user_add_cls_flower() outlive its rule and
make dsa_user_set_features() return -EBUSY for the rest of the port's life?

The cookie is only removed by a later FLOW_CLS_DESTROY or when the port is
destroyed, and nf_tables has paths that free an offloaded rule without
sending that command.

One case is an existing netdev chain with "flags offload" bound to two DSA
ports, where one port refuses rules, for example because its hw-tc-offload is
off. When a rule is added in a later transaction, nft_setup_cb_call() in
net/netfilter/nf_tables_offload.c stops at the first error:

	list_for_each_entry(block_cb, cb_list, list) {
		err = block_cb->cb(type, type_data, block_cb->cb_priv);
		if (err < 0)
			return err;
	}

If the accepting port was called first, it keeps the rule and the cookie.
nft_flow_rule_offload_abort() then uses
list_for_each_entry_continue_reverse(), which starts before the failing
transaction, so no FLOW_CLS_DESTROY is sent before the rule is freed.

Another case is the owner of an owner-flagged table closing its netlink
socket. __nft_release_table() in net/netfilter/nf_tables_api.c frees the
rules without any offload destroy or unbind.

The missing destroy and the leftover hardware rule are older nf_tables
behavior, but the lasting refusal is new here. With no rule left that could
be deleted, how would hw-tc-offload be turned off on such a port?

> +
> +	err = ds->ops->cls_flower_add(ds, port, cls, ingress);
> +	if (err)
> +		xa_erase(&p->flower_rules[ingress], cls->cookie);

[Severity: High]
Is it safe for dsa_user_add_cls_flower() to assume that a failed
cls_flower_add() leaves nothing behind in the driver?

Some in-tree drivers return an error with state still in place:

sja1105_cls_flower_add()
  FLOW_ACTION_POLICE: sja1105_flower_policer() uploads a policer
  next action is unsupported: returns -EOPNOTSUPP, policer stays

ksz9477_cls_flower_add()
  ksz9477_flower_parse_key() adds ACL entries under the cookie
  ksz9477_flower_parse_action() fails: returns, entries stay and are
  programmed by the next ksz9477_acl_write_list()

felix_cls_flower_add()
  ocelot_cls_flower_replace() installs the filter
  felix_update_trapping_destinations() fails: returns, filter stays

For a filter without skip_sw, __tc_setup_cb_call() ignores the callback
error, so tc keeps the filter in software and relies on the later
FLOW_CLS_DESTROY to clean up the driver.

As an example, take an sja1105 port and a flower filter without skip_sw that
matches the broadcast destination MAC, with a police action (conform pipe,
exceed drop) followed by a mirred egress mirror action. The add fails after
the policer was uploaded, and the cookie is erased here.

"ethtool -K <port> hw-tc-offload off" is then accepted, and deleting the
filter ends in this check in dsa_user_setup_tc_block_cb():

	if (!tc_can_offload(dev))
		return -EOPNOTSUPP;

Doesn't the policer then stay active in the switch with nothing in tc showing
why, which is the symptom described in the changelog?

The missing driver rollback is older, but the new tracking relies on it.
Would it work to call cls_flower_del() for the cookie when the add fails, or
to make the drivers validate first or roll back?

[Severity: Medium]
What happens in dsa_user_add_cls_flower() if the cookie was already tracked
for a rule that is still in hardware? The previous entry returned by
xa_store() is ignored, and any driver error erases the cookie.

With a shared tc block, this sequence looks possible:

port is detached from the block
  tcf_block_playback_offloads(add=false)
    fl_reoffload() returns -ENOMEM before sending FLOW_CLS_DESTROY
    the error is ignored, since only "if (err && add)" is handled
  the rule and its cookie stay behind

port is bound to the same block again
  the same filter pointer is replayed as the cookie
    mv88e6xxx_cls_flower_add() finds the old entry, returns -EEXIST
    xa_erase() drops the original cookie

The rule is then active in hardware but not visible to
dsa_user_set_features(), so the feature can be turned off and the later
delete does not reach the driver.

Should the rollback keep an entry that existed before the call?

> +
> +	return err;
>  }
>  
>  static int dsa_user_del_cls_flower(struct net_device *dev,
> @@ -1607,12 +1618,15 @@ static int dsa_user_del_cls_flower(struct net_device *dev,

[ ... ]

>  	if (!ds->ops->cls_flower_del)
>  		return -EOPNOTSUPP;
>  
> +	xa_erase(&p->flower_rules[ingress], cls->cookie);
> +
>  	return ds->ops->cls_flower_del(ds, port, cls, ingress);
>  }

[Severity: Medium]
Should dsa_user_del_cls_flower() erase the cookie before it knows whether
cls_flower_del() succeeded?

If the driver returns an error, for example on a register or bus error, the
cookie is not put back although the rule may still be programmed.
mv88e6xxx_tcam_entry_del() returns at its first flush failure with the entry
still installed, and yt921x_acl_del() can return the error of
yt921x_acl_commit(). dsa_user_set_features() then sees no rules and lets
hw-tc-offload be turned off.

For nf_tables the rule also stays in the ruleset.
nft_flow_rule_offload_commit() honors the error and aborts the transaction,
but nft_flow_rule_offload_abort() starts at the entry before the failing one,
so the cookie is not stored again.

Once the feature is off, wouldn't every later delete of that nft rule fail
with -EOPNOTSUPP in dsa_user_setup_tc_block_cb()?

tc ignores the result of the destroy and forgets the filter, so keeping the
cookie on error would lock the feature on for tc. The two callers may need
different handling.

> @@ -1676,6 +1690,23 @@ static int dsa_user_setup_tc_block_cb_eg(enum tc_setup_type type,
>  	return dsa_user_setup_tc_block_cb(type, type_data, cb_priv, false);
>  }
>  
> +static int dsa_user_set_features(struct net_device *dev,
> +				 netdev_features_t features)
> +{
> +	struct dsa_user_priv *p = netdev_priv(dev);
> +
> +	if (!(dev->features & ~features & NETIF_F_HW_TC))
> +		return 0;
> +
> +	if (list_empty(&p->mall_tc_list) && xa_empty(&p->flower_rules[0]) &&
> +	    xa_empty(&p->flower_rules[1]))
> +		return 0;

[Severity: High]
Can an nft rule still be installed between this check in
dsa_user_set_features() and the point where the feature bit is cleared?

nf_tables calls the flow block callback with only commit_mutex held, while
the feature update holds the rtnl lock:

CPU0 (nft commit)
dsa_user_setup_tc_block_cb()
  tc_can_offload(dev) returns true

CPU1 (ethtool)
__netdev_update_features()
  dsa_user_set_features()
    all rule lists are empty, returns 0

CPU0
  dsa_user_add_cls_flower()
    xa_store()
    ds->ops->cls_flower_add() programs the rule

CPU1
  dev->features = features, NETIF_F_HW_TC is now clear

The rule is then in hardware with the feature off, and deleting it fails with
-EOPNOTSUPP. That is the nft state the changelog describes as "cannot be
deleted at all then". The internal lock of the xarray covers single
operations, not this check followed by an action.

Checking the feature again after xa_store() would not be enough, because
dev->features only changes after ndo_set_features() has returned. Taking the
rtnl lock in the callback would deadlock against
nft_offload_netdev_event(), which takes commit_mutex with rtnl held.

Would a per-port mutex plus a private "offload enabled" flag, tested and
changed under that mutex on both sides, close this window?

[Severity: High]
Is the WARN_ON_ONCE() in nft_flow_rule_offload_abort(), which the changelog
gives as the reason for this design, still reachable with this check?

"nft replace rule" queues a delete of the old rule followed by the new rule.
If the old rule is the only one on the port, the xarrays are briefly empty in
the middle of the transaction:

CPU0 (nft commit)
nft_flow_rule_offload_commit()
  NFT_MSG_DELRULE: dsa_user_del_cls_flower() erases the last cookie

CPU1 (ethtool)
dsa_user_set_features() finds no rules, returns 0
NETIF_F_HW_TC is cleared in dev->features

CPU0
  NFT_MSG_NEWRULE with NLM_F_REPLACE: err = -EOPNOTSUPP
  nft_flow_rule_offload_abort()
    FLOW_CLS_REPLACE to restore the old rule
      dsa_user_setup_tc_block_cb() returns -EOPNOTSUPP
    if (WARN_ON_ONCE(err && err != -ENOMEM))

nft_flow_rule_offload_commit() refuses every replace on an offloaded chain,
so each one goes through this delete, failure and restore sequence. After the
warning, the old rule is in the nft ruleset but not in hardware, and it
cannot be deleted while the feature is off.

Since the xarray is legitimately empty at that point, tracking single cookies
does not seem able to cover this. Could the change be refused while an nft
flow block is bound to the port instead?

[Severity: Low]
Can xa_empty() in dsa_user_set_features() report a non-empty array when no
cookie is stored? It only tests whether xa_head is NULL.

If xa_store() in dsa_user_add_cls_flower() fails with -ENOMEM, xas_create()
may already have linked internal nodes into the tree:

	node = xas_alloc(xas, shift);
	if (!node)
		break;
	...
	rcu_assign_pointer(*slot, xa_mk_node(node));

Nothing on that path removes them, so turning hw-tc-offload off would be
refused with -EBUSY although there is no rule to delete. The state lasts
until a later store and erase through the same nodes prunes them. An
xa_erase() of that index would not help, because xas_store() returns early
when the slot is already empty.

Would looking for a real entry, for example with xa_find(), avoid this?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but does
the same kind of leftover hardware state remain for offloaded qdiscs?

The check in dsa_user_set_features() covers matchall and flower rules only.
With a TBF or ETS qdisc offloaded through ds->ops->port_setup_tc() and no
filters on the port, "ethtool -K <port> hw-tc-offload off" is accepted.

Deleting the qdisc afterwards returns early in tbf_offload_destroy() in
net/sched/sch_tbf.c, and ets_offload_destroy() in net/sched/sch_ets.c has the
same check:

	if (!tc_can_offload(dev) || !dev->netdev_ops->ndo_setup_tc)
		return;

The driver then never gets TC_TBF_DESTROY or TC_ETS_DESTROY. On mt7530, does
the egress rate limiter stay enabled after the TBF qdisc is gone?

> +
> +	netdev_err(dev, "Active offloaded tc filters, can't turn hw_tc_offload off\n");

[Severity: Low]
This isn't a bug, but the message in dsa_user_set_features() says
hw_tc_offload, while the name registered in netdev_features_strings and
accepted by ethtool is hw-tc-offload. Could the message use the registered
spelling? Some other drivers, such as i40e and mlx5, use the underscore form
as well.

> +
> +	return -EBUSY;
> +}

[Severity: Medium]
Does this -EBUSY from dsa_user_set_features() also block unrelated feature
changes on the port?

On a negative return, __netdev_update_features() exits before
dev->features = features, so every other changed bit is dropped too.
ethnl_set_features() has already stored the request by then and does not roll
it back:

	dev->wanted_features &= ~dev->hw_features;
	dev->wanted_features |= ethnl_bitmap_to_features(req_wanted) & dev->hw_features;
	__netdev_update_features(dev);

With a rule offloaded on lan1:

  ethtool -K lan1 hw-tc-offload off	(refused)
  ethtool -K lan1 gro off		(also refused)

After the rules are deleted, repeating "hw-tc-offload off" over netlink
compares equal to the stored request and does nothing. DSA user ports had no
ndo_set_features before, so this behavior is new for them.

Documentation/networking/netdev-features.rst reserves errors here for
conditions that can't be reliably detected in ndo_fix_features. Since this
condition is pure software state, could ndo_fix_features keep NETIF_F_HW_TC
set while rules exist?

Alternatively, dsa_user_set_features() could store the remaining bits in
dev->features before returning the error, similar to what
mlx5e_set_features() does.

> +
>  static LIST_HEAD(dsa_user_block_cb_list);
>  
>  static int dsa_user_setup_tc_block(struct net_device *dev,

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but what
protects dsa_user_block_cb_list against concurrent changes from tc and
nf_tables?

dsa_user_setup_tc_block() walks the list in flow_block_cb_is_busy() and
changes it with list_add_tail() and list_del(). It has two callers with
different locking:

tcf_block_offload_cmd()			rtnl lock
  ndo_setup_tc(dev, TC_SETUP_BLOCK, &bo)

nft_flow_rule_offload_commit()		per-netns commit_mutex only
  nft_block_offload_cmd()
    ndo_setup_tc(dev, TC_SETUP_BLOCK, &bo)

The list is shared by all DSA ports in all network namespaces. If
"tc qdisc add dev lan1 clsact" runs at the same time as an nft commit that
creates a chain with "flags offload" on lan2, can both be in list_add_tail()
on this list and corrupt it?

A lost or half-linked entry could stay reachable after flow_block_cb_free(),
so a later walk or list_del() might touch freed memory. Would a dedicated
mutex around these list operations be suitable?

[ ... ]

> @@ -2813,6 +2845,8 @@ int dsa_user_create(struct dsa_port *port)
>  
>  	p->dp = port;
>  	INIT_LIST_HEAD(&p->mall_tc_list);
> +	xa_init(&p->flower_rules[0]);
> +	xa_init(&p->flower_rules[1]);
>  	port->user = user_dev;
>  	dsa_user_setup_tagger(user_dev);
>  

[Severity: Low]
Should the error path of dsa_user_create() call xa_destroy() for both
flower_rules arrays before free_netdev(), as dsa_user_destroy() does?

If dsa_user_dcbnl_init() or netdev_upper_dev_link() fails after
register_netdevice(), the rtnl lock is dropped before unregister_netdev()
takes it again:

	rtnl_unlock();

	if (ret)
		goto out_unregister;
	...
out_unregister:
	unregister_netdev(user_dev);

In that window user space can add flower rules to the registered device.
Unregistering normally erases the cookies, but nodes left by a failed
xa_store(), or a cookie whose FLOW_CLS_DESTROY was not delivered, would still
be in the arrays.

Does free_netdev() then leak those xarray nodes?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228-offload-off-v1-1-034ee45b9919%40couchlock.de
