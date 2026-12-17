Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535741;
	b=LD5hCTvk3AXoSICQVoCkf80JUqMx3tcdKO0y+iyNTaxSjANHpXQLFlv8Jqvl0NitKqGv
	 EeRHuL06l4UDpzX7qp75wTbKp/79OxzCyu7fCyqHunMJDVKCkm29RwcvLKi2Z74HV+Oy8
	 fsAAhAtYe5hjzZt9N049dQhU+Pp4av5TMdrz2BUq74/xIZTD6t920LH9EpssAIQvZkYoz
	 2nvQm+TW4XjgRVzlOYUvGXhGITRgW8olmFQa02/NFPDD6iv4MJeF/rq4aXfGaqlTBaOa5
	 sPc3mlpZeMnbBp8mFSpCenQzkt6JDlJ0AeCgGIbHqL849OJdTXNxxo2O3DmxNHCW82Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535741;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CXzyw1ROksd4lzVxFP4QOCCmW5ZJs115A23Wwhdjl+Y=;
	b=0t8raoRt3vOWqUbY6ynqhJK+zpExLhGMquQVeX7duXXAuPKN8iOO42jlb5Wg58t5S7ix
	 FB1LFRGAdOPXDDOAz9PvJyrlqTFoHiSD/bWnA8i6cOJvVcIOXP84hSaOaxlJ4syf0Wl8M
	 F3VT9XgFuvQCXmA36RkrPMztUWAXAJlWRPinh6hjX/u0AlGWw7j2l6Ty4W3c88pr6eCpS
	 2CUE1udGJDhm6lXG6wN8pm3I3C4c+PY9yTSw3owmiIkdeBOLyTEZ1+PSbQPf1AL4dblEZ
	 +c79VTvG94HO7COZbb96y4KEKMZHEkTFfleYwfwHy5pPLbw+RwFzG4gDGyxF49Aj/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAoLRMlY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA97606A691
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 19:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAoLRMlY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A5371F000D9;
	Thu, 17 Dec 2026 19:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535741;
	bh=CXzyw1ROksd4lzVxFP4QOCCmW5ZJs115A23Wwhdjl+Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MAoLRMlYSQbWcz4LGDMPOjoJv+PAxsdcehjIuqvocE9v/R/a6tVXpk2uNxCmM0KIp
	 sNPbiMYbqdMp8lC0+wBGCFNzUzP45L93WuGcGn8/PYtS/YIkWn9GQswwiLULqXxcaE
	 /h5gv4eETTnaBjhwoZ5kT1W1bCwcinRAudihiMc+TSu/5CKdnmAg9I2cm3EXYR5Zvc
	 F6571YAGcuAYJc2sy/cOEskIfqTDwbUnex5dliJYcYNpXl+ydfqFEtxxhanKarNMt4
	 xblx3SjRqCX7DmkbQPDkuOnVYflrcRgp2SPotu1aRjT0uQLf0doH7t6T7dYNK3gbdm
	 t4+ENylBWdrcA==
Subject: Re: [PATCH net] net: dsa: lantiq_gswip: use the PVID of the port, not
 of the bridge
From: netdev-bot+sashiko@kernel.org
To: quan.nn24022000@gmail.com
Cc: netdev@vger.kernel.org, hauke@hauke-m.de, andrew@lunn.ch,
 olteanv@gmail.com, daniel@makrotopia.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Thu, 17 Dec 2026 19:29:00 +0000
Message-ID: <179753574016.3147.17891727111507691183@kernel.org>
In-Reply-To: <20261215072830.974227-1-quan.nn24022000@gmail.com>
References: <20261215072830.974227-1-quan.nn24022000@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch adds a per-port shadow copy of the PVID in
  priv->port_pvid[], but that copy can drift from the bridge's state…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the motorcomm
  yt921x DSA driver has the same bug this patch fixes in lantiq_gswip.

--

net: dsa: lantiq_gswip: use the PVID of the port, not of the bridge

The commit stops passing the bridge device to br_vlan_get_pvid() in
gswip_port_commit_pvid(). It keeps a per-port copy of the PVID in
priv->port_pvid[], updated from the flags passed to port_vlan_add() and
port_vlan_del(). It also skips the VID 0 lookup for VLAN-aware ports
that have no PVID.

