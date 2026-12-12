Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037306;
	b=ZtBgXZ/G7EMOz/dwPgHShmPNUStBnDTGSI7hmy4phtmN0eOtqfWR83Y4H4ZV8h2QzsN+
	 8tvESIjayzc4jlTnxSkY/iHTs+xkO7LNkdDc2VIlWN+uY4ILlS1cpZ1pXRKbDFOD4zf/L
	 7R+KB/lpfQBRbRb+IP02yhSOCJD4Wx3dS+GKgaLpC7SgKEfIQBF+stWcFq6aJxQpYW4tg
	 C1AKjos7P+Kmnv9k4S1EPGjeebtWFg/GFQXrdCWH56RP7DhQ1OFqDO6UZSRvH2x8+UKur
	 GMLjwCBIj6H1YBOhXN9k0IcwxW/BlEwDSLr3TpTz1M9sIr0NZxGF2f80oBnBJ0+0JRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037306;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Nh5bbNh2sCgOgKWq9VlYjETHUoFSwKIpQIcIsprUE5w=;
	b=GGFXF1ov4TaTFqgl/n4QFcFtIfrb/450eClTOXBm1F6RQojXMjbGHyV/86j+UY3PxUZA
	 VooASirMS4jHaesdCx2hUr7sv5djgd230oWMXeI30TL76ObWYBsb2gu8aXVR/M+RLr5ix
	 HJ/uVN06z6lvMGJeOloeUF+pHw5joeaD5g3H6wisP29UJ4oODOQ7NROv+Xbbb0Oc17eYJ
	 kW5+xN3e9EpSblQmsjtJsBbNOyMCvKuUebZPTJ+p33uv/CfX5QHaycKvdyUwHLXy2UrAo
	 NYSYtPVp5hXNhvEbzWz7I2xBsxcOS2PAA4hZyR1DWKxaMK433yJ9A3BLhm8F47ifMkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0RzshLu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F31606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0RzshLu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E3D1F01562;
	Sat, 12 Dec 2026 01:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797037306;
	bh=Nh5bbNh2sCgOgKWq9VlYjETHUoFSwKIpQIcIsprUE5w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=L0RzshLu3xGNpu9q+8dqDuW9pVvMsm5N3p/kwE2cQvc19JE4kCJdhaVkAKehG7heP
	 Wg9yicxhR5hXOmxvezeTTgbg7qaa99WpmSiGjs9iMDHc4RFzDuSd0dgA3U5rjGPY8U
	 mirNN8jejjq0gHGv+vse+Ni841C/iWKq9hAeMYM61vk19QweOCNK2tNmwumjqMWAO1
	 lFKalHBoC7UhvF6qTVwDI3izcWejFhaOR6XM3Pnou5rkUjKNnqejmeNkpQAASggn5K
	 LD5F0Y/gcCMx3EcULjICwNxXwFqtHJSCdx9B4GbJAis7bndQEOgAiwni9j8C+I5zeT
	 vsW4UXIjREgXQ==
Subject: Re: [PATCH] net: dsa: mt7530: scope FDB add/del to the requested port
From: netdev-bot+sashiko@kernel.org
To: shironeko.kernel@tesaguri.club
Cc: netdev@vger.kernel.org, chester.a.unal@arinc9.com, daniel@makrotopia.org,
 kuba@kernel.org
Date: Sat, 12 Dec 2026 01:01:45 +0000
Message-ID: <179703730532.3148.11531477664313636665@kernel.org>
In-Reply-To: <20261208184356.579705-1-shironeko.kernel@tesaguri.club>
References: <20261208184356.579705-1-shironeko.kernel@tesaguri.club>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit message describes a trigger and an ordering that the
  code in this tree does not produce.
- [High] mt7530_port_fdb_add() now merges any CPU-port bit it finds in
  the stored ARL map into a new static user-port entry…
- [Medium] mt7530_port_fdb_del() now does a read-modify-write on whatever
  ARL entry matches mac+vid+FID_BRIDGED.
- [Medium] The commit message says that "a failed read can neither
  replace a port map it could not see nor report a deletion that did not…
- [Low] The patch is presented as a fix for a user-visible forwarding
  failure, but it has no Fixes: tag.
- [Low] net: dsa: mt7530: mt7530_cpu_port_mask() duplicates
  dsa_cpu_ports()

--

net: dsa: mt7530: scope FDB add/del to the requested port

This commit changes mt7530_port_fdb_add() and mt7530_port_fdb_del() to
read the existing ARL entry's port map first. The add merges any stored
CPU-port bits into the new entry. The del clears only the requested
port's bit and erases the entry only when no port is left.