> diff --git a/drivers/net/dsa/lantiq/lantiq_gswip_common.c b/drivers/net/dsa/lantiq/lantiq_gswip_common.c
> index 861d9df4ff80b..b055b25ce9d6f 100644
> --- a/drivers/net/dsa/lantiq/lantiq_gswip_common.c
> +++ b/drivers/net/dsa/lantiq/lantiq_gswip_common.c
> @@ -524,10 +524,11 @@ static void gswip_port_commit_pvid(struct gswip_priv *priv, int port)
>  		return;
>  
>  	if (br) {
> +		bool vlan_aware = br_vlan_enabled(br);
>  		u16 pvid = GSWIP_VLAN_UNAWARE_PVID;
>  
> -		if (br_vlan_enabled(br))
> -			br_vlan_get_pvid(br, &pvid);
> +		if (vlan_aware)
> +			pvid = priv->port_pvid[port];

[Severity: High]
This isn't a bug introduced by this patch, but the motorcomm yt921x
driver in drivers/net/dsa/motorcomm/chip.c seems to have the same
problem. It passes the bridge device from dsa_port_bridge_dev_get() to
br_vlan_get_pvid(), so it gets br0's PVID and not the port's.

yt921x_vlan_filtering():
	else
		br_vlan_get_pvid(bdev, &pvid);
	res = yt921x_port_set_pvid(priv, port, pvid);

When filtering is enabled, this programs br0's PVID into every port. It
also bases CVLAN_DROP_UNTAGGED on that value.

yt921x_dsa_port_vlan_del():
		bdev = dsa_port_bridge_dev_get(dp);
		if (bdev) {
			br_vlan_get_pvid(bdev, &pvid);
			if (pvid == vid)
				res = yt921x_pvid_clear(priv, port);
		}

Take this sequence on a VLAN-aware bridge:

  bridge vlan add dev lan1 vid 10 pvid untagged
  bridge vlan del dev lan1 vid 1

Would the delete of VID 1 match br0's default PVID of 1 and call
yt921x_pvid_clear()? That would set the lan1 PVID to 0 and turn on
CVLAN_DROP_UNTAGGED, so lan1 drops all untagged traffic.

In the other direction, deleting or demoting the port's real PVID when
it differs from br0's PVID would not clear it in hardware. The non-PVID
branch of yt921x_dsa_port_vlan_add() does the same bridge-device lookup:

			} else {
				br_vlan_get_pvid(bdev, &pvid);
				if (pvid == vid)
					res = yt921x_pvid_clear(priv, port);
			}

Would that driver need the same kind of fix, taking into account that
the bridge notifies switchdev before it commits the port PVID?

[ ... ]

> @@ -1059,8 +1064,20 @@ static int gswip_port_vlan_add(struct dsa_switch *ds, int port,
>  	if (dsa_is_cpu_port(ds, port))
>  		return 0;
>  
> -	return gswip_vlan_add(priv, bridge, port, vlan->vid, untagged, pvid,
> -			      true);
> +	/* The bridge updates the PVID of the port only after this call
> +	 * returns, so keep track of it here.
> +	 */
> +	if (pvid)
> +		priv->port_pvid[port] = vlan->vid;
> +	else if (old_pvid == vlan->vid)
> +		priv->port_pvid[port] = 0;
> +
> +	err = gswip_vlan_add(priv, bridge, port, vlan->vid, untagged, pvid,
> +			     true);
> +	if (err)
> +		priv->port_pvid[port] = old_pvid;
> +
> +	return err;
>  }
>  
>  static int gswip_port_vlan_del(struct dsa_switch *ds, int port,
> @@ -1080,6 +1097,9 @@ static int gswip_port_vlan_del(struct dsa_switch *ds, int port,
>  	if (dsa_is_cpu_port(ds, port))
>  		return 0;
>  
> +	if (priv->port_pvid[port] == vlan->vid)
> +		priv->port_pvid[port] = 0;
> +

[Severity: Medium]
Can priv->port_pvid[] get out of sync with the bridge when the bridge
rolls back a VLAN add?

In net/bridge/br_vlan.c, __vlan_add() calls __vlan_vid_add(), which
reaches gswip_port_vlan_add(), before it commits the port flags with
__vlan_flags_commit(). Several later steps can still fail: the master
br_vlan_add(), br_vlan_get_master(), netdev_alloc_pcpu_stats(),
br_fdb_add_local() and rhashtable_lookup_insert_fast(). They all end up
here:

out_filt:
	if (p) {
		__vlan_vid_del(dev, br, v);

That path goes through br_switchdev_port_vlan_del() into
gswip_port_vlan_del().

For example, lan1 has PVID 1 and "bridge vlan add dev lan1 vid 10 pvid"
runs:

  gswip_port_vlan_add()
    priv->port_pvid[port] = 10
  __vlan_add() fails later, goes to out_filt
  __vlan_vid_del()->...->gswip_port_vlan_del()
    priv->port_pvid[port] == 10, so it is set to 0
    gswip_vlan_remove()->gswip_port_commit_pvid()
      vlan_aware && !pvid -> idx = 0, VINR_TAGGED

The bridge never committed the new flags, so it still reports PVID 1 on
lan1. The switch, though, now drops all untagged ingress on that port
until the PVID is set again.

The previous code read the PVID from the bridge at commit time, so it
did not have this desync. mv88e6xxx uses a similar track-on-add and
invalidate-on-del model. Even so, would it make sense to restore the
previous PVID here instead of clearing it to 0?

>  	return gswip_vlan_remove(priv, bridge, port, vlan->vid);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215072830.974227-1-quan.nn24022000%40gmail.com