> When such a station roams to a user port,
> the DSA core programs the user-port entry and then, from the release
> work queued behind it, deletes the CPU-port entry it still believes it
> holds.

[Severity: High]
Does the code produce this ordering? For a move driven by learning,
__fdb_update() sends the delete for the old dst before it moves the dst:

net/bridge/br_fdb.c:__fdb_update() {
    ...
			br_switchdev_fdb_notify(br, fdb, RTM_DELNEIGH);
			br_fdb_dst_write(fdb, dst);
    ...
}

So the host (CPU port) delete is queued on the DSA workqueue before any
add.

The RTM_NEWNEIGH for the user port that follows is dynamically learned.
dsa_user_fdb_event() filters it out:

net/dsa/user.c:dsa_user_fdb_event() {
    ...
	if (switchdev_fdb_is_dynamically_learned(fdb_info)) {
		if (dsa_port_offloads_bridge_port(dp, orig_dev))
			return 0;
    ...
}

As a result, mt7530_port_fdb_add() is never called for the user port on
this path.

mt7530_setup() also sets SA_DIS on the CPU port, so dynamic entries
learned by the hardware never carry a CPU bit. On the dynamic roam path
the new fdb_add(cpu) still writes exactly BIT(cpu), and the new
fdb_del(cpu) still erases a CPU-only static entry. Both behave the same
as the old code.

The new merge and clear logic only changes behaviour in two cases:

  - a static (added_by_user) user-port entry shares the
    mac + vid + FID_BRIDGED key
  - a second CPU port shares that key

The commit message describes neither case.

The "stale CPU-only static entry" symptom also looks reachable on the
dynamic path, with or without this patch:

  1. A stale wifi frame re-learns the address on the wifi port.
  2. The host add writes BIT(cpu) as a static entry.
  3. Later unicast from the station is forwarded by the hardware and
     never reaches the CPU.

Could the actual trigger be identified, or the premise re-checked?

> Signed-off-by: Shironeko <shironeko.kernel@tesaguri.club>

[Severity: Low]
This isn't a bug, but since this is presented as a fix for a forwarding
failure, should it carry a Fixes: tag? Host and user FDB entries only
conflict in one ARL entry once assisted learning on the CPU port is
enabled. That was added by:

Fixes: 0b69c54c74bc ("net: dsa: mt7530: enable assisted learning on CPU port")

> diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
> index d5a199293f78a..a6d946ecc7c2b 100644
> --- a/drivers/net/dsa/mt7530.c
> +++ b/drivers/net/dsa/mt7530.c
> @@ -1723,18 +1723,69 @@ mt7530_port_bridge_leave(struct dsa_switch *ds, int port,
>  	mutex_unlock(&priv->reg_mutex);
>  }
>  
> +static int
> +mt7530_fdb_read_map(struct mt7530_priv *priv, u16 vid, const u8 *addr,
> +		    u8 *port_mask)
> +{
> +	u32 val;
> +	int ret;
> +
> +	mt7530_fdb_write(priv, vid, 0, addr, 0, STATIC_EMP);
> +	ret = mt7530_fdb_cmd(priv, MT7530_FDB_READ, NULL);

[Severity: Medium]
The commit message says "a failed read can neither replace a port map it
could not see nor report a deletion that did not happen". Does the step
that programs the search key here still ignore errors?

mt7530_fdb_write() returns void and discards the result of each
regmap_write():

drivers/net/dsa/mt7530.c:mt7530_fdb_write() {
    ...
	for (i = 0; i < 3; i++)
		regmap_write(priv->regmap, MT7530_ATA1 + (i * 4), reg[i]);
}

On switches attached over MDIO, mt7530_regmap_write() passes bus->write
errors up. One example is -ETIMEDOUT from the MediaTek MDIO controller.

Suppose a key write fails transiently but the ATC write and busy poll
that follow succeed. MT7530_FDB_READ then searches whatever key the
previous ARL operation left in ATA1/ATA2, and mt7530_fdb_read_map()
returns 0 with another entry's port map.

The two ops would then do the wrong thing:

  - mt7530_port_fdb_del() writes (addr, vid) as STATIC_ENT using the
    unrelated map minus BIT(port), and returns success.
  - mt7530_port_fdb_add() merges in the unrelated entry's CPU bits.

The ignored errors in mt7530_fdb_write() are older than this patch, but
the new read path relies on them. Could mt7530_fdb_write() return an
error, and could the helper and both ops stop when it fails?

> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_read(priv->regmap, MT7530_ATRD, &val);
> +	if (ret)
> +		return ret;
> +
> +	*port_mask = FIELD_GET(PORT_MAP_MASK, val);
> +
> +	return 0;
> +}

[ ... ]

>  static int
>  mt7530_port_fdb_add(struct dsa_switch *ds, int port,
>  		    const unsigned char *addr, u16 vid,
>  		    struct dsa_db db)
>  {

[ ... ]

> +	ret = mt7530_fdb_read_map(priv, vid, addr, &stored);
> +	if (ret == -EINVAL)
> +		ret = 0;	/* no entry yet */
> +	else if (ret)
> +		goto out;
> +
> +	port_mask |= stored & mt7530_cpu_port_mask(ds);
>  	mt7530_fdb_write(priv, vid, port_mask, addr, -1, STATIC_ENT);
>  	ret = mt7530_fdb_cmd(priv, MT7530_FDB_WRITE, NULL);

[Severity: High]
Can this merge leave a CPU-only static entry that never goes away?
Merging the stored CPU bit is only safe if a matching fdb_del(cpu)
always follows. A replace started by the user doesn't seem to send one.

fdb_add_entry()->fdb_update_dst() in net/bridge/br_fdb.c writes the new
dst and sends only RTM_NEWNEIGH. It sends no RTM_DELNEIGH for the old
foreign dst. DSA therefore keeps its refcounted host entry in
cpu_dp->fdbs and never calls fdb_del(cpu).

Consider this sequence:

  X learned on wlan0
    -> ARL holds BIT(cpu) STATIC_ENT, DSA host refcount is 1

  bridge fdb replace X dev lan2 master static
    -> mt7530_port_fdb_add(lan2) reads BIT(cpu),
       writes BIT(lan2) | BIT(cpu)

  bridge fdb del X dev lan2 master
    -> mt7530_port_fdb_del(lan2) clears BIT(lan2),
       writes BIT(cpu) as STATIC_ENT

The result is a CPU-only static ARL entry that never ages out. Hardware
SA learning can't override it, and fast age only flushes non-static
entries.

Nothing else rewrites it either. dsa_user_fdb_event() filters out
software learning of X on a user port. Later host adds for X only bump
the leaked refcount:

net/dsa/switch.c:dsa_port_do_fdb_add() {
    ...
	a = dsa_mac_addr_find(&dp->fdbs, addr, vid, db);
	if (a) {
		refcount_inc(&a->refcount);
    ...
}

Adding and then deleting another static entry for X doesn't recover it,
because the CPU bit is merged back in each time.

Unicast to X from user ports is then trapped to the CPU. tag_mtk sets
offload_fwd_mark there, so the bridge won't send it back out to a port in
the same hwdom.

Before this patch, fdb_add(lan2) wrote only BIT(lan2) and fdb_del(lan2)
erased the slot, so the hardware relearned X. Doesn't this make the
"stale CPU-only static entry" failure from the commit message permanent?

[ ... ]

> @@ -1746,12 +1797,31 @@ mt7530_port_fdb_del(struct dsa_switch *ds, int port,
>  		    struct dsa_db db)
>  {

[ ... ]

> +	ret = mt7530_fdb_read_map(priv, vid, addr, &port_mask);
> +	if (ret == -EINVAL) {
> +		ret = 0;	/* nothing to delete */
> +		goto out;
> +	} else if (ret) {
> +		goto out;
> +	}
> +
> +	port_mask &= ~BIT(port);
> +	mt7530_fdb_write(priv, vid, port_mask, addr, -1,
> +			 port_mask ? STATIC_ENT : STATIC_EMP);
>  	ret = mt7530_fdb_cmd(priv, MT7530_FDB_WRITE, NULL);

[Severity: Medium]
Should this check that the entry it read is static and actually has
BIT(port) set?

mt7530_fdb_read_map() returns only PORT_MAP_MASK and drops
ENT_STATUS_MASK. mt7530_fdb_read() uses that field to tell static
entries apart:

	fdb->noarp = FIELD_GET(ENT_STATUS_MASK, reg[2]) == STATIC_ENT;

FDB_READ also matches dynamic entries learned by the hardware.

Suppose del(port) runs while the slot holds a dynamic entry learned on
user port N. The mask keeps BIT(N), and the entry is written back as
STATIC_ENT with infinite aging.

No DSA FDB object owns that entry. fdb_del(N) is never called for it,
fast age skips it, and hardware learning can't override it. Traffic to
that MAC stays pinned to port N after the station moves.

There are a couple of ways del can find a dynamic entry in the slot.

User-port fdb ops are not refcounted in dsa_port_do_fdb_add() and
dsa_port_do_fdb_del(). Suppose "bridge fdb add X dev lan2 master static"
fails in the driver. The new add can now fail on its read step, for
example with an MDIO -ETIMEDOUT. The bridge keeps the entry anyway.
Later the hardware learns X on another port, and "bridge fdb del" still
calls del(lan2).

mt7530 doesn't set fdb_isolation and uses FID_BRIDGED for every bridge,
so two VLAN-unaware bridges share the key for a MAC:

  1. A host add from one bridge drops the other bridge's user bit.
  2. A host del erases the slot.
  3. The hardware relearns the MAC as a dynamic entry. This can come
     from a spoofed source MAC on a bridged user port.
  4. The other bridge's static delete then pins it.

The old code always wrote STATIC_EMP on delete, so at worst a dynamic
entry was erased and relearned. Could the write be skipped unless the
entry is STATIC_ENT and BIT(port) was set?

[ ... ]

> @@ -1723,18 +1723,69 @@ mt7530_port_bridge_leave(struct dsa_switch *ds, int port,
>  	mutex_unlock(&priv->reg_mutex);
>  }
>  
> +static int
> +mt7530_fdb_read_map(struct mt7530_priv *priv, u16 vid, const u8 *addr,
> +		    u8 *port_mask)
> +{
> +	u32 val;
> +	int ret;
> +
> +	mt7530_fdb_write(priv, vid, 0, addr, 0, STATIC_EMP);
> +	ret = mt7530_fdb_cmd(priv, MT7530_FDB_READ, NULL);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_read(priv->regmap, MT7530_ATRD, &val);
> +	if (ret)
> +		return ret;
> +
> +	*port_mask = FIELD_GET(PORT_MAP_MASK, val);
> +
> +	return 0;
> +}
> +
> +static u8
> +mt7530_cpu_port_mask(struct dsa_switch *ds)
> +{
> +	struct dsa_port *cpu_dp;
> +	u8 mask = 0;
> +
> +	dsa_switch_for_each_cpu_port(cpu_dp, ds)
> +		mask |= BIT(cpu_dp->index);
> +
> +	return mask;
> +}
> +
>  static int
>  mt7530_port_fdb_add(struct dsa_switch *ds, int port,
>  		    const unsigned char *addr, u16 vid,
>  		    struct dsa_db db)
>  {
>  	struct mt7530_priv *priv = ds->priv;
> +	u8 port_mask = BIT(port), stored = 0;
>  	int ret;
> -	u8 port_mask = BIT(port);
>  
>  	mutex_lock(&priv->reg_mutex);
> +
> +	/*
> +	 * A host FDB entry (a MAC learned on a foreign bridge port, e.g. a
> +	 * wifi netdev, programmed on the CPU port) and a user FDB entry of
> +	 * the same address share one ARL entry, so add the port to the
> +	 * stored map instead of replacing it. Only CPU-port bits are shared
> +	 * destinations; a user-port bit is a unicast destination and is
> +	 * dropped, so a move cannot leave traffic at the previous port.
> +	 */
> +	ret = mt7530_fdb_read_map(priv, vid, addr, &stored);
> +	if (ret == -EINVAL)
> +		ret = 0;	/* no entry yet */
> +	else if (ret)
> +		goto out;
> +
> +	port_mask |= stored & mt7530_cpu_port_mask(ds);
>  	mt7530_fdb_write(priv, vid, port_mask, addr, -1, STATIC_ENT);
>  	ret = mt7530_fdb_cmd(priv, MT7530_FDB_WRITE, NULL);
> +
> +out:
>  	mutex_unlock(&priv->reg_mutex);
>  
>  	return ret;

[Severity: Low]
This isn't a bug, but is mt7530_cpu_port_mask() needed? It looks
identical to the existing dsa_cpu_ports() helper in
include/net/dsa.h:

static inline u32 dsa_cpu_ports(struct dsa_switch *ds)
{
	struct dsa_port *cpu_dp;
	u32 mask = 0;

	dsa_switch_for_each_cpu_port(cpu_dp, ds)
		mask |= BIT(cpu_dp->index);

	return mask;
}

That helper sits next to dsa_user_ports(), which mt7530.c already
uses. The only difference is that dsa_cpu_ports() returns u32
instead of u8. That doesn't matter in mt7530_port_fdb_add(), because
stored is a u8 and the result is masked into the u8 port_mask anyway.

Could the private helper be dropped and the merge written as
port_mask |= stored & dsa_cpu_ports(ds), so the driver doesn't carry
its own copy of DSA core code?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208184356.579705-1-shironeko.kernel%40tesaguri.club
